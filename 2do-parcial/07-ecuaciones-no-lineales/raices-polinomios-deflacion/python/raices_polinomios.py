"""Polynomial Roots with Horner Evaluation, Newton-Raphson & Deflation (UNMdP - Analisis Numerico).

Supports:
- Polynomial evaluation P(x) and P'(x) via Horner's method (descending powers [a_n, ..., a_0])
- Synthetic division / polynomial deflation by (x - r)
- Newton-Raphson for real or complex roots (supports float32/float64/complex64/complex128)
- Full root-finding via Newton + deflation + optional root polishing
"""

from __future__ import annotations

from dataclasses import dataclass
from typing import Sequence

import numpy as np


@dataclass
class PolyNewtonResult:
    root: complex | float
    iterations: int
    residual: float
    converged: bool


@dataclass
class PolyRootsResult:
    roots: np.ndarray
    residuals: np.ndarray
    converged: bool


def horner_eval(
    coeffs: Sequence[float | complex] | np.ndarray,
    x: float | complex,
) -> tuple[float | complex, float | complex]:
    """Evaluate P(x) and P'(x) via Horner's method.

    coeffs must be ordered from highest degree to constant term: [a_n, ..., a_0].
    """
    if len(coeffs) == 0:
        raise ValueError("coeffs must not be empty")
    p = coeffs[0]
    dp = 0
    for c in coeffs[1:]:
        dp = dp * x + p
        p = p * x + c
    return p, dp


def deflate(
    coeffs: Sequence[float | complex] | np.ndarray,
    root: float | complex,
) -> tuple[np.ndarray, float | complex]:
    """Deflate polynomial P(x) by (x - root) using synthetic division.

    Returns (quotient_coeffs, remainder).
    """
    if len(coeffs) < 2:
        raise ValueError("Polynomial degree must be >= 1 to deflate")
    dtype = np.result_type(np.asarray(coeffs).dtype, type(root))
    c_arr = np.asarray(coeffs, dtype=dtype)
    q = np.empty(len(c_arr) - 1, dtype=dtype)
    acc = c_arr[0]
    q[0] = acc
    for i in range(1, len(c_arr) - 1):
        acc = acc * root + c_arr[i]
        q[i] = acc
    remainder = acc * root + c_arr[-1]
    return q, remainder


def newton_poly(
    coeffs: Sequence[float | complex] | np.ndarray,
    x0: float | complex,
    tol: float = 1e-10,
    max_iter: int = 100,
    dtype: type | None = None,
) -> PolyNewtonResult:
    """Find a single root of P(x) starting from x0 using Horner + Newton-Raphson."""
    if dtype is None:
        dtype = np.complex128 if isinstance(x0, complex) or np.iscomplexobj(coeffs) else np.float64

    c_arr = np.asarray(coeffs, dtype=dtype)
    x = dtype(x0)
    converged = False
    p_val = dtype(0)

    it = 0
    for it in range(1, max_iter + 1):
        p_val, dp_val = horner_eval(c_arr, x)
        if abs(p_val) < tol:
            converged = True
            break
        if dp_val == 0:
            raise ZeroDivisionError(f"P'(x) = 0 at iteration {it}, x = {x}")
        x_next = dtype(x - p_val / dp_val)
        dx = abs(x_next - x)
        x = x_next
        p_val, _ = horner_eval(c_arr, x)
        if dx < tol or abs(p_val) < tol:
            converged = True
            break

    return PolyNewtonResult(
        root=complex(x) if np.issubdtype(np.dtype(dtype), np.complexfloating) else float(x),
        iterations=it,
        residual=float(abs(p_val)),
        converged=converged,
    )


