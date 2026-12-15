"""Least Squares Polynomial Approximation (Minimos Cuadrados).

Implements the normal equations method with Cholesky factorization (matching the
catedra's Fortran DPPSV approach) and validates against NumPy's polyfit/lstsq.
"""

from __future__ import annotations

import argparse
from dataclasses import dataclass
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np
from scipy.linalg import cho_factor, cho_solve


@dataclass
class LeastSquaresResult:
    degree: int
    coeffs: np.ndarray  # [a_0, a_1, ..., a_n]
    coeffs_ref: np.ndarray  # NumPy polyfit reference [a_0, ..., a_n]
    residuals: np.ndarray
    sse: float
    rms: float
    variance: float | None  # sigma^2(n) = SSE / (M - n - 1)
    cond_normal: float


def build_normal_equations(
    x: np.ndarray, y: np.ndarray, degree: int, dtype: type = np.float64
) -> tuple[np.ndarray, np.ndarray]:
    """Build the symmetric positive-definite normal equations matrix A and RHS b."""
    x = np.asarray(x, dtype=dtype)
    y = np.asarray(y, dtype=dtype)
    n = degree + 1
    A = np.zeros((n, n), dtype=dtype)
    b = np.zeros(n, dtype=dtype)

    for i in range(n):
        b[i] = np.sum(y * (x**i))
        for j in range(i, n):
            val = np.sum(x ** (i + j))
            A[i, j] = val
            A[j, i] = val

    return A, b


def fit_least_squares(
    x: np.ndarray,
    y: np.ndarray,
    degree: int,
    dtype: type = np.float64,
) -> LeastSquaresResult:
    """Fit a polynomial p(x) = a_0 + a_1*x + ... + a_n*x^n by least squares."""
    x_arr = np.asarray(x, dtype=dtype)
    y_arr = np.asarray(y, dtype=dtype)
    m = len(x_arr)
    if degree < 0 or degree >= m:
        raise ValueError(f"Degree must satisfy 0 <= degree < M ({m}), got {degree}.")

    A, b = build_normal_equations(x_arr, y_arr, degree, dtype=dtype)
    cond_normal = float(np.linalg.cond(A))

    try:
        c, low = cho_factor(A)
        coeffs = cho_solve((c, low), b)
    except np.linalg.LinAlgError:
        coeffs = np.linalg.solve(A, b)

    # Reference via QR/SVD (np.polyfit returns highest power first)
    coeffs_ref = np.polyfit(x_arr.astype(np.float64), y_arr.astype(np.float64), degree)[::-1]

    y_pred = eval_poly(coeffs, x_arr)
    residuals = y_arr - y_pred
    sse = float(np.sum(residuals**2))
    rms = float(np.sqrt(sse / m))
    dof = m - degree - 1
    variance = float(sse / dof) if dof > 0 else None

    return LeastSquaresResult(
        degree=degree,
        coeffs=coeffs,
        coeffs_ref=coeffs_ref,
        residuals=residuals,
        sse=sse,
        rms=rms,
        variance=variance,
        cond_normal=cond_normal,
    )


def eval_poly(coeffs: np.ndarray, x: np.ndarray) -> np.ndarray:
    """Evaluate p(x) = a_0 + a_1*x + ... + a_n*x^n using Horner's scheme."""
    res = np.zeros_like(x, dtype=np.float64)
    for c in coeffs[::-1]:
        res = res * x + float(c)
    return res


def analyze_degrees(
    x: np.ndarray, y: np.ndarray, max_degree: int | None = None, dtype: type = np.float64
) -> list[LeastSquaresResult]:
    """Fit polynomials from degree 1 up to max_degree (default M - 1)."""
    m = len(x)
    if max_degree is None:
        max_degree = m - 1
    return [fit_least_squares(x, y, d, dtype=dtype) for d in range(1, max_degree + 1)]


def plot_comparison(
    x: np.ndarray,
    y: np.ndarray,
    results: list[LeastSquaresResult],
    selected_degree: int,
    out_path: Path,
) -> None:
    """Plot data points and candidate least-squares polynomials."""
    x_grid = np.linspace(float(np.min(x)), float(np.max(x)), 300)

    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(12, 4.5))

    ax1.scatter(x, y, color="black", zorder=5, label="Datos")
    for res in results:
        lw = 2.5 if res.degree == selected_degree else 1.2
        ls = "-" if res.degree == selected_degree else "--"
        alpha = 1.0 if res.degree == selected_degree else 0.7
        ax1.plot(
            x_grid,
            eval_poly(res.coeffs, x_grid),
            linestyle=ls,
            linewidth=lw,
            alpha=alpha,
            label=f"Grado {res.degree} (RMS={res.rms:.2f})",
        )
    ax1.set_title("Aproximación por Mínimos Cuadrados")
    ax1.set_xlabel("x")
    ax1.set_ylabel("y")
    ax1.grid(True, alpha=0.3)
    ax1.legend(fontsize=8)

    degrees = [r.degree for r in results if r.variance is not None]
    variances = [r.variance for r in results if r.variance is not None]
    rms_vals = [r.rms for r in results]
    all_degrees = [r.degree for r in results]

    ax2.plot(all_degrees, rms_vals, "o-", label="RMS")
    if variances:
        ax2.plot(degrees, np.sqrt(variances), "s--", label=r"$\sigma(n) = \sqrt{\sigma^2(n)}$")
    ax2.set_title("Error vs Grado del Polinomio")
    ax2.set_xlabel("Grado n")
    ax2.set_ylabel("Error")
    ax2.set_xticks(all_degrees)
    ax2.grid(True, alpha=0.3)
    ax2.legend()

    plt.tight_layout()
    plt.savefig(out_path, dpi=150)
    plt.close(fig)


def run_parcial_2021_c5() -> None:
    """Run Parcial 2021 GRUPO 2 (C5) Pregunta 4 (b y c)."""
    x = np.array([0.10, 0.40, 1.00, 1.50, 2.00, 2.30, 3.10], dtype=np.float64)
    y = np.array([224.3280, 277.1652, 201.1680, 33.3705, 138.0870, 266.7660, 198.6675], dtype=np.float64)

    results = analyze_degrees(x, y)
    print("Grado |       RMS       |   sigma^2(n)    |   cond(A)   | Max |a - a_ref|")
    print("-" * 78)
    for r in results:
        var_str = f"{r.variance:15.4f}" if r.variance is not None else "       N/A (M-n-1=0)"
        diff_ref = float(np.max(np.abs(r.coeffs - r.coeffs_ref)))
        print(f"{r.degree:5d} | {r.rms:15.4f} | {var_str} | {r.cond_normal:11.2e} | {diff_ref:.2e}")

    for deg in (4, 5):
        r = results[deg - 1]
        print(f"\nCoeficientes grado {deg} (a_0 .. a_{deg}):")
        for idx, c in enumerate(r.coeffs):
            print(f"  a_{idx} = {c:.8f}")

    out_dir = Path(__file__).resolve().parent / "parcial2021-c5-ej4"
    out_dir.mkdir(parents=True, exist_ok=True)
    plot_comparison(x, y, results, selected_degree=4, out_path=out_dir / "minimos_cuadrados_parcial2021.png")


def main() -> None:
    parser = argparse.ArgumentParser(description="Least Squares Polynomial Approximation")
    parser.add_argument("--parcial", action="store_true", help="Run Parcial 2021 C5 Ej 4")
    args = parser.parse_args()
    run_parcial_2021_c5()


if __name__ == "__main__":
    main()
