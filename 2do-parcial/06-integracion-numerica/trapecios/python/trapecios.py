"""Parameterized Composite Trapezoidal Rule (UNMdP - Analisis Numerico).

Supports:
- Function f(x) on [a, b] with n subintervals (or x0, step h, n subintervals)
- Tabulated (x, y) data (equispaced or non-equispaced)
- Tabulated y values with uniform step h
- Configurable dtype (np.float32 / np.float64)
"""

from __future__ import annotations

from dataclasses import dataclass
from typing import Callable, Sequence

import numpy as np


@dataclass
class TrapeciosResult:
    value: float
    n_subintervals: int
    h: float | None
    x: np.ndarray
    y: np.ndarray


def trapecios_funcion(
    f: Callable[[float], float],
    a: float,
    b: float,
    n: int,
    dtype: type = np.float64,
) -> TrapeciosResult:
    """Integrate f(x) on [a, b] using the composite trapezoidal rule with n subintervals."""
    if n < 1:
        raise ValueError("n must be >= 1")
    h = dtype((dtype(b) - dtype(a)) / dtype(n))
    x = np.linspace(dtype(a), dtype(b), n + 1, dtype=dtype)
    y = np.array([dtype(f(float(xi))) for xi in x], dtype=dtype)
    integral = dtype(h * (dtype(0.5) * y[0] + np.sum(y[1:-1], dtype=dtype) + dtype(0.5) * y[-1]))
    return TrapeciosResult(
        value=float(integral),
        n_subintervals=n,
        h=float(h),
        x=x,
        y=y,
    )


def trapecios_tabulado_h(
    y: Sequence[float] | np.ndarray,
    h: float,
    x0: float = 0.0,
    dtype: type = np.float64,
) -> TrapeciosResult:
    """Integrate tabulated equispaced y values with uniform step h."""
    y_arr = np.asarray(y, dtype=dtype)
    if y_arr.ndim != 1 or len(y_arr) < 2:
        raise ValueError("y must be a 1D sequence with at least 2 points")
    n = len(y_arr) - 1
    h_val = dtype(h)
    x_arr = dtype(x0) + np.arange(len(y_arr), dtype=dtype) * h_val
    integral = dtype(
        h_val * (dtype(0.5) * y_arr[0] + np.sum(y_arr[1:-1], dtype=dtype) + dtype(0.5) * y_arr[-1])
    )
    return TrapeciosResult(
        value=float(integral),
        n_subintervals=n,
        h=float(h_val),
        x=x_arr,
        y=y_arr,
    )


def trapecios_puntos(
    x: Sequence[float] | np.ndarray,
    y: Sequence[float] | np.ndarray,
    dtype: type = np.float64,
) -> TrapeciosResult:
    """Integrate tabulated (x, y) points (supports non-equispaced nodes)."""
    x_arr = np.asarray(x, dtype=dtype)
    y_arr = np.asarray(y, dtype=dtype)
    if x_arr.ndim != 1 or y_arr.ndim != 1 or len(x_arr) != len(y_arr):
        raise ValueError("x and y must be 1D sequences of equal length")
    if len(x_arr) < 2:
        raise ValueError("At least 2 points are required")

    dx = np.diff(x_arr)
    integral = np.sum(dx * (y_arr[:-1] + y_arr[1:]) * dtype(0.5), dtype=dtype)
    h_val = float(dx[0]) if np.allclose(dx, dx[0]) else None
    return TrapeciosResult(
        value=float(integral),
        n_subintervals=len(x_arr) - 1,
        h=h_val,
        x=x_arr,
        y=y_arr,
    )


def main() -> None:
    from scipy.integrate import quad, trapezoid

    f = lambda x: np.sin(x) + 0.5 * x**2
    a, b = 0.0, np.pi

    ref_quad, _ = quad(f, a, b)
    res_func = trapecios_funcion(f, a, b, n=1000)
    ref_trap = trapezoid(res_func.y, res_func.x)

    assert np.isclose(res_func.value, ref_trap, rtol=1e-12, atol=1e-12)
    assert np.isclose(res_func.value, ref_quad, rtol=1e-5, atol=1e-5)

    # Non-equispaced tabulated test
    x_pts = np.array([0.0, 0.3, 0.9, 1.5, 2.4, np.pi])
    y_pts = f(x_pts)
    res_pts = trapecios_puntos(x_pts, y_pts)
    ref_pts = trapezoid(y_pts, x_pts)
    assert np.isclose(res_pts.value, ref_pts, rtol=1e-12, atol=1e-12)

    # Uniform step tabulated test
    res_h = trapecios_tabulado_h(res_func.y, res_func.h, x0=a)
    assert np.isclose(res_h.value, ref_trap, rtol=1e-12, atol=1e-12)

    print(f"trapecios_funcion(n=1000): {res_func.value:.10f} (quad={ref_quad:.10f})")
    print(f"trapecios_puntos(non-equispaced): {res_pts.value:.10f} (trapezoid={ref_pts:.10f})")


if __name__ == "__main__":
    main()
