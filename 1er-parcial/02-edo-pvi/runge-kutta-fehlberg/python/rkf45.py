"""Método de Runge-Kutta-Fehlberg (RKF45) con paso fijo o adaptativo.

Implementa los coeficientes clásicos de Fehlberg (orden 4 embebido en orden 5)
utilizados en los programas Fortran de la cátedra, con estimación de error local
e = y5 - y4 y ajuste automático de paso h entre h_min y h_max según tol.
"""

from __future__ import annotations

from collections.abc import Callable
from dataclasses import dataclass
import numpy as np
from numpy.typing import ArrayLike
from scipy.integrate import solve_ivp


@dataclass
class RKF45Result:
    x: np.ndarray
    y: np.ndarray
    h_history: np.ndarray
    error_history: np.ndarray
    n_pasos: int
    n_rechazos: int
    n_eval: int
    metodo: str = "rkf45"


def rkf45_step(
    f: Callable[[float, np.ndarray], ArrayLike],
    x: float,
    y: np.ndarray,
    h: float,
    dtype: type[np.floating] = np.float64,
) -> tuple[np.ndarray, np.ndarray, float, int]:
    """Ejecuta un paso de Runge-Kutta-Fehlberg 4(5).

    Retorna ``(y4, y5, err_inf, n_eval)`` donde ``err_inf = ||y5 - y4||_inf``.
    """
    h_t = dtype(h)
    x_t = dtype(x)

    k1 = h_t * np.asarray(f(float(x_t), y), dtype=dtype)
    k2 = h_t * np.asarray(
        f(float(x_t + dtype(0.25) * h_t), (y + dtype(0.25) * k1).astype(dtype)),
        dtype=dtype,
    )
    k3 = h_t * np.asarray(
        f(
            float(x_t + dtype(3.0 / 8.0) * h_t),
            (y + dtype(3.0 / 32.0) * k1 + dtype(9.0 / 32.0) * k2).astype(dtype),
        ),
        dtype=dtype,
    )
    k4 = h_t * np.asarray(
        f(
            float(x_t + dtype(12.0 / 13.0) * h_t),
            (
                y
                + dtype(1932.0 / 2197.0) * k1
                - dtype(7200.0 / 2197.0) * k2
                + dtype(7296.0 / 2197.0) * k3
            ).astype(dtype),
        ),
        dtype=dtype,
    )
    k5 = h_t * np.asarray(
        f(
            float(x_t + h_t),
            (
                y
                + dtype(439.0 / 216.0) * k1
                - dtype(8.0) * k2
                + dtype(3680.0 / 513.0) * k3
                - dtype(845.0 / 4104.0) * k4
            ).astype(dtype),
        ),
        dtype=dtype,
    )
    k6 = h_t * np.asarray(
        f(
            float(x_t + dtype(0.5) * h_t),
            (
                y
                - dtype(8.0 / 27.0) * k1
                + dtype(2.0) * k2
                - dtype(3544.0 / 2565.0) * k3
                + dtype(1859.0 / 4104.0) * k4
                - dtype(11.0 / 40.0) * k5
            ).astype(dtype),
        ),
        dtype=dtype,
    )

    y4 = (
        y
        + dtype(25.0 / 216.0) * k1
        + dtype(1408.0 / 2565.0) * k3
        + dtype(2197.0 / 4104.0) * k4
        - dtype(0.2) * k5
    ).astype(dtype)

    e_vec = (
        dtype(1.0 / 360.0) * k1
        - dtype(128.0 / 4275.0) * k3
        - dtype(2197.0 / 75240.0) * k4
        + dtype(1.0 / 50.0) * k5
        + dtype(2.0 / 55.0) * k6
    ).astype(dtype)

    y5 = (y4 + e_vec).astype(dtype)
    err = float(np.max(np.abs(e_vec)))
    return y4, y5, err, 6


