"""Newton Divided Differences Interpolation (Diferencias Divididas de Newton).

Builds the divided difference table, evaluates the Newton form via nested
multiplication, optionally expands to standard power basis, and computes the
theoretical interpolation error bound.
"""

from __future__ import annotations

import math
from dataclasses import dataclass

import numpy as np
from scipy.interpolate import BarycentricInterpolator


@dataclass
class DividedDifferencesResult:
    x: np.ndarray
    y: np.ndarray
    table: np.ndarray  # table[i, j] = f[x_i, ..., x_{i+j}] for i + j < n
    newton_coeffs: np.ndarray  # [f[x_0], f[x_0,x_1], ..., f[x_0..x_{n-1}]]
    coeffs: np.ndarray  # Expanded standard basis [a_0, ..., a_{n-1}]


def divided_differences_table(
    x: np.ndarray, y: np.ndarray, dtype: type = np.float64
) -> tuple[np.ndarray, np.ndarray]:
    """Compute the Newton divided differences table and top-row coefficients."""
    x_arr = np.asarray(x, dtype=dtype)
    y_arr = np.asarray(y, dtype=dtype)
    if x_arr.shape != y_arr.shape or x_arr.ndim != 1 or len(x_arr) == 0:
        raise ValueError("x and y must be non-empty 1D arrays of the same length.")
    if len(np.unique(x_arr)) != len(x_arr):
        raise ValueError("Interpolation nodes x must be distinct.")

    n = len(x_arr)
    table = np.zeros((n, n), dtype=dtype)
    table[:, 0] = y_arr

    for j in range(1, n):
        for i in range(n - j):
            table[i, j] = (table[i + 1, j - 1] - table[i, j - 1]) / (x_arr[i + j] - x_arr[i])

    return table, table[0, :].copy()


def expand_newton_to_power_basis(
    x_nodes: np.ndarray, newton_coeffs: np.ndarray, dtype: type = np.float64
) -> np.ndarray:
    """Convert Newton form coefficients into ascending power-basis [a_0, ..., a_{n-1}]."""
    xn = np.asarray(x_nodes, dtype=dtype)
    nc = np.asarray(newton_coeffs, dtype=dtype)
    n = len(xn)
    coeffs = np.zeros(n, dtype=dtype)
    basis = np.zeros(n, dtype=dtype)
    basis[0] = 1.0
    coeffs[0] = nc[0]

    for k in range(1, n):
        # Multiply current Newton basis prod_{j=0}^{k-1} (x - x_j) by (x - x_{k-1})
        new_basis = np.zeros(n, dtype=dtype)
        new_basis[1 : k + 1] += basis[:k]
        new_basis[:k] += -xn[k - 1] * basis[:k]
        basis = new_basis
        coeffs += nc[k] * basis

    return coeffs


def fit_divided_differences(
    x: np.ndarray, y: np.ndarray, dtype: type = np.float64
) -> DividedDifferencesResult:
    """Fit Newton's divided-difference interpolating polynomial."""
    x_arr = np.asarray(x, dtype=dtype)
    y_arr = np.asarray(y, dtype=dtype)
    table, newton_coeffs = divided_differences_table(x_arr, y_arr, dtype=dtype)
    coeffs = expand_newton_to_power_basis(x_arr, newton_coeffs, dtype=dtype)
    return DividedDifferencesResult(
        x=x_arr,
        y=y_arr,
        table=table,
        newton_coeffs=newton_coeffs,
        coeffs=coeffs,
    )


def eval_newton(
    x_nodes: np.ndarray,
    newton_coeffs: np.ndarray,
    x_eval: np.ndarray | float,
    dtype: type = np.float64,
) -> np.ndarray:
    """Evaluate Newton's interpolating polynomial using nested Horner multiplication."""
    xn = np.asarray(x_nodes, dtype=dtype)
    nc = np.asarray(newton_coeffs, dtype=dtype)
    xe = np.asarray(x_eval, dtype=dtype)
    n = len(nc)
    val = np.full_like(xe, nc[n - 1], dtype=dtype)
    for k in range(n - 2, -1, -1):
        val = val * (xe - xn[k]) + nc[k]
    return val


def interpolation_error_bound(
    x_nodes: np.ndarray, x_eval: np.ndarray | float, max_deriv_bound: float
) -> np.ndarray:
    """Compute |R_n(x)| <= M_{n+1} / (n+1)! * prod_{i=0}^{n} |x - x_i|."""
    xn = np.asarray(x_nodes, dtype=np.float64)
    xe = np.asarray(x_eval, dtype=np.float64)
    n_points = len(xn)  # n_points = n + 1 where n is polynomial degree
    prod_term = np.ones_like(xe, dtype=np.float64)
    for xi in xn:
        prod_term = prod_term * np.abs(xe - xi)
    return (max_deriv_bound / math.factorial(n_points)) * prod_term


def main() -> None:
    # Non-equispaced nodes sampling f(x) = sin(x)
    x = np.array([0.0, 0.3, 0.7, 1.2, 1.8], dtype=np.float64)
    y = np.sin(x)

    res = fit_divided_differences(x, y)
    print("Coeficientes de Newton f[x_0..x_k]:", res.newton_coeffs)
    print("Coeficientes base canonica [a_0..a_n]:", res.coeffs)

    x_test = np.linspace(0.0, 1.8, 19)
    y_newton = eval_newton(x, res.newton_coeffs, x_test)
    bary = BarycentricInterpolator(x, y)
    assert np.allclose(y_newton, bary(x_test), rtol=1e-12, atol=1e-12)

    coeffs_ref = np.polyfit(x, y, len(x) - 1)[::-1]
    assert np.allclose(res.coeffs, coeffs_ref, rtol=1e-10, atol=1e-12)

    # Error bound check: |d^5/dx^5 sin(x)| <= 1
    actual_err = np.abs(np.sin(x_test) - y_newton)
    err_bound = interpolation_error_bound(x, x_test, max_deriv_bound=1.0)
    assert np.all(actual_err <= err_bound + 1e-15)
    print("Validacion Diferencias Divididas vs BarycentricInterpolator y cota de error: OK")


if __name__ == "__main__":
    main()
