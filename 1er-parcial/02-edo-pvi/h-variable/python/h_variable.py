"""Control de paso variable (h-variable) por duplicación de paso (h vs dos pasos de h/2).

Replica la lógica de `cambiah` de los programas Fortran de la cátedra
(`EDOPVI_h_var`, `metodos.f90`, `RK4PASO.f90`):
- Calcula y1 con un paso h y y2 con dos pasos h/2.
- Si max|y2 - y1| > tol: rechaza el paso y reduce h <- h / 2.
- Si max|y2 - y1| < tol / factor_aumento (por defecto 5): acepta (o reintenta) y duplica h <- 2 * h.
- Soporta como método base: 'euler_simple', 'euler_mejorado', 'euler_modificado', 'rk4'.
"""

from __future__ import annotations

from collections.abc import Callable
from dataclasses import dataclass
from typing import Literal
import numpy as np
from numpy.typing import ArrayLike
from scipy.integrate import solve_ivp


MetodoBase = Literal["euler_simple", "euler_mejorado", "euler_modificado", "rk4"]


@dataclass
class HVariableResult:
    x: np.ndarray
    y: np.ndarray
    h_history: np.ndarray
    error_history: np.ndarray
    n_pasos: int
    n_rechazos: int
    n_eval: int
    metodo: str


def _step_base(
    f: Callable[[float, np.ndarray], ArrayLike],
    x: float,
    y: np.ndarray,
    h: float,
    metodo: MetodoBase,
    dtype: type[np.floating],
) -> tuple[np.ndarray, int]:
    h_t = dtype(h)
    if metodo == "euler_simple":
        k1 = np.asarray(f(x, y), dtype=dtype)
        return (y + h_t * k1).astype(dtype), 1
    if metodo == "euler_mejorado":
        half_h = dtype(h / 2.0)
        k1 = np.asarray(f(x, y), dtype=dtype)
        y_mid = (y + half_h * k1).astype(dtype)
        k2 = np.asarray(f(float(dtype(x) + half_h), y_mid), dtype=dtype)
        return (y + h_t * k2).astype(dtype), 2
    if metodo == "euler_modificado":
        k1 = np.asarray(f(x, y), dtype=dtype)
        y_pred = (y + h_t * k1).astype(dtype)
        k2 = np.asarray(f(float(dtype(x) + h_t), y_pred), dtype=dtype)
        return (y + dtype(0.5) * h_t * (k1 + k2)).astype(dtype), 2
    if metodo == "rk4":
        half_h = dtype(h / 2.0)
        x_mid = float(dtype(x) + half_h)
        x_end = float(dtype(x) + h_t)
        k1 = h_t * np.asarray(f(x, y), dtype=dtype)
        k2 = h_t * np.asarray(f(x_mid, (y + dtype(0.5) * k1).astype(dtype)), dtype=dtype)
        k3 = h_t * np.asarray(f(x_mid, (y + dtype(0.5) * k2).astype(dtype)), dtype=dtype)
        k4 = h_t * np.asarray(f(x_end, (y + k3).astype(dtype)), dtype=dtype)
        return (y + (k1 + dtype(2.0) * k2 + dtype(2.0) * k3 + k4) / dtype(6.0)).astype(dtype), 4
    raise ValueError(f"Método base desconocido: {metodo}")


