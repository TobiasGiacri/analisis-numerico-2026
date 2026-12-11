"""Laboratorio del Método Iterativo de Jacobi.

Expone los parámetros equivalentes a los programas Fortran de la cátedra
(tol, max_iter, x0, dtype float32/float64, criterio de parada y norma) junto
con diagnósticos de convergencia (dominancia diagonal, radio espectral, cond).
"""

from __future__ import annotations

import argparse
from dataclasses import dataclass
from pathlib import Path
from typing import Literal

import matplotlib.pyplot as plt
import numpy as np


StopCriterion = Literal["diff", "rel_diff", "residuo"]


@dataclass
class JacobiResult:
    x: np.ndarray
    iters: int
    converged: bool
    errors: list[float]
    residuals: list[float]
    diag_dominant: bool
    spectral_radius: float
    cond_number: float
    x_exact: np.ndarray


def is_strictly_diagonally_dominant(A: np.ndarray) -> bool:
    """Verifica si A es estrictamente diagonalmente dominante por filas."""
    diag = np.abs(np.diag(A))
    off_diag = np.sum(np.abs(A), axis=1) - diag
    return bool(np.all(diag > off_diag))


def jacobi_spectral_radius(A: np.ndarray) -> float:
    """Calcula el radio espectral de la matriz de iteración T_J = -D^{-1}(L + U)."""
    D = np.diag(np.diag(A))
    R = A - D
    T_j = -np.linalg.inv(D) @ R
    eigvals = np.linalg.eigvals(T_j)
    return float(np.max(np.abs(eigvals)))


def solve_jacobi(
    A: np.ndarray,
    b: np.ndarray,
    x0: np.ndarray | None = None,
    tol: float = 5e-6,
    max_iter: int = 200,
    dtype: type[np.floating] = np.float64,
    stop_criterion: StopCriterion = "diff",
    norm_ord: float | int = np.inf,
) -> JacobiResult:
    """Resuelve Ax = b mediante el método iterativo de Jacobi."""
    A_t = np.array(A, dtype=dtype)
    b_t = np.array(b, dtype=dtype)
    n = len(b_t)
    x = np.zeros(n, dtype=dtype) if x0 is None else np.array(x0, dtype=dtype)

    diag = np.diag(A_t)
    if np.any(diag == 0):
        raise ValueError("Hay ceros en la diagonal; reordenar filas antes de aplicar Jacobi.")

    R = A_t - np.diag(diag)
    errors: list[float] = []
    residuals: list[float] = []
    converged = False

    for k in range(1, max_iter + 1):
        x_new = ((b_t - R @ x) / diag).astype(dtype)
        diff = float(np.linalg.norm(x_new - x, ord=norm_ord))
        res = float(np.linalg.norm(b_t - A_t @ x_new, ord=norm_ord))

        if stop_criterion == "diff":
            err = diff
        elif stop_criterion == "rel_diff":
            norm_x = float(np.linalg.norm(x_new, ord=norm_ord))
            err = diff / norm_x if norm_x > 0 else diff
        elif stop_criterion == "residuo":
            err = res
        else:
            raise ValueError(f"Criterio desconocido: {stop_criterion}")

        errors.append(err)
        residuals.append(res)
        x = x_new

        if err < tol:
            converged = True
            break

    A_64 = np.array(A, dtype=np.float64)
    b_64 = np.array(b, dtype=np.float64)
    return JacobiResult(
        x=x,
        iters=len(errors),
        converged=converged,
        errors=errors,
        residuals=residuals,
        diag_dominant=is_strictly_diagonally_dominant(A_64),
        spectral_radius=jacobi_spectral_radius(A_64),
        cond_number=float(np.linalg.cond(A_64, p=norm_ord)),
        x_exact=np.linalg.solve(A_64, b_64),
    )


def plot_convergence(res: JacobiResult, out_path: Path, title: str) -> None:
    fig, ax = plt.subplots(figsize=(8, 4.5))
    iters = np.arange(1, res.iters + 1)
    ax.semilogy(iters, res.errors, marker="o", markersize=3, label="Error de parada")
    ax.semilogy(iters, res.residuals, linestyle="--", label="Norma del residuo ||b - Ax||")
    ax.set_xlabel("Iteración k")
    ax.set_ylabel("Error (escala log)")
    ax.set_title(title)
    ax.grid(True, which="both", alpha=0.3)
    ax.legend()
    fig.tight_layout()
    fig.savefig(out_path, dpi=150)
    plt.close(fig)


def guia3_ej9() -> tuple[np.ndarray, np.ndarray]:
    """Sistema 6x6 del Ejercicio 9 de la Guía 3 (no diagonalmente dominante en fila 5)."""
    A = np.array(
        [
            [4, -2, 0, -1, 0, 0],
            [1, 4, -1, 0, -1, 0],
            [0, 1, 4, 0, 0, -1],
            [-1, 0, 0, 4, -1, 0],
            [0, -1, 0, -1, 1, -1],
            [0, 0, -1, 0, -1, 4],
        ],
        dtype=np.float64,
    )
    b = np.array([0, 5, 0, 6, -2, 6], dtype=np.float64)
    return A, b


def main() -> None:
    parser = argparse.ArgumentParser(description="Laboratorio Jacobi")
    parser.add_argument("--tol", type=float, default=5e-6)
    parser.add_argument("--max-iter", type=int, default=200)
    parser.add_argument("--dtype", choices=["float32", "float64"], default="float64")
    parser.add_argument("--stop", choices=["diff", "rel_diff", "residuo"], default="diff")
    parser.add_argument("--no-plot", action="store_true")
    args = parser.parse_args()

    dtype = np.float32 if args.dtype == "float32" else np.float64
    A, b = guia3_ej9()
    res = solve_jacobi(
        A,
        b,
        x0=np.zeros(len(b)),
        tol=args.tol,
        max_iter=args.max_iter,
        dtype=dtype,
        stop_criterion=args.stop,
    )

    print(f"=== Jacobi (Guía 3 Ej 9) | dtype={args.dtype} | stop={args.stop} | tol={args.tol} ===")
    print(f"Estrictamente diagonal dominante: {res.diag_dominant}")
    print(f"Radio espectral rho(T_J):         {res.spectral_radius:.6f} (< 1 => converge)")
    print(f"Cond(A) (Norma inf):              {res.cond_number:.4f}")
    print(f"Convergió: {res.converged} en {res.iters} iteraciones")
    print(f"x (Jacobi): {np.round(res.x, 7)}")
    print(f"x (Exacto): {np.round(res.x_exact, 7)}")
    print(f"Error real ||x - x_exact||_inf:   {np.linalg.norm(res.x - res.x_exact, np.inf):.3e}")
    print(f"Residuo final ||b - Ax||_inf:     {res.residuals[-1]:.3e}")

    if not args.no_plot:
        out = Path(__file__).parent / "convergencia_jacobi.png"
        plot_convergence(res, out, f"Jacobi Guía 3 Ej 9 (rho={res.spectral_radius:.3f}, {args.dtype})")
        print(f"Gráfico guardado en: {out}")


if __name__ == "__main__":
    main()
