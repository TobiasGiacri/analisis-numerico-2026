"""Interpolating Polynomial via Vandermonde Matrix (Polinomio Interpolante).

Implements the direct Vandermonde linear system method (matching the catedra's
Fortran DGESV approach) and validates against NumPy's polyfit and SciPy's
BarycentricInterpolator.
"""

from __future__ import annotations

from dataclasses import dataclass

import numpy as np
from scipy.interpolate import BarycentricInterpolator


@dataclass
class InterpolatingPolyResult:
    degree: int
    coeffs: np.ndarray  # [a_0, a_1, ..., a_n] (ascending powers)
    coeffs_ref: np.ndarray  # NumPy polyfit reference [a_0, ..., a_n]
    cond_vandermonde: float


def build_vandermonde(x: np.ndarray, dtype: type = np.float64) -> np.ndarray:
    """Build the n x n Vandermonde matrix V[i, j] = x[i]**j."""
    x_arr = np.asarray(x, dtype=dtype)
    if x_arr.ndim != 1 or len(x_arr) == 0:
        raise ValueError("x must be a non-empty 1D array.")
    n = len(x_arr)
    V = np.empty((n, n), dtype=dtype)
    V[:, 0] = 1.0
    for j in range(1, n):
        V[:, j] = V[:, j - 1] * x_arr
    return V


def eval_poly(coeffs: np.ndarray, x: np.ndarray | float, dtype: type = np.float64) -> np.ndarray:
    """Evaluate p(x) = a_0 + a_1*x + ... + a_n*x^n using Horner's scheme."""
    c_arr = np.asarray(coeffs, dtype=dtype)
    x_arr = np.asarray(x, dtype=dtype)
    res = np.zeros_like(x_arr, dtype=dtype)
    for c in c_arr[::-1]:
        res = res * x_arr + c
    return res


def fit_interpolating_polynomial(
    x: np.ndarray, y: np.ndarray, dtype: type = np.float64
) -> InterpolatingPolyResult:
    """Fit the unique degree-(n-1) interpolating polynomial via Vandermonde system."""
    x_arr = np.asarray(x, dtype=dtype)
    y_arr = np.asarray(y, dtype=dtype)
    if x_arr.shape != y_arr.shape or x_arr.ndim != 1:
        raise ValueError("x and y must be 1D arrays of the same length.")
    if len(np.unique(x_arr)) != len(x_arr):
        raise ValueError("Interpolation nodes x must be distinct.")

    V = build_vandermonde(x_arr, dtype=dtype)
    cond_v = float(np.linalg.cond(V.astype(np.float64)))
    coeffs = np.linalg.solve(V, y_arr)

    degree = len(x_arr) - 1
    coeffs_ref = np.polyfit(x_arr.astype(np.float64), y_arr.astype(np.float64), degree)[::-1]

    return InterpolatingPolyResult(
        degree=degree,
        coeffs=coeffs,
        coeffs_ref=coeffs_ref,
        cond_vandermonde=cond_v,
    )


def main() -> None:
    # Dataset from 11_PolinomioInterpolante/main.f90
    x = np.array([-4.0, -2.0, 0.0, 2.0], dtype=np.float64)
    y = np.array([-7.38, 0.52, 2.0, 14.52], dtype=np.float64)

    res = fit_interpolating_polynomial(x, y)
    print(f"Grado: {res.degree}, cond(V): {res.cond_vandermonde:.3e}")
    print("Coeficientes [a_0 .. a_n]:", res.coeffs)

    assert np.allclose(res.coeffs, res.coeffs_ref, rtol=1e-10, atol=1e-12)
    assert np.allclose(eval_poly(res.coeffs, x), y, rtol=1e-12, atol=1e-12)

    x_test = np.linspace(-3.5, 1.5, 11)
    ref_interp = BarycentricInterpolator(x, y)
    assert np.allclose(eval_poly(res.coeffs, x_test), ref_interp(x_test), rtol=1e-10, atol=1e-12)
    print("Validacion Vandermonde vs np.polyfit y BarycentricInterpolator: OK")


if __name__ == "__main__":
    main()