def solve_h_variable(
    f: Callable[[float, np.ndarray], ArrayLike],
    x0: float,
    y0: ArrayLike,
    xf: float,
    h0: float = 0.1,
    tol: float = 1e-4,
    metodo: MetodoBase = "rk4",
    h_min: float = 1e-8,
    h_max: float = 1.0,
    factor_aumento: float = 5.0,
    max_pasos: int = 100_000,
    dtype: type[np.floating] = np.float64,
) -> HVariableResult:
    """Resuelve dy/dx = f(x, y), y(x0) = y0 adaptando el paso h mediante h vs 2*(h/2)."""
    if h0 <= 0 or tol <= 0:
        raise ValueError("'h0' y 'tol' deben ser positivos.")

    is_scalar = np.ndim(y0) == 0
    y_curr = np.atleast_1d(np.asarray(y0, dtype=dtype)).copy()
    x_curr = float(dtype(x0))
    xf_f = float(dtype(xf))
    if xf_f < x_curr:
        raise ValueError("'xf' debe ser mayor o igual que 'x0'.")

    h_curr = min(max(float(h0), h_min), h_max)
    eps = float(np.finfo(dtype).eps) * max(1.0, abs(xf_f)) * 16.0

    xs = [x_curr]
    ys = [y_curr.copy()]
    hs: list[float] = []
    errs: list[float] = []
    n_eval = 0
    n_rechazos = 0
    pasos = 0

    while x_curr < xf_f - eps:
        if pasos >= max_pasos:
            raise RuntimeError(f"h_variable excedió max_pasos={max_pasos}.")

        step = min(h_curr, xf_f - x_curr)
        y1, ev1 = _step_base(f, x_curr, y_curr, step, metodo, dtype)
        y_half, ev2 = _step_base(f, x_curr, y_curr, step / 2.0, metodo, dtype)
        y2, ev3 = _step_base(f, x_curr + step / 2.0, y_half, step / 2.0, metodo, dtype)
        n_eval += ev1 + ev2 + ev3

        err = float(np.max(np.abs(y2 - y1)))

        if err > tol and step > h_min * (1.0 + 1e-12):
            n_rechazos += 1
            h_curr = max(step / 2.0, h_min)
            continue

        # Acepta el valor más preciso (y2, dos pasos de h/2)
        y_curr = y2
        x_curr = float(dtype(x_curr + step))
        xs.append(x_curr)
        ys.append(y_curr.copy())
        hs.append(step)
        errs.append(err)
        pasos += 1

        if err < tol / factor_aumento:
            h_curr = min(h_curr * 2.0, h_max)

    y_arr = np.array(ys, dtype=dtype)
    if is_scalar:
        y_arr = y_arr[:, 0]

    return HVariableResult(
        x=np.array(xs, dtype=dtype),
        y=y_arr,
        h_history=np.array(hs, dtype=dtype),
        error_history=np.array(errs, dtype=dtype),
        n_pasos=len(hs),
        n_rechazos=n_rechazos,
        n_eval=n_eval,
        metodo=f"h_variable({metodo})",
    )


def main() -> None:
    # 1) Problema escalar: y' = -2*x*y^2, y(0) = 1 -> exacta: 1 / (1 + x^2)
    f_scalar = lambda x, y: -2.0 * x * (y**2)
    exact_scalar = lambda x: 1.0 / (1.0 + x**2)

    ref = solve_ivp(lambda x, y: [f_scalar(x, y[0])], (0.0, 3.0), [1.0], method="DOP853", rtol=1e-12, atol=1e-14)
    for metodo in ("euler_simple", "euler_mejorado", "euler_modificado", "rk4"):
        res = solve_h_variable(f_scalar, x0=0.0, y0=1.0, xf=3.0, h0=0.25, tol=1e-4, metodo=metodo)
        err = abs(float(res.y[-1]) - float(exact_scalar(3.0)))
        assert err < 5e-3, f"Error demasiado alto en {metodo}: {err}"
        assert abs(float(res.y[-1]) - float(ref.y[0, -1])) < 5e-3

    # 2) Sistema vectorial (atractor de Lorenz como RK4PASO.f90 en intervalo corto)
    s, r, b = 10.0, 28.0, 8.0 / 3.0
    f_lorenz = lambda x, y: np.array([
        -s * y[0] + s * y[1],
        -y[0] * y[2] + r * y[0] - y[1],
        y[0] * y[1] - b * y[2],
    ])
    res_sys = solve_h_variable(f_lorenz, x0=0.0, y0=[1.3, 2.4, 2.8], xf=1.0, h0=0.05, tol=1e-5, metodo="rk4")
    ref_sys = solve_ivp(
        lambda x, y: f_lorenz(x, np.asarray(y)),
        (0.0, 1.0),
        [1.3, 2.4, 2.8],
        method="DOP853",
        rtol=1e-11,
        atol=1e-13,
    )
    assert np.allclose(res_sys.y[-1], ref_sys.y[:, -1], atol=1e-5)

    # 3) Verificación de dtype float32
    res_f32 = solve_h_variable(f_scalar, x0=0.0, y0=1.0, xf=1.0, h0=0.1, tol=1e-3, metodo="rk4", dtype=np.float32)
    assert res_f32.y.dtype == np.float32

    print(
        f"[h_variable] OK | Lorenz_err={np.max(np.abs(res_sys.y[-1] - ref_sys.y[:, -1])):.3e} | "
        f"pasos={res_sys.n_pasos}, rechazos={res_sys.n_rechazos}"
    )


if __name__ == "__main__":
    main()