def find_all_roots(
    coeffs: Sequence[float | complex] | np.ndarray,
    tol: float = 1e-10,
    max_iter: int = 200,
    polish: bool = True,
) -> PolyRootsResult:
    """Find all roots (real and complex) of P(x) using Newton-Raphson + deflation."""
    orig = np.asarray(coeffs, dtype=np.complex128)
    # Strip leading zeros
    nonzero = np.nonzero(orig)[0]
    if len(nonzero) == 0:
        raise ValueError("Zero polynomial has infinitely many roots")
    orig = orig[nonzero[0] :]

    deg = len(orig) - 1
    if deg == 0:
        return PolyRootsResult(roots=np.array([], dtype=np.complex128), residuals=np.array([]), converged=True)

    work = orig.copy()
    roots: list[complex] = []
    all_converged = True

    while len(work) - 1 > 2:
        # Non-real seed breaks symmetry on real-coefficient polynomials with complex roots
        seed = 0.4 + 0.9j
        try:
            res = newton_poly(work, seed, tol=tol, max_iter=max_iter, dtype=np.complex128)
        except ZeroDivisionError:
            res = newton_poly(work, -0.7 + 1.1j, tol=tol, max_iter=max_iter, dtype=np.complex128)
        if not res.converged:
            all_converged = False
        r = complex(res.root)
        if polish:
            polished = newton_poly(orig, r, tol=tol, max_iter=max_iter, dtype=np.complex128)
            if polished.converged:
                r = complex(polished.root)
        roots.append(r)
        work, _ = deflate(work, r)

    # Solve remaining degree 1 or 2 analytically
    if len(work) == 2:
        roots.append(-work[1] / work[0])
    elif len(work) == 3:
        a, b, c = work[0], work[1], work[2]
        disc = np.sqrt(b * b - 4.0 * a * c)
        # Avoid catastrophic cancellation
        sign = 1.0 if (b.real * disc.real + b.imag * disc.imag) >= 0.0 else -1.0
        q = -0.5 * (b + sign * disc)
        r1 = q / a if q != 0 else 0.0j
        r2 = c / q if q != 0 else -b / a
        roots.extend([r1, r2])

    roots_arr = np.array(roots, dtype=np.complex128)
    if polish:
        for idx, r in enumerate(roots_arr):
            p_res = newton_poly(orig, r, tol=tol, max_iter=max_iter, dtype=np.complex128)
            if p_res.converged:
                roots_arr[idx] = p_res.root

    residuals = np.array([abs(horner_eval(orig, r)[0]) for r in roots_arr], dtype=np.float64)
    return PolyRootsResult(roots=roots_arr, residuals=residuals, converged=all_converged)


def main() -> None:
    # 1. Real roots polynomial: (x - 1)(x - 2)(x + 3) = x^3 - 7x + 6
    coeffs_real = [1.0, 0.0, -7.0, 6.0]
    p_at_2, dp_at_2 = horner_eval(coeffs_real, 2.0)
    assert np.isclose(p_at_2, 0.0, atol=1e-12)
    assert np.isclose(dp_at_2, 5.0, atol=1e-12)

    res_newton = newton_poly(coeffs_real, x0=1.8, tol=1e-12)
    assert res_newton.converged and np.isclose(res_newton.root, 2.0, atol=1e-11)

    q, rem = deflate(coeffs_real, 2.0)
    assert np.isclose(rem, 0.0, atol=1e-12)
    assert np.allclose(q, [1.0, 2.0, -3.0], atol=1e-12)

    # 2. Mixed real and complex roots: (x - 2)(x^2 + 1)(x^2 - 2x + 5)
    # = x^5 - 4x^4 + 10x^3 - 14x^2 + 9x - 10
    coeffs_mixed = [1.0, -4.0, 10.0, -14.0, 9.0, -10.0]
    res_all = find_all_roots(coeffs_mixed, tol=1e-12)
    ref_roots = np.roots(coeffs_mixed)

    got_sorted = np.array(sorted(res_all.roots, key=lambda z: (round(z.real, 8), round(z.imag, 8))))
    ref_sorted = np.array(sorted(ref_roots, key=lambda z: (round(z.real, 8), round(z.imag, 8))))
    assert np.allclose(got_sorted, ref_sorted, rtol=1e-9, atol=1e-9)
    assert np.all(res_all.residuals < 1e-10)

    print("Real root via Newton+Horner:", res_newton.root)
    print("All roots (mixed real/complex):", np.round(got_sorted, 6))


if __name__ == "__main__":
    main()
