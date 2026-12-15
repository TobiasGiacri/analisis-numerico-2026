"""Parameterized Composite Simpson 1/3 Rule (UNMdP - Analisis Numerico).

Supports:
- Function f(x) on [a, b] with an even number of subintervals n (n >= 2)
- Tabulated equispaced y values with step h (odd number of points, len(y) - 1 even)
- Per-subinterval (pair of steps) area breakdown
- Configurable dtype (np.float32 / np.float64)
"""

from __future__ import annotations

from dataclasses import dataclass
from typing import Callable, Sequence

import numpy as np


@dataclass
class Simpson13Result:
    value: float
    n_subintervals: int
    h: float
    subinterval_areas: list[float]
    x: np.ndarray
    y: np.ndarray


def simpson_13_tabulado(
    y: Sequence[float] | np.ndarray,
    h: float,
    x0: float = 0.0,
    dtype: type = np.float64,
) -> Simpson13Result:
    """Integrate equispaced tabulated values y with step h using composite Simpson 1/3."""
    y_arr = np.asarray(y, dtype=dtype)
    if y_arr.ndim != 1 or len(y_arr) < 3:
        raise ValueError("y must be a 1D sequence with at least 3 points")
    n = len(y_arr) - 1
    if n % 2 != 0:
        raise ValueError(f"Number of subintervals (len(y) - 1 = {n}) must be even for Simpson 1/3")

    h_val = dtype(h)
    x_arr = dtype(x0) + np.arange(len(y_arr), dtype=dtype) * h_val

    areas: list[float] = []
    for i in range(0, n, 2):
        area = dtype((h_val / dtype(3.0)) * (y_arr[i] + dtype(4.0) * y_arr[i + 1] + y_arr[i + 2]))
        areas.append(float(area))

    integral = dtype(
        (h_val / dtype(3.0))
        * (
            y_arr[0]
            + dtype(4.0) * np.sum(y_arr[1:-1:2], dtype=dtype)
            + dtype(2.0) * np.sum(y_arr[2:-2:2], dtype=dtype)
            + y_arr[-1]
        )
    )
    return Simpson13Result(
        value=float(integral),
        n_subintervals=n,
        h=float(h_val),
        subinterval_areas=areas,
        x=x_arr,
        y=y_arr,
    )


def simpson_13_funcion(
    f: Callable[[float], float],
    a: float,
    b: float,
    n: int,
    dtype: type = np.float64,
) -> Simpson13Result:
    """Integrate f(x) on [a, b] using composite Simpson 1/3 with even n subintervals."""
    if n < 2 or n % 2 != 0:
        raise ValueError("n must be an even integer >= 2")
    h = dtype((dtype(b) - dtype(a)) / dtype(n))
    x = np.linspace(dtype(a), dtype(b), n + 1, dtype=dtype)
    y = np.array([dtype(f(float(xi))) for xi in x], dtype=dtype)
    return simpson_13_tabulado(y, h=float(h), x0=float(a), dtype=dtype)


def main() -> None:
    from scipy.integrate import quad, simpson

    f = lambda x: np.exp(-x) * np.cos(2.0 * x) + x**3
    a, b = 0.0, 2.0

    ref_quad, _ = quad(f, a, b)
    res = simpson_13_funcion(f, a, b, n=40)
    ref_simp = simpson(res.y, x=res.x)

    assert np.isclose(res.value, ref_simp, rtol=1e-12, atol=1e-12)
    assert np.isclose(res.value, ref_quad, rtol=1e-7, atol=1e-7)
    assert np.isclose(sum(res.subinterval_areas), res.value, rtol=1e-12, atol=1e-12)

    # Exactness for cubic polynomial
    cubic = lambda x: 3.0 * x**3 - 2.0 * x**2 + 5.0 * x - 1.0
    res_cubic = simpson_13_funcion(cubic, -1.0, 3.0, n=2)
    ref_cubic, _ = quad(cubic, -1.0, 3.0)
    assert np.isclose(res_cubic.value, ref_cubic, rtol=1e-13, atol=1e-13)

    print(f"simpson_13_funcion(n=40): {res.value:.10f} (quad={ref_quad:.10f})")
    print(f"simpson_13 cubic exactness (n=2): {res_cubic.value:.10f} (quad={ref_cubic:.10f})")


if __name__ == "__main__":
    main()
