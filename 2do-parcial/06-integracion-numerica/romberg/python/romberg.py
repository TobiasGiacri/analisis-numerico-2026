"""Parameterized Romberg Integration (UNMdP - Analisis Numerico).

Supports:
- Function f(x) on [a, b] with max_levels (2^m subintervals) and optional tol
- Tabulated equispaced (x, y) data with 2^m + 1 points
- Full Romberg / Richardson extrapolation table R[i, j]
- Configurable dtype (np.float32 / np.float64)
"""

from __future__ import annotations

from dataclasses import dataclass
from typing import Callable, Sequence

import numpy as np


@dataclass
class RombergResult:
    value: float
    table: np.ndarray
    levels: int
    error_est: float
    converged: bool


def romberg_funcion(
    f: Callable[[float], float],
    a: float,
    b: float,
    max_levels: int = 8,
    tol: float | None = 1e-10,
    dtype: type = np.float64,
) -> RombergResult:
    """Integrate f(x) on [a, b] via Romberg integration (Richardson extrapolation on trapezoids)."""
    if max_levels < 1:
        raise ValueError("max_levels must be >= 1")

    a_val = dtype(a)
    b_val = dtype(b)
    table = np.zeros((max_levels + 1, max_levels + 1), dtype=dtype)

    h = dtype(b_val - a_val)
    table[0, 0] = dtype(dtype(0.5) * h * (dtype(f(float(a_val))) + dtype(f(float(b_val)))))

    converged = False
    last_i = 0
    error_est = float("inf")

    for i in range(1, max_levels + 1):
        h = dtype(h * dtype(0.5))
        n_new = 2 ** (i - 1)
        mid_sum = dtype(0.0)
        for k in range(1, n_new + 1):
            xk = dtype(a_val + dtype(2 * k - 1) * h)
            mid_sum = dtype(mid_sum + dtype(f(float(xk))))

        table[i, 0] = dtype(dtype(0.5) * table[i - 1, 0] + h * mid_sum)

        factor = dtype(4.0)
        for j in range(1, i + 1):
            table[i, j] = dtype((factor * table[i, j - 1] - table[i - 1, j - 1]) / (factor - dtype(1.0)))
            factor = dtype(factor * dtype(4.0))

        last_i = i
        error_est = abs(float(table[i, i] - table[i - 1, i - 1]))
        if tol is not None and error_est < tol:
            converged = True
            break

    used_table = table[: last_i + 1, : last_i + 1]
    return RombergResult(
        value=float(used_table[last_i, last_i]),
        table=used_table,
        levels=last_i,
        error_est=error_est,
        converged=converged,
    )


def romberg_tabulado(
    x: Sequence[float] | np.ndarray,
    y: Sequence[float] | np.ndarray,
    dtype: type = np.float64,
) -> RombergResult:
    """Compute Romberg table from equispaced tabulated (x, y) with 2^m + 1 points."""
    x_arr = np.asarray(x, dtype=dtype)
    y_arr = np.asarray(y, dtype=dtype)
    if x_arr.ndim != 1 or y_arr.ndim != 1 or len(x_arr) != len(y_arr):
        raise ValueError("x and y must be 1D sequences of equal length")

    n_sub = len(x_arr) - 1
    if n_sub < 1 or (n_sub & (n_sub - 1)) != 0:
        raise ValueError(f"Number of subintervals (len(x) - 1 = {n_sub}) must be a power of 2")

    m = int(np.log2(n_sub))
    table = np.zeros((m + 1, m + 1), dtype=dtype)
    span = dtype(x_arr[-1] - x_arr[0])

    for i in range(m + 1):
        step = 2 ** (m - i)
        pts = y_arr[::step]
        h_i = dtype(span / dtype(2**i))
        table[i, 0] = dtype(h_i * (dtype(0.5) * pts[0] + np.sum(pts[1:-1], dtype=dtype) + dtype(0.5) * pts[-1]))

    for j in range(1, m + 1):
        factor = dtype(4**j)
        for i in range(j, m + 1):
            table[i, j] = dtype((factor * table[i, j - 1] - table[i - 1, j - 1]) / (factor - dtype(1.0)))

    error_est = abs(float(table[m, m] - table[m - 1, m - 1]))
    return RombergResult(
        value=float(table[m, m]),
        table=table,
        levels=m,
        error_est=error_est,
        converged=True,
    )


def main() -> None:
    from scipy.integrate import quad

    f = lambda x: np.cos(x) + np.exp(-x)
    a, b = 0.0, 2.0

    ref_quad, _ = quad(f, a, b)
    res_func = romberg_funcion(f, a, b, max_levels=8, tol=1e-12)
    assert res_func.converged
    assert np.isclose(res_func.value, ref_quad, rtol=1e-11, atol=1e-11)

    # Tabulated test with 2^4 + 1 = 17 points
    x_pts = np.linspace(a, b, 17)
    y_pts = f(x_pts)
    res_tab = romberg_tabulado(x_pts, y_pts)
    assert np.isclose(res_tab.value, ref_quad, rtol=1e-9, atol=1e-9)

    print(
        f"romberg_funcion(levels={res_func.levels}): {res_func.value:.12f} "
        f"(quad={ref_quad:.12f}, err_est={res_func.error_est:.2e})"
    )
    print(f"romberg_tabulado(m=4): {res_tab.value:.12f} (quad={ref_quad:.12f})")


if __name__ == "__main__":
    main()
