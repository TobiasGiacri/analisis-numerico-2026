"""Método de Euler Simple (1er orden) para EDO/PVI escalares y sistemas.

Expone parámetros equivalentes a los programas Fortran de la cátedra:
x0, y0 (escalar o vector), h, xf o n_pasos, y dtype (float64 / float32).
Fórmula: y_{n+1} = y_n + h * f(x_n, y_n).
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
    metodo: str = "euler_simple"


def euler_simple_step(
    f: Callable[[float, np.ndarray], ArrayLike],
    x: float,
    y: np.ndarray,
    h: float,
    dtype: type[np.floating] = np.float64,
) -> tuple[np.ndarray, int]:
    """Ejecuta un paso de Euler Simple: y_{n+1} = y_n + h * f(x_n, y_n)."""
    dy = np.asarray(f(x, y), dtype=dtype)
    y_next = (y + dtype(h) * dy).astype(dtype)
    return y_next, 1


def solve_euler_simple(
    f: Callable[[float, np.ndarray], ArrayLike],
    x0: float,
    y0: ArrayLike,
    h: float,
    xf: float | None = None,
    n_pasos: int | None = None,
    dtype: type[np.floating] = np.float64,
    ajustar_ultimo_paso: bool = True,
) -> EdoResult:
    """Resuelve dy/dx = f(x, y), y(x0) = y0 mediante Euler Simple.

    Se debe especificar ``xf`` o ``n_pasos`` (o ambos; si se dan ambos, prevalece ``n_pasos``).
    """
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
            y_curr, ev = euler_simple_step(f, float(x_curr), y_curr, float(h_t), dtype=dtype)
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
            y_curr, ev = euler_simple_step(f, float(x_curr), y_curr, step, dtype=dtype)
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
        metodo="euler_simple",
    )


def main() -> None:
    # 1) Problema escalar: y' = y - x^2 + 1, y(0) = 0.5 -> exacta: (x+1)^2 - 0.5*e^x
    f_scalar = lambda x, y: y - x**2 + 1.0
    exact_scalar = lambda x: (x + 1.0) ** 2 - 0.5 * np.exp(x)

    res_coarse = solve_euler_simple(f_scalar, x0=0.0, y0=0.5, h=0.05, xf=2.0)
    res_fine = solve_euler_simple(f_scalar, x0=0.0, y0=0.5, h=0.005, xf=2.0)
    ref = solve_ivp(lambda x, y: [f_scalar(x, y[0])], (0.0, 2.0), [0.5], method="DOP853", rtol=1e-12, atol=1e-14)

    err_coarse = abs(float(res_coarse.y[-1]) - float(exact_scalar(2.0)))
    err_fine = abs(float(res_fine.y[-1]) - float(exact_scalar(2.0)))
    assert abs(float(ref.y[0, -1]) - float(exact_scalar(2.0))) < 1e-11
    # Convergencia O(h): al dividir h por 10, el error global cae ~10x
    assert err_fine < err_coarse / 8.0
    assert err_fine < 0.05

    # 2) Sistema vectorial (oscilador armónico): y1' = y2, y2' = -y1, y(0) = [1, 0]
    f_sys = lambda x, y: np.array([y[1], -y[0]])
    res_sys = solve_euler_simple(f_sys, x0=0.0, y0=[1.0, 0.0], h=0.001, n_pasos=1000)
    ref_sys = solve_ivp(lambda x, y: [y[1], -y[0]], (0.0, 1.0), [1.0, 0.0], method="DOP853", rtol=1e-12, atol=1e-14)
    assert res_sys.y.shape == (1001, 2)
    assert np.allclose(res_sys.y[-1], ref_sys.y[:, -1], atol=2e-3)

    # 3) Verificación de dtype float32
    res_f32 = solve_euler_simple(f_scalar, x0=0.0, y0=0.5, h=0.1, n_pasos=10, dtype=np.float32)
    assert res_f32.y.dtype == np.float32

    print(
        f"[euler_simple] OK | err(h=0.05)={err_coarse:.3e} | "
        f"err(h=0.005)={err_fine:.3e} | sys_err={np.max(np.abs(res_sys.y[-1] - ref_sys.y[:, -1])):.3e}"
    )


if __name__ == "__main__":
    main()
