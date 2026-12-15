"""Método de Euler Mejorado (Punto Medio / RK2 con alpha=beta=1/2, A=0, B=1).

En la notación de la cátedra:
  y_{n+1/2}* = y_n + (h/2) * f(x_n, y_n)
  y_{n+1}    = y_n + h * f(x_n + h/2, y_{n+1/2}*)
Expone parámetros equivalentes a Fortran: x0, y0, h, xf o n_pasos, y dtype.
"""

from __future__ import annotations

from collections.abc import Callable
from dataclasses import dataclass
import numpy as np
from numpy.typing import ArrayLike
from scipy.integrate import solve_ivp


@dataclass
class EdoResult:
    x: np.ndarray
    y: np.ndarray
    h_history: np.ndarray
    n_pasos: int
    n_eval: int
    metodo: str = "euler_mejorado"


def euler_mejorado_step(
    f: Callable[[float, np.ndarray], ArrayLike],
    x: float,
    y: np.ndarray,
    h: float,
    dtype: type[np.floating] = np.float64,
) -> tuple[np.ndarray, int]:
    """Ejecuta un paso de Euler Mejorado (punto medio)."""
    h_t = dtype(h)
    half_h = dtype(h / 2.0)
    k1 = np.asarray(f(x, y), dtype=dtype)
    y_mid = (y + half_h * k1).astype(dtype)
    k2 = np.asarray(f(float(dtype(x) + half_h), y_mid), dtype=dtype)
    y_next = (y + h_t * k2).astype(dtype)
    return y_next, 2


def solve_euler_mejorado(
    f: Callable[[float, np.ndarray], ArrayLike],
    x0: float,
    y0: ArrayLike,
    h: float,
    xf: float | None = None,
    n_pasos: int | None = None,
    dtype: type[np.floating] = np.float64,
    ajustar_ultimo_paso: bool = True,
) -> EdoResult:
    """Resuelve dy/dx = f(x, y), y(x0) = y0 mediante Euler Mejorado."""
    if n_pasos is None and xf is None:
        raise ValueError("Debe especificar 'xf' o 'n_pasos'.")
    if h <= 0:
        raise ValueError("El paso 'h' debe ser positivo.")

    is_scalar = np.ndim(y0) == 0
    y_curr = np.atleast_1d(np.asarray(y0, dtype=dtype)).copy()
    x_curr = dtype(x0)
    h_t = dtype(h)

    xs = [float(x_curr)]
    ys = [y_curr.copy()]
    hs: list[float] = []
    n_eval = 0

    if n_pasos is not None:
        for _ in range(n_pasos):
            y_curr, ev = euler_mejorado_step(f, float(x_curr), y_curr, float(h_t), dtype=dtype)
            x_curr = dtype(x_curr + h_t)
            n_eval += ev
            xs.append(float(x_curr))
            ys.append(y_curr.copy())
            hs.append(float(h_t))
    else:
        assert xf is not None
        xf_t = dtype(xf)
        if xf_t < x_curr:
            raise ValueError("'xf' debe ser mayor o igual que 'x0'.")
        eps = float(np.finfo(dtype).eps) * max(1.0, abs(float(xf_t))) * 16.0
        while float(x_curr) < float(xf_t) - eps:
            step = float(h_t)
            if ajustar_ultimo_paso and float(x_curr) + step > float(xf_t):
                step = float(xf_t - x_curr)
            y_curr, ev = euler_mejorado_step(f, float(x_curr), y_curr, step, dtype=dtype)
            x_curr = dtype(float(x_curr) + step)
            n_eval += ev
            xs.append(float(x_curr))
            ys.append(y_curr.copy())
            hs.append(step)

    y_arr = np.array(ys, dtype=dtype)
    if is_scalar:
        y_arr = y_arr[:, 0]

    return EdoResult(
        x=np.array(xs, dtype=dtype),
        y=y_arr,
        h_history=np.array(hs, dtype=dtype),
        n_pasos=len(hs),
        n_eval=n_eval,
        metodo="euler_mejorado",
    )


def main() -> None:
    # 1) Problema escalar: y' = y - x^2 + 1, y(0) = 0.5
    f_scalar = lambda x, y: y - x**2 + 1.0
    exact_scalar = lambda x: (x + 1.0) ** 2 - 0.5 * np.exp(x)

    res_coarse = solve_euler_mejorado(f_scalar, x0=0.0, y0=0.5, h=0.1, xf=2.0)
    res_fine = solve_euler_mejorado(f_scalar, x0=0.0, y0=0.5, h=0.01, xf=2.0)
    ref = solve_ivp(lambda x, y: [f_scalar(x, y[0])], (0.0, 2.0), [0.5], method="DOP853", rtol=1e-12, atol=1e-14)

    err_coarse = abs(float(res_coarse.y[-1]) - float(exact_scalar(2.0)))
    err_fine = abs(float(res_fine.y[-1]) - float(exact_scalar(2.0)))
    assert abs(float(ref.y[0, -1]) - float(exact_scalar(2.0))) < 1e-11
    # Orden 2: al dividir h por 10, el error cae ~100x
    assert err_fine < err_coarse / 70.0
    assert err_fine < 1e-3

    # 2) Sistema vectorial (desintegración en cadena como Eulermejorado.f90)
    k1_c, k2_c = 1.5, 1.0
    f_sys = lambda x, y: np.array([-k1_c * y[0], k1_c * y[0] - k2_c * y[1]])
    res_sys = solve_euler_mejorado(f_sys, x0=0.0, y0=[1.0, 0.0], h=0.01, xf=4.0)
    ref_sys = solve_ivp(
        lambda x, y: [-k1_c * y[0], k1_c * y[0] - k2_c * y[1]],
        (0.0, 4.0),
        [1.0, 0.0],
        method="DOP853",
        rtol=1e-12,
        atol=1e-14,
    )
    assert np.allclose(res_sys.y[-1], ref_sys.y[:, -1], atol=1e-4)

    # 3) Verificación de dtype float32
    res_f32 = solve_euler_mejorado(f_scalar, x0=0.0, y0=0.5, h=0.1, n_pasos=10, dtype=np.float32)
    assert res_f32.y.dtype == np.float32

    print(
        f"[euler_mejorado] OK | err(h=0.1)={err_coarse:.3e} | "
        f"err(h=0.01)={err_fine:.3e} | sys_err={np.max(np.abs(res_sys.y[-1] - ref_sys.y[:, -1])):.3e}"
    )


if __name__ == "__main__":
    main()
