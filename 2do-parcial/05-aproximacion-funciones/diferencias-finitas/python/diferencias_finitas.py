"""Newton-Gregory Finite Differences (Diferencias Finitas Ascendentes y Descendentes).

Implements forward (ascendente) and backward (descendente) finite-difference
polynomials for equispaced nodes, matching the catedra's Fortran formulation
with s = (x - x_0)/h and s = (x - x_n)/h.
"""

from __future__ import annotations

import math
from dataclasses import dataclass
from typing import Literal

import numpy as np
from scipy.interpolate import BarycentricInterpolator


@dataclass
class FiniteDifferencesResult:
    x: np.ndarray
    y: np.ndarray
    h: float
    direction: Literal["forward", "backward"]
    table: np.ndarray  # table[i, j] = Delta^j y_i for i + j < n
    diff_coeffs: np.ndarray  # [Delta^0 y_0, ...] or [nabla^0 y_n, ...]


def check_equispaced(x: np.ndarray, rtol: float = 1e-6, atol: float = 1e-12) -> float:
    """Verify that nodes x are strictly increasing and equispaced; return step h."""
    x_arr = np.asarray(x, dtype=np.float64)
    if x_arr.ndim != 1 or len(x_arr) < 2:
        raise ValueError("x must be a 1D array with at least 2 points.")
    diffs = np.diff(x_arr)
    h = float(diffs[0])
    if h <= 0:
        raise ValueError("x must be strictly increasing.")
    if not np.allclose(diffs, h, rtol=rtol, atol=atol):
        raise ValueError("Nodes x must be equispaced for finite differences.")
    return h


def finite_differences_table(y: np.ndarray, dtype: type = np.float64) -> np.ndarray:
    """Build the forward finite difference table: table[i, j] = Delta^j y_i."""
    y_arr = np.asarray(y, dtype=dtype)
    n = len(y_arr)
    table = np.zeros((n, n), dtype=dtype)
    table[:, 0] = y_arr
    for j in range(1, n):
        for i in range(n - j):
            table[i, j] = table[i + 1, j - 1] - table[i, j - 1]
    return table


def fit_newton_gregory(
    x: np.ndarray,
    y: np.ndarray,
    direction: Literal["forward", "backward"] = "forward",
    dtype: type = np.float64,
) -> FiniteDifferencesResult:
    """Fit Newton-Gregory forward ('ascendente') or backward ('descendente') polynomial."""
    x_arr = np.asarray(x, dtype=dtype)
    y_arr = np.asarray(y, dtype=dtype)
    if x_arr.shape != y_arr.shape:
        raise ValueError("x and y must have the same shape.")
    h = check_equispaced(x_arr)
    table = finite_differences_table(y_arr, dtype=dtype)
    n = len(x_arr)

    if direction == "forward":
        diff_coeffs = table[0, :].copy()
    elif direction == "backward":
        diff_coeffs = np.array([table[n - 1 - k, k] for k in range(n)], dtype=dtype)
    else:
        raise ValueError(f"direction must be 'forward' or 'backward', got {direction!r}.")

    return FiniteDifferencesResult(
        x=x_arr,
        y=y_arr,
        h=h,
        direction=direction,
        table=table,
        diff_coeffs=diff_coeffs,
    )


def eval_newton_gregory(
    x_nodes: np.ndarray,
    diff_coeffs: np.ndarray,
    x_eval: np.ndarray | float,
    direction: Literal["forward", "backward"] = "forward",
    dtype: type = np.float64,
) -> np.ndarray:
    """Evaluate the Newton-Gregory polynomial at x_eval."""
    xn = np.asarray(x_nodes, dtype=dtype)
    dc = np.asarray(diff_coeffs, dtype=dtype)
    xe = np.asarray(x_eval, dtype=dtype)
    h = dtype(xn[1] - xn[0])
    n = len(dc)

    if direction == "forward":
        s = (xe - xn[0]) / h
        sign = -1.0
    elif direction == "backward":
        s = (xe - xn[-1]) / h
        sign = 1.0
    else:
        raise ValueError(f"direction must be 'forward' or 'backward', got {direction!r}.")

    result = np.full_like(xe, dc[0], dtype=dtype)
    s_prod = np.ones_like(xe, dtype=dtype)
    for k in range(1, n):
        s_prod = s_prod * (s + sign * (k - 1))
        result = result + (dc[k] / math.factorial(k)) * s_prod
    return result


def main() -> None:
    # Dataset from 11_PolinomioDiferencias/main.f90
    x = np.array([0.5, 1.0, 1.5, 2.0, 2.5, 3.0], dtype=np.float64)
    y = np.array([1.143, 1.143, 0.828, 0.667, 0.533, 0.428], dtype=np.float64)

    res_fwd = fit_newton_gregory(x, y, direction="forward")
    res_bwd = fit_newton_gregory(x, y, direction="backward")
    print(f"Paso h = {res_fwd.h}")
    print("Diferencias ascendentes (Delta^k y_0):", res_fwd.diff_coeffs)
    print("Diferencias descendentes (nabla^k y_n):", res_bwd.diff_coeffs)

    x_test = np.linspace(0.5, 3.0, 26)
    y_fwd = eval_newton_gregory(x, res_fwd.diff_coeffs, x_test, direction="forward")
    y_bwd = eval_newton_gregory(x, res_bwd.diff_coeffs, x_test, direction="backward")

    bary = BarycentricInterpolator(x, y)
    assert np.allclose(y_fwd, bary(x_test), rtol=1e-12, atol=1e-12)
    assert np.allclose(y_bwd, bary(x_test), rtol=1e-12, atol=1e-12)
    assert np.allclose(y_fwd, y_bwd, rtol=1e-12, atol=1e-12)
    print("Validacion Newton-Gregory ascendente/descendente vs BarycentricInterpolator: OK")


if __name__ == "__main__":
    main()
