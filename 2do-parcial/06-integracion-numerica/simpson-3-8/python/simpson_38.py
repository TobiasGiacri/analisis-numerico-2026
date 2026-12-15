"""Parameterized Composite Simpson 3/8 Rule (UNMdP - Analisis Numerico).

Supports:
- Function f(x) on [a, b] with n subintervals multiple of 3 (n >= 3)
- Tabulated equispaced y values with step h (len(y) - 1 multiple of 3)
- Per-subinterval (triple of steps) area breakdown
- Configurable dtype (np.float32 / np.float64)
"""

from __future__ import annotations

from dataclasses import dataclass
from typing import Callable, Sequence

import numpy as np


@dataclass
class Simpson38Result:
    value: float
    n_subintervals: int
    h: float
    subinterval_areas: list[float]
    x: np.ndarray
    y: np.ndarray


def simpson_38_tabulado(
    y: Sequence[float] | np.ndarray,
    h: float,
    x0: float = 0.0,
    dtype: type = np.float64,
) -> Simpson38Result:
    """Integrate equispaced tabulated values y with step h using composite Simpson 3/8."""
    y_arr = np.asarray(y, dtype=dtype)
    if y_arr.ndim != 1 or len(y_arr) < 4:
        raise ValueError("y must be a 1D sequence with at least 4 points")
    n = len(y_arr) - 1
    if n % 3 != 0:
        raise ValueError(f"Number of subintervals (len(y) - 1 = {n}) must be a multiple of 3 for Simpson 3/8")

    h_val = dtype(h)
    x_arr = dtype(x0) + np.arange(len(y_arr), dtype=dtype) * h_val

    areas: list[float] = []
    total = dtype(0.0)
    coeff = dtype(3.0) / dtype(8.0) * h_val
    for i in range(0, n, 3):
        area = dtype(coeff * (y_arr[i] + dtype(3.0) * y_arr[i + 1] + dtype(3.0) * y_arr[i + 2] + y_arr[i + 3]))
        areas.append(float(area))
        total = dtype(total + area)

    return Simpson38Result(
        value=float(total),
        n_subintervals=n,
        h=float(h_val),
        subinterval_areas=areas,
        x=x_arr,
        y=y_arr,
    )


def simpson_38_funcion(
    f: Callable[[float], float],
    a: float,
    b: float,
    n: int,
    dtype: type = np.float64,
) -> Simpson38Result:
    """Integrate f(x) on [a, b] using composite Simpson 3/8 with n multiple of 3."""
    if n < 3 or n % 3 != 0:
        raise ValueError("n must be a multiple of 3 >= 3")
    h = dtype((dtype(b) - dtype(a)) / dtype(n))
    x = np.linspace(dtype(a), dtype(b), n + 1, dtype=dtype)
    y = np.array([dtype(f(float(xi))) for xi in x], dtype=dtype)
    return simpson_38_tabulado(y, h=float(h), x0=float(a), dtype=dtype)


def main() -> None:
    from scipy.integrate import quad

    f = lambda x: np.sin(x) + 0.25 * x**4
    a, b = 0.0, 3.0

    ref_quad, _ = quad(f, a, b)
    res = simpson_38_funcion(f, a, b, n=90)

    assert np.isclose(res.value, ref_quad, rtol=1e-6, atol=1e-6)
    assert np.isclose(sum(res.subinterval_areas), res.value, rtol=1e-12, atol=1e-12)

    # Exactness for cubic polynomial with a single 3/8 block (n=3)
    cubic = lambda x: -2.0 * x**3 + 4.0 * x**2 - x + 7.0
    res_cubic = simpson_38_funcion(cubic, -1.0, 2.0, n=3)
    ref_cubic, _ = quad(cubic, -1.0, 2.0)
    assert np.isclose(res_cubic.value, ref_cubic, rtol=1e-13, atol=1e-13)

    print(f"simpson_38_funcion(n=90): {res.value:.10f} (quad={ref_quad:.10f})")
    print(f"simpson_38 cubic exactness (n=3): {res_cubic.value:.10f} (quad={ref_cubic:.10f})")


if __name__ == "__main__":
    main()
