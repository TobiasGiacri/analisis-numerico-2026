"""Cubic Spline Interpolation (Splines Cubicos).

Implements natural and clamped cubic splines using the tridiagonal system for
second-derivative coefficients c_j (matching C5E0SplinesCubicos/main.f90 where
S_j(x) = a_j + b_j(x - x_j) + c_j(x - x_j)^2 + d_j(x - x_j)^3) and validates
against scipy.interpolate.CubicSpline.
"""

from __future__ import annotations

from dataclasses import dataclass
from typing import Literal

import numpy as np
from scipy.interpolate import CubicSpline as ScipyCubicSpline
from scipy.linalg import solve_banded


@dataclass
class CubicSplineResult:
    x: np.ndarray  # length n + 1
    y: np.ndarray  # length n + 1
    h: np.ndarray  # length n
    bc_type: Literal["natural", "clamped"]
    a: np.ndarray  # length n
    b: np.ndarray  # length n
    c: np.ndarray  # length n (interval quadratic coeffs)
    d: np.ndarray  # length n


def fit_cubic_spline(
    x: np.ndarray,
    y: np.ndarray,
    bc_type: Literal["natural", "clamped"] = "natural",
    clamped_derivs: tuple[float, float] | None = None,
    dtype: type = np.float64,
) -> CubicSplineResult:
    """Fit a natural or clamped cubic spline through (x, y)."""
    x_arr = np.asarray(x, dtype=dtype)
    y_arr = np.asarray(y, dtype=dtype)
    if x_arr.shape != y_arr.shape or x_arr.ndim != 1 or len(x_arr) < 3:
        raise ValueError("x and y must be 1D arrays with at least 3 points.")
    h = np.diff(x_arr)
    if np.any(h <= 0):
        raise ValueError("x must be strictly increasing.")

    n = len(x_arr) - 1  # number of intervals
    # Tridiagonal system of size (n + 1) in banded format for solve_banded((1, 1), ab, rhs)
    ab = np.zeros((3, n + 1), dtype=dtype)
    rhs = np.zeros(n + 1, dtype=dtype)

    for i in range(1, n):
        ab[0, i + 1] = h[i]  # upper diagonal at column i+1
        ab[1, i] = 2.0 * (h[i - 1] + h[i])  # main diagonal
        ab[2, i - 1] = h[i - 1]  # lower diagonal at column i-1
        rhs[i] = 3.0 * ((y_arr[i + 1] - y_arr[i]) / h[i] - (y_arr[i] - y_arr[i - 1]) / h[i - 1])

    if bc_type == "natural":
        ab[1, 0] = 1.0
        ab[0, 1] = 0.0
        rhs[0] = 0.0
        ab[2, n - 1] = 0.0
        ab[1, n] = 1.0
        rhs[n] = 0.0
    elif bc_type == "clamped":
        if clamped_derivs is None or len(clamped_derivs) != 2:
            raise ValueError("clamped_derivs=(f'(x_0), f'(x_n)) is required for clamped splines.")
        fp0, fpn = dtype(clamped_derivs[0]), dtype(clamped_derivs[1])
        ab[1, 0] = 2.0 * h[0]
        ab[0, 1] = h[0]
        rhs[0] = 3.0 * ((y_arr[1] - y_arr[0]) / h[0] - fp0)
        ab[2, n - 1] = h[n - 1]
        ab[1, n] = 2.0 * h[n - 1]
        rhs[n] = 3.0 * (fpn - (y_arr[n] - y_arr[n - 1]) / h[n - 1])
    else:
        raise ValueError(f"bc_type must be 'natural' or 'clamped', got {bc_type!r}.")

    c_all = solve_banded((1, 1), ab, rhs)
    a = y_arr[:-1].copy()
    c = c_all[:-1].copy()
    b = (y_arr[1:] - y_arr[:-1]) / h - h * (2.0 * c_all[:-1] + c_all[1:]) / 3.0
    d = (c_all[1:] - c_all[:-1]) / (3.0 * h)

    return CubicSplineResult(
        x=x_arr,
        y=y_arr,
        h=h,
        bc_type=bc_type,
        a=a,
        b=b,
        c=c,
        d=d,
    )


def eval_cubic_spline(
    spline: CubicSplineResult, x_eval: np.ndarray | float, dtype: type = np.float64
) -> np.ndarray:
    """Evaluate the piecewise cubic spline at x_eval."""
    xe = np.asarray(x_eval, dtype=dtype)
    scalar = xe.ndim == 0
    xe_1d = np.atleast_1d(xe)

    idx = np.searchsorted(spline.x, xe_1d, side="right") - 1
    idx = np.clip(idx, 0, len(spline.h) - 1)
    dx = xe_1d - spline.x[idx]
    vals = spline.a[idx] + dx * (spline.b[idx] + dx * (spline.c[idx] + dx * spline.d[idx]))
    return vals[0] if scalar else vals


def main() -> None:
    # 1. Natural spline from C5E0SplinesCubicos/main.f90
    h = np.array([1.0, 3.0, 1.0, 1.0, 1.0, 2.0, 3.0, 4.0], dtype=np.float64)
    x = np.concatenate(([1.0], 1.0 + np.cumsum(h)))
    y = np.array([3.0, 3.7, 3.9, 4.2, 5.7, 6.6, 7.1, 6.7, 4.5], dtype=np.float64)

    nat = fit_cubic_spline(x, y, bc_type="natural")
    sp_nat = ScipyCubicSpline(x, y, bc_type="natural")
    # SciPy stores coeffs as shape (4, n) ordered [d, c, b, a]
    assert np.allclose(nat.d, sp_nat.c[0], rtol=1e-12, atol=1e-12)
    assert np.allclose(nat.c, sp_nat.c[1], rtol=1e-12, atol=1e-12)
    assert np.allclose(nat.b, sp_nat.c[2], rtol=1e-12, atol=1e-12)
    assert np.allclose(nat.a, sp_nat.c[3], rtol=1e-12, atol=1e-12)

    x_grid = np.linspace(x[0], x[-1], 50)
    assert np.allclose(eval_cubic_spline(nat, x_grid), sp_nat(x_grid), rtol=1e-12, atol=1e-12)

    # 2. Clamped spline on sin(x)
    xc = np.linspace(0.0, np.pi, 6)
    yc = np.sin(xc)
    derivs = (np.cos(xc[0]), np.cos(xc[-1]))
    clp = fit_cubic_spline(xc, yc, bc_type="clamped", clamped_derivs=derivs)
    sp_clp = ScipyCubicSpline(xc, yc, bc_type=((1, derivs[0]), (1, derivs[1])))

    x_grid_c = np.linspace(0.0, np.pi, 40)
    assert np.allclose(eval_cubic_spline(clp, x_grid_c), sp_clp(x_grid_c), rtol=1e-12, atol=1e-12)
    print("Validacion Splines Cubicos (natural y clamped) vs scipy.interpolate.CubicSpline: OK")


if __name__ == "__main__":
    main()
