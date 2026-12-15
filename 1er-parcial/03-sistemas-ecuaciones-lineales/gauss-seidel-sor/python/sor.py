"""Laboratorio del Método de Gauss-Seidel y Relajación (SOR).

Implementación alineada con CLASE6_25.md (págs. 37-56) y Resumen Final.md (pág. 14):
    x_i^(k+1) = x_i^(k) + (omega * r_i^(k)) / a_ii
donde omega = 1 corresponde a Gauss-Seidel, 1 < omega < 2 a sobre-relajación,
0 < omega < 1 a sub-relajación, y omega > 2 diverge.
"""

from __future__ import annotations

import argparse
from dataclasses import dataclass
from pathlib import Path
from typing import Literal

import matplotlib.pyplot as plt
import numpy as np


StopCriterion = Literal["diff", "rel_diff", "rel_comp", "residuo", "dual"]


@dataclass
class SORResult:
    x: np.ndarray
    iters: int
    converged: bool
    diverged: bool
    errors: list[float]
    residuals: list[float]
    x_exact: np.ndarray


def pivot_for_edd(A: np.ndarray, b: np.ndarray) -> tuple[np.ndarray, np.ndarray]:
    """Reordena filas buscando el mayor elemento por columna para favorecer dominancia diagonal."""
    A_p = A.copy()
    b_p = b.copy()
    n = A_p.shape[0]
    for i in range(n):
        best = i + int(np.argmax(np.abs(A_p[i:, i])))
        if A_p[best, i] == 0:
            raise ValueError(f"Columna {i} sin pivote no nulo.")
        if best != i:
            A_p[[i, best]] = A_p[[best, i]]
            b_p[[i, best]] = b_p[[best, i]]
    return A_p, b_p


def optimal_omega_grid(nx: int, ny: int) -> float:
    """Factor omega óptimo para el Laplaciano 2D en grilla rectangular nx x ny (SELs.f90)."""
    rho = 0.5 * (np.cos(np.pi / (nx - 1)) + np.cos(np.pi / (ny - 1)))
    return float(2.0 / (1.0 + np.sqrt(1.0 - rho**2)))


def solve_sor(
    A: np.ndarray,
    b: np.ndarray,
    omega: float = 1.0,
    x0: np.ndarray | None = None,
    tol: float = 5e-6,
    max_iter: int = 300,
    dtype: type[np.floating] = np.float64,
    stop_criterion: StopCriterion = "diff",
    norm_ord: float | int = np.inf,
    auto_pivot: bool = False,
) -> SORResult:
    """Resuelve Ax = b mediante Gauss-Seidel (omega=1) / SOR con norma y criterio configurables."""
    A_t = np.array(A, dtype=dtype)
    b_t = np.array(b, dtype=dtype)
    if auto_pivot:
        A_t, b_t = pivot_for_edd(A_t, b_t)
    n = len(b_t)
    x = np.zeros(n, dtype=dtype) if x0 is None else np.array(x0, dtype=dtype)
    w = dtype(omega)

    if np.any(np.diag(A_t) == 0):
        raise ValueError("Hay ceros en la diagonal; activar auto_pivot=True o reordenar filas.")

    errors: list[float] = []
    residuals: list[float] = []
    converged = False
    diverged = False

    for _ in range(1, max_iter + 1):
        x_ant = x.copy()
        for i in range(n):
            # r_i^(k) = b_i - sum_{j<i} a_ij x_j^(k+1) - sum_{j>=i} a_ij x_j^(k)
            r_i = b_t[i] - np.dot(A_t[i, :], x)
            x[i] = x[i] + (w * r_i) / A_t[i, i]

        diff = float(np.linalg.norm(x - x_ant, ord=norm_ord))
        res = float(np.linalg.norm(b_t - A_t @ x, ord=norm_ord))
        if stop_criterion == "diff":
            err = diff
        elif stop_criterion == "rel_diff":
            norm_x = float(np.linalg.norm(x, ord=norm_ord))
            err = diff / norm_x if norm_x > 0 else diff
        elif stop_criterion == "rel_comp":
            denom = np.where(np.abs(x) > 0, np.abs(x), 1.0)
            err = float(np.linalg.norm(np.abs(x - x_ant) / denom, ord=norm_ord))
        elif stop_criterion == "residuo":
            err = res
        elif stop_criterion == "dual":
            err = max(diff, res)
        else:
            raise ValueError(f"Criterio desconocido: {stop_criterion}")

        errors.append(err)
        residuals.append(res)

        if not np.isfinite(err) or err > 1e12:
            diverged = True
            break
        if err < tol:
            converged = True
            break

    A_64 = np.array(A, dtype=np.float64)
    b_64 = np.array(b, dtype=np.float64)
    return SORResult(
        x=x,
        iters=len(errors),
        converged=converged,
        diverged=diverged,
        errors=errors,
        residuals=residuals,
        x_exact=np.linalg.solve(A_64, b_64),
    )