def solve_rkf45(
    f: Callable[[float, np.ndarray], ArrayLike],
    x0: float,
    y0: ArrayLike,
    xf: float | None = None,
    h: float = 0.1,
    tol: float = 1e-6,
    h_min: float = 1e-10,
    h_max: float = 1.0,
    adaptive: bool = True,
    n_pasos: int | None = None,
    max_pasos: int = 100_000,
    safety: float = 0.84,
    usar_orden5: bool = False,
    dtype: type[np.floating] = np.float64,
) -> RKF45Result:
    """Resuelve dy/dx = f(x, y), y(x0) = y0 mediante RKF45 (paso adaptativo o fijo)."""
    if h <= 0:
        raise ValueError("El paso 'h' debe ser positivo.")

    is_scalar = np.ndim(y0) == 0
    y_curr = np.atleast_1d(np.asarray(y0, dtype=dtype)).copy()
    x_curr = float(dtype(x0))

    xs = [x_curr]
    ys = [y_curr.copy()]
    hs: list[float] = []
    errs: list[float] = []
    n_eval = 0
    n_rechazos = 0

    if not adaptive:
        if n_pasos is None and xf is None:
            raise ValueError("En modo fijo debe especificar 'xf' o 'n_pasos'.")
        if n_pasos is not None:
            for _ in range(n_pasos):
                y4, y5, err, ev = rkf45_step(f, x_curr, y_curr, h, dtype=dtype)
                y_curr = y5 if usar_orden5 else y4
                x_curr = float(dtype(x_curr + h))
                n_eval += ev
                xs.append(x_curr)
                ys.append(y_curr.copy())
                hs.append(float(h))
                errs.append(err)
        else:
            assert xf is not None
            xf_f = float(dtype(xf))
            eps = float(np.finfo(dtype).eps) * max(1.0, abs(xf_f)) * 16.0
            while x_curr < xf_f - eps:
                step = min(float(h), xf_f - x_curr)
                y4, y5, err, ev = rkf45_step(f, x_curr, y_curr, step, dtype=dtype)
                y_curr = y5 if usar_orden5 else y4
                x_curr = float(dtype(x_curr + step))
                n_eval += ev
                xs.append(x_curr)
                ys.append(y_curr.copy())
                hs.append(step)
                errs.append(err)
    else:
        if xf is None:
            raise ValueError("En modo adaptativo debe especificar 'xf'.")
        xf_f = float(dtype(xf))
        if xf_f < x_curr:
            raise ValueError("'xf' debe ser mayor o igual que 'x0'.")
        h_curr = min(max(float(h), h_min), h_max)
        eps = float(np.finfo(dtype).eps) * max(1.0, abs(xf_f)) * 16.0
        pasos = 0

        while x_curr < xf_f - eps:
            if pasos >= max_pasos:
                raise RuntimeError(f"RKF45 excedió max_pasos={max_pasos}.")
            step = min(h_curr, xf_f - x_curr)
            y4, y5, err, ev = rkf45_step(f, x_curr, y_curr, step, dtype=dtype)
            n_eval += ev

            if err <= tol or step <= h_min * (1.0 + 1e-12):
                y_curr = y5 if usar_orden5 else y4
                x_curr = float(dtype(x_curr + step))
                xs.append(x_curr)
                ys.append(y_curr.copy())
                hs.append(step)
                errs.append(err)
                pasos += 1
                if err == 0.0:
                    factor = 2.0
                else:
                    factor = safety * (tol / err) ** 0.2
                h_curr = min(max(step * min(factor, 4.0), h_min), h_max)
            else:
                n_rechazos += 1
                factor = safety * (tol / err) ** 0.25
                h_curr = max(step * max(factor, 0.1), h_min)

    y_arr = np.array(ys, dtype=dtype)
    if is_scalar:
        y_arr = y_arr[:, 0]

    return RKF45Result(
        x=np.array(xs, dtype=dtype),
        y=y_arr,
        h_history=np.array(hs, dtype=dtype),
        error_history=np.array(errs, dtype=dtype),
        n_pasos=len(hs),
        n_rechazos=n_rechazos,
        n_eval=n_eval,
        metodo="rkf45",
    )


def main() -> None:
    # 1) Problema escalar: y' = y - x^2 + 1, y(0) = 0.5
    f_scalar = lambda x, y: y - x**2 + 1.0
    exact_scalar = lambda x: (x + 1.0) ** 2 - 0.5 * np.exp(x)

    res_adapt = solve_rkf45(f_scalar, x0=0.0, y0=0.5, xf=2.0, h=0.5, tol=1e-7, adaptive=True)
    res_adapt5 = solve_rkf45(f_scalar, x0=0.0, y0=0.5, xf=2.0, h=0.5, tol=1e-7, adaptive=True, usar_orden5=True)
    ref = solve_ivp(lambda x, y: [f_scalar(x, y[0])], (0.0, 2.0), [0.5], method="RK45", rtol=1e-9, atol=1e-11)
    err_adapt = abs(float(res_adapt.y[-1]) - float(exact_scalar(2.0)))
    err_adapt5 = abs(float(res_adapt5.y[-1]) - float(exact_scalar(2.0)))
    assert err_adapt < 5e-6
    assert err_adapt5 < 1e-7
    assert abs(float(res_adapt5.y[-1]) - float(ref.y[0, -1])) < 1e-7

    # 2) Modo paso fijo
    res_fixed = solve_rkf45(f_scalar, x0=0.0, y0=0.5, xf=2.0, h=0.1, adaptive=False)
    err_fixed = abs(float(res_fixed.y[-1]) - float(exact_scalar(2.0)))
    assert err_fixed < 1e-6

    # 3) Sistema oscilatorio rígido/suave (ejemplo tipo circuito RLC / Van der Pol suave)
    f_sys = lambda x, y: np.array([y[1], 0.5 * (1.0 - y[0] ** 2) * y[1] - y[0]])
    res_sys = solve_rkf45(f_sys, x0=0.0, y0=[2.0, 0.0], xf=6.0, h=0.2, tol=1e-6, adaptive=True)
    ref_sys = solve_ivp(
        lambda x, y: [y[1], 0.5 * (1.0 - y[0] ** 2) * y[1] - y[0]],
        (0.0, 6.0),
        [2.0, 0.0],
        method="DOP853",
        rtol=1e-11,
        atol=1e-13,
    )
    assert np.allclose(res_sys.y[-1], ref_sys.y[:, -1], atol=1e-5)

    # 4) Verificación de dtype float32
    res_f32 = solve_rkf45(f_scalar, x0=0.0, y0=0.5, xf=1.0, h=0.1, tol=1e-4, dtype=np.float32)
    assert res_f32.y.dtype == np.float32

    print(
        f"[rkf45] OK | adapt_err={err_adapt:.3e} (pasos={res_adapt.n_pasos}, rechazos={res_adapt.n_rechazos}) | "
        f"fixed_err={err_fixed:.3e} | sys_err={np.max(np.abs(res_sys.y[-1] - ref_sys.y[:, -1])):.3e}"
    )


if __name__ == "__main__":
    main()
