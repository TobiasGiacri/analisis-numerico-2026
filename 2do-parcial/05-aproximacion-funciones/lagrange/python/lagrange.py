"""Lagrange Polynomial Interpolation (Polinomio de Lagrange).

Computes Lagrange polynomial coefficients (matching catedra's Poli_Lagrange),
evaluates at target points, estimates interpolation error, and validates against
scipy.interpolate.lagrange.
"""

from __future__ import annotations

import math
from dataclasses import dataclass
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np
from scipy.interpolate import lagrange as scipy_lagrange


@dataclass
class LagrangeResult:
    degree: int
    coeffs: np.ndarray  # [a_0, a_1, ..., a_n] ascending powers
    coeffs_scipy: np.ndarray  # [a_0, a_1, ..., a_n] from scipy.interpolate.lagrange
    basis_polys: list[np.ndarray]  # L_k(x) in ascending powers


def lagrange_coefficients(
    x_nodes: np.ndarray, y_nodes: np.ndarray, dtype: type = np.float64
) -> LagrangeResult:
    """Build the Lagrange interpolating polynomial p_n(x) = sum L_k(x)*y_k."""
    x = np.asarray(x_nodes, dtype=dtype)
    y = np.asarray(y_nodes, dtype=dtype)
    n_pts = len(x)
    if n_pts != len(y) or n_pts < 1:
        raise ValueError("x_nodes and y_nodes must have the same non-zero length.")

    degree = n_pts - 1
    p_coeffs = np.zeros(n_pts, dtype=dtype)
    basis_polys: list[np.ndarray] = []

    for k in range(n_pts):
        # Build numerator polynomial prod_{i != k} (x - x_i) in ascending powers
        lk = np.array([1.0], dtype=dtype)
        denom = dtype(1.0)
        for i in range(n_pts):
            if i != k:
                # Multiply lk(x) by (x - x_i) = [-x_i, 1]
                lk = np.convolve(lk, np.array([-x[i], dtype(1.0)], dtype=dtype))
                denom *= x[k] - x[i]
        lk = lk / denom
        basis_polys.append(lk)
        p_coeffs += y[k] * lk

    # SciPy returns highest power first -> reverse to ascending
    scipy_poly = scipy_lagrange(x.astype(np.float64), y.astype(np.float64))
    coeffs_scipy = np.asarray(scipy_poly.coef[::-1], dtype=np.float64)

    return LagrangeResult(
        degree=degree,
        coeffs=p_coeffs,
        coeffs_scipy=coeffs_scipy,
        basis_polys=basis_polys,
    )


def eval_poly(coeffs: np.ndarray, x: np.ndarray | float) -> np.ndarray | float:
    """Evaluate p(x) = a_0 + a_1*x + ... + a_n*x^n using Horner's scheme."""
    res = np.zeros_like(x, dtype=np.float64)
    for c in coeffs[::-1]:
        res = res * x + float(c)
    return float(res) if np.ndim(x) == 0 else res


def estimate_lagrange_error(
    x_nodes: np.ndarray, x_eval: float, deriv_n_plus_1: float
) -> float:
    """Estimate E_n(x) = f^(n+1)(xi) / (n+1)! * prod_{i=0}^n (x - x_i)."""
    n_pts = len(x_nodes)
    prod = float(np.prod(x_eval - np.asarray(x_nodes, dtype=np.float64)))
    return prod * deriv_n_plus_1 / math.factorial(n_pts)


def run_guia6_ej3() -> None:
    """Run Ejercicio 3 - Guia 6 (with multi-source validation vs TA solution)."""
    x_all = np.array([0.0, 0.25, 0.50, 0.75, 1.00], dtype=np.float64)
    y_all = np.array([0.9162, 0.8109, 0.6931, 0.5596, 0.4055], dtype=np.float64)

    # a) & b) Using i = 1, 2, 3 (degree 2)
    x_sub = x_all[1:4]
    y_sub = y_all[1:4]
    res2 = lagrange_coefficients(x_sub, y_sub)
    p2_06 = eval_poly(res2.coeffs, 0.6)
    err2_06 = estimate_lagrange_error(x_sub, 0.6, deriv_n_plus_1=-0.26)

    print("=== Inciso a) y b): Nodos i = 1, 2, 3 (Grado 2) ===")
    print("Coeficientes [a_0, a_1, a_2]:", np.round(res2.coeffs, 8))
    print("Max |a - a_scipy|:", f"{np.max(np.abs(res2.coeffs - res2.coeffs_scipy)):.2e}")
    print(f"p_2(0.6) = {p2_06:.10f}  (TA: 0.6415833399)")
    print(f"E_2(0.6) = {err2_06:.10f}  (TA: 0.0002275555)")

    # c) & d) Using all 5 points i = 0..4 (degree 4)
    res4 = lagrange_coefficients(x_all, y_all)
    p4_06 = eval_poly(res4.coeffs, 0.6)

    print("\n=== Inciso c) y d): Todos los nodos i = 0..4 (Grado 4) ===")
    print("Coeficientes [a_0 .. a_4]:", np.round(res4.coeffs, 8))
    print("Max |a - a_scipy|:", f"{np.max(np.abs(res4.coeffs - res4.coeffs_scipy)):.2e}")
    print(f"p_4(0.6) = {p4_06:.10f}  (TA: 0.64182031)")
    print(f"|p_4(0.6) - p_2(0.6)| = {abs(p4_06 - p2_06):.10f}")

    # Plot
    out_dir = Path(__file__).resolve().parent / "guia6-ej3"
    out_dir.mkdir(parents=True, exist_ok=True)
    x_grid = np.linspace(0.0, 1.0, 200)

    fig, ax = plt.subplots(figsize=(7.5, 4.5))
    ax.scatter(x_all, y_all, color="black", zorder=5, label="Datos (i=0..4)")
    ax.plot(x_grid, eval_poly(res2.coeffs, x_grid), "--", label="Lagrange grado 2 (i=1..3)")
    ax.plot(x_grid, eval_poly(res4.coeffs, x_grid), "-", label="Lagrange grado 4 (i=0..4)")
    ax.scatter([0.6], [p4_06], color="red", zorder=6, label=f"x=0.6 (p4={p4_06:.5f})")
    ax.set_title("Interpolación de Lagrange — Guía 6 Ej. 3")
    ax.set_xlabel("x")
    ax.set_ylabel("f(x)")
    ax.grid(True, alpha=0.3)
    ax.legend()
    plt.tight_layout()
    plt.savefig(out_dir / "lagrange_guia6_ej3.png", dpi=150)
    plt.close(fig)


if __name__ == "__main__":
    run_guia6_ej3()