def guia3_ej9() -> tuple[np.ndarray, np.ndarray]:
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


def plot_omega_sweep(
    A: np.ndarray,
    b: np.ndarray,
    omegas: list[float],
    tol: float,
    max_iter: int,
    out_path: Path,
) -> list[tuple[float, int, bool, bool]]:
    summary: list[tuple[float, int, bool, bool]] = []
    fig, ax = plt.subplots(figsize=(8.5, 4.8))
    for w in omegas:
        res = solve_sor(A, b, omega=w, tol=tol, max_iter=max_iter)
        summary.append((w, res.iters, res.converged, res.diverged))
        if not res.diverged:
            ax.semilogy(
                np.arange(1, res.iters + 1),
                res.errors,
                label=f"ω={w:.2f} ({res.iters} iter)" if res.converged else f"ω={w:.2f} (no conv)",
            )
    ax.axhline(tol, color="black", linestyle=":", linewidth=1, label=f"tol={tol}")
    ax.set_xlabel("Iteración k")
    ax.set_ylabel("||x^(k) - x^(k-1)||_M (escala log)")
    ax.set_title("Gauss-Seidel / SOR — Guía 3 Ej 9 según factor ω")
    ax.grid(True, which="both", alpha=0.3)
    ax.legend(fontsize=8)
    fig.tight_layout()
    fig.savefig(out_path, dpi=150)
    plt.close(fig)
    return summary


def main() -> None:
    parser = argparse.ArgumentParser(description="Laboratorio Gauss-Seidel / SOR")
    parser.add_argument("--omega", type=float, default=1.0, help="Factor de relajación (1.0 = Gauss-Seidel)")
    parser.add_argument("--tol", type=float, default=5e-6)
    parser.add_argument("--max-iter", type=int, default=300)
    parser.add_argument("--dtype", choices=["float32", "float64"], default="float64")
    parser.add_argument("--stop", choices=["diff", "rel_diff", "rel_comp", "residuo", "dual"], default="diff")
    parser.add_argument("--norm-ord", choices=["inf", "1", "2"], default="inf")
    parser.add_argument("--auto-pivot", action="store_true")
    parser.add_argument("--sweep", action="store_true", help="Barrer distintos valores de omega y graficar")
    args = parser.parse_args()

    A, b = guia3_ej9()
    if args.sweep:
        omegas = [0.7, 1.0, 1.15, 1.3, 1.45, 1.6, 1.85, 2.05]
        out = Path(__file__).parent / "guia3-ej9" / "comparacion_sor_omega.png"
        out.parent.mkdir(parents=True, exist_ok=True)
        summary = plot_omega_sweep(A, b, omegas, args.tol, args.max_iter, out)
        print("=== Barrido de omega (Guía 3 Ej 9) ===")
        for w, it, conv, div in summary:
            estado = "CONVERGE" if conv else ("DIVERGE" if div else "NO CONVERGE en max_iter")
            print(f"  omega={w:4.2f} -> {it:3d} iteraciones ({estado})")
        print(f"Gráfico guardado en: {out}")
        return

    dtype = np.float32 if args.dtype == "float32" else np.float64
    norm_ord: float | int = np.inf if args.norm_ord == "inf" else int(args.norm_ord)
    res = solve_sor(
        A,
        b,
        omega=args.omega,
        tol=args.tol,
        max_iter=args.max_iter,
        dtype=dtype,
        stop_criterion=args.stop,
        norm_ord=norm_ord,
        auto_pivot=args.auto_pivot,
    )
    print(f"=== SOR (Guía 3 Ej 9) | omega={args.omega} | dtype={args.dtype} | stop={args.stop} | tol={args.tol} ===")
    print(f"Convergió: {res.converged} (divergió: {res.diverged}) en {res.iters} iteraciones")
    print(f"x (SOR):    {np.round(res.x, 7)}")
    print(f"x (Exacto): {np.round(res.x_exact, 7)}")
    print(f"Error real ||x - x_exact||_M: {np.linalg.norm(res.x - res.x_exact, np.inf):.3e}")
    print(f"Residuo ||b - Ax||_M:        {res.residuals[-1]:.3e}")


if __name__ == "__main__":
    main()
