"""Método de Newton para Sistemas de Ecuaciones No Lineales.

Implementa el esquema de la cátedra (CLASE13_23.md, págs. 41-45):
    J(X_k) * DeltaX_k = F(X_k)   (resuelto vía sistema lineal, equiv. DGESV)
    X_{k+1} = X_k - DeltaX_k

Criterio de corte por defecto: Norma M del paso ||X_k - X_{k-1}||_M < tol,
y también soporta residuo ||F(X_k)||_M < tol.
Incluye comparación con Punto Fijo Sistemático para el mismo sistema.
"""

from __future__ import annotations

import argparse
from dataclasses import dataclass
from pathlib import Path
from typing import Callable

import matplotlib.pyplot as plt
import numpy as np
from scipy.optimize import root


def norma_m(v: np.ndarray) -> float:
    """Norma M (norma infinito / máximo valor absoluto)."""
    return float(np.max(np.abs(v)))


@dataclass
class IteracionNewton:
    k: int
    x: np.ndarray
    fx: np.ndarray
    dx: np.ndarray | None
    norma_dx: float | None
    norma_fx: float
    err_rel_m: float | None


@dataclass
class ResultadoNewton:
    convergio: bool
    x_final: np.ndarray
    iteraciones: list[IteracionNewton]
    motivo: str


def newton_sistema(
    f_vec: Callable[[np.ndarray], np.ndarray],
    jacobiano: Callable[[np.ndarray], np.ndarray],
    x0: np.ndarray,
    tol: float = 1e-5,
    max_iter: int = 50,
    criterio: str = "paso",
    dtype: type[np.floating] = np.float64,
) -> ResultadoNewton:
    """Ejecuta Newton para sistemas resolviendo J(X_k) * dX = F(X_k) en cada paso."""
    x = np.array(x0, dtype=dtype)
    fx = np.array(f_vec(x), dtype=dtype)
    historial: list[IteracionNewton] = [
        IteracionNewton(
            k=0,
            x=x.copy(),
            fx=fx.copy(),
            dx=None,
            norma_dx=None,
            norma_fx=norma_m(fx),
            err_rel_m=None,
        )
    ]

    for k in range(1, max_iter + 1):
        jk = np.array(jacobiano(x), dtype=dtype)
        det_j = float(np.linalg.det(jk))
        if np.isclose(det_j, 0.0, atol=1e-14):
            return ResultadoNewton(
                convergio=False,
                x_final=x,
                iteraciones=historial,
                motivo=f"Jacobiano singular en k={k-1} (det={det_j:.3e}).",
            )

        dx = np.linalg.solve(jk, fx).astype(dtype)
        x_nuevo = (x - dx).astype(dtype)
        fx_nuevo = np.array(f_vec(x_nuevo), dtype=dtype)

        n_dx = norma_m(dx)
        n_fx = norma_m(fx_nuevo)
        denom = norma_m(x_nuevo)
        err_rel = (n_dx / denom) if denom > 0.0 else np.inf

        historial.append(
            IteracionNewton(
                k=k,
                x=x_nuevo.copy(),
                fx=fx_nuevo.copy(),
                dx=dx.copy(),
                norma_dx=n_dx,
                norma_fx=n_fx,
                err_rel_m=err_rel,
            )
        )

        x = x_nuevo
        fx = fx_nuevo

        if not np.all(np.isfinite(x)) or norma_m(x) > 1e12:
            return ResultadoNewton(
                convergio=False,
                x_final=x,
                iteraciones=historial,
                motivo="Divergencia detectada (valores no finitos o fuera de rango).",
            )

        if criterio == "paso":
            err_corte = n_dx
        elif criterio == "rel_paso":
            err_corte = err_rel
        else:
            err_corte = n_fx
        if err_corte < tol:
            return ResultadoNewton(
                convergio=True,
                x_final=x,
                iteraciones=historial,
                motivo=f"Convergió en {k} iteraciones por '{criterio}' (error={err_corte:.3e} < {tol:.1e}).",
            )

    return ResultadoNewton(
        convergio=False,
        x_final=x,
        iteraciones=historial,
        motivo=f"Alcanzó max_iter={max_iter} sin cumplir tol={tol:.1e}.",
    )


def punto_fijo_sist_comparacion(
    f_vec: Callable[[np.ndarray], np.ndarray],
    jacobiano: Callable[[np.ndarray], np.ndarray],
    x0: np.ndarray,
    tol: float = 1e-5,
    max_iter: int = 200,
) -> tuple[bool, list[tuple[int, np.ndarray, float, float]]]:
    """Punto Fijo Sistemático con Lambda = [J(X0)]^(-1) para comparar con Newton."""
    x = np.array(x0, dtype=float)
    j0 = np.array(jacobiano(x), dtype=float)
    if np.isclose(np.linalg.det(j0), 0.0, atol=1e-14):
        return False, []
    lam = np.linalg.inv(j0)
    hist: list[tuple[int, np.ndarray, float, float]] = [(0, x.copy(), np.inf, norma_m(f_vec(x)))]

    for k in range(1, max_iter + 1):
        fx = np.array(f_vec(x), dtype=float)
        dx = lam @ fx
        x_nuevo = x - dx
        n_dx = norma_m(dx)
        n_fx = norma_m(f_vec(x_nuevo))
        hist.append((k, x_nuevo.copy(), n_dx, n_fx))
        x = x_nuevo
        if not np.all(np.isfinite(x)) or norma_m(x) > 1e12:
            return False, hist
        if n_dx < tol:
            return True, hist
    return False, hist


def f_parcial_2015(v: np.ndarray) -> np.ndarray:
    """Sistema 3x3 de 2015 - 2c - Parcial 2 Practica.jpg (Ej. 2)."""
    x, y, z = v[0], v[1], v[2]
    return np.array([
        x**2 + y**2 + z**2 - 1.0,
        x**2 + z**2 - 0.25,
        x**2 + y**2 - 4.0 * z,
    ])


def j_parcial_2015(v: np.ndarray) -> np.ndarray:
    """Jacobiano del sistema 3x3 de 2015 - 2c - Parcial 2 Practica.jpg."""
    x, y, z = v[0], v[1], v[2]
    return np.array([
        [2.0 * x, 2.0 * y, 2.0 * z],
        [2.0 * x, 0.0, 2.0 * z],
        [2.0 * x, 2.0 * y, -4.0],
    ])


def generar_graficos(
    res_n: ResultadoNewton,
    hist_pf: list[tuple[int, np.ndarray, float, float]],
    out_dir: Path,
) -> None:
    """Genera gráfico comparativo de convergencia Newton vs Punto Fijo Sistemático."""
    out_dir.mkdir(parents=True, exist_ok=True)

    fig, ax = plt.subplots(figsize=(8, 4.8))
    ks_n = [it.k for it in res_n.iteraciones if it.norma_dx is not None]
    dxs_n = [max(it.norma_dx, 1e-16) for it in res_n.iteraciones if it.norma_dx is not None]
    ax.semilogy(ks_n, dxs_n, "o-", color="#1f77b4", lw=2, label="Newton (convergencia cuadrática)")

    ks_pf = [row[0] for row in hist_pf if np.isfinite(row[2])]
    dxs_pf = [max(row[2], 1e-16) for row in hist_pf if np.isfinite(row[2])]
    if ks_pf:
        ax.semilogy(ks_pf, dxs_pf, "s--", color="#d62728", lw=1.6, ms=4, label="Punto Fijo Sistemático (convergencia lineal)")

    ax.axhline(1e-5, color="gray", ls=":", lw=1.2, label=r"Tolerancia $10^{-5}$")
    ax.set_xlabel("Iteración k")
    ax.set_ylabel(r"$\|X_k - X_{k-1}\|_M$ (escala log)")
    ax.set_title("Parcial 2015 Ej. 2 — Newton vs Punto Fijo Sistemático desde X0=[1,1,1]")
    ax.grid(True, which="both", alpha=0.3)
    ax.legend()
    fig.tight_layout()
    fig.savefig(out_dir / "convergencia_newton_vs_pf.png", dpi=150)
    plt.close(fig)


def main() -> None:
    parser = argparse.ArgumentParser(description="Newton para sistemas no lineales")
    parser.add_argument("--x0", type=float, nargs=3, default=[1.0, 1.0, 1.0], help="Vector inicial")
    parser.add_argument("--tol", type=float, default=1e-5, help="Tolerancia")
    parser.add_argument("--max-iter", type=int, default=50, help="Iteraciones máximas")
    parser.add_argument("--criterio", choices=["paso", "rel_paso", "residuo"], default="paso")
    parser.add_argument("--dtype", choices=["float32", "float64"], default="float64")
    parser.add_argument("--out-dir", type=Path, default=Path(__file__).parent / "parcial2015-ej2")
    args = parser.parse_args()

    dtype = np.float32 if args.dtype == "float32" else np.float64
    x0 = np.array(args.x0, dtype=dtype)
    res_n = newton_sistema(f_parcial_2015, j_parcial_2015, x0, args.tol, args.max_iter, args.criterio, dtype=dtype)
    print(f"[Newton] {res_n.motivo}")
    print("k | x_k | y_k | z_k | ||dX||_M (err abs) | err rel_M | ||F(X_k)||_M")
    for it in res_n.iteraciones:
        dx_s = f"{it.norma_dx:.3e}" if it.norma_dx is not None else "-"
        er_s = f"{it.err_rel_m:.3e}" if it.err_rel_m is not None else "-"
        print(f"{it.k:2d} | {it.x[0]:10.7f} | {it.x[1]:10.7f} | {it.x[2]:10.7f} | {dx_s} | {er_s} | {it.norma_fx:.3e}")

    conv_pf, hist_pf = punto_fijo_sist_comparacion(f_parcial_2015, j_parcial_2015, x0, args.tol, 200)
    print(f"\n[Punto Fijo Sistemático] convergio={conv_pf}, iteraciones={len(hist_pf)-1}")
    if hist_pf:
        last = hist_pf[-1]
        print(f"  Último: k={last[0]}, X=({last[1][0]:.7f}, {last[1][1]:.7f}, {last[1][2]:.7f}), ||dX||_M={last[2]:.3e}, ||F||_M={last[3]:.3e}")

    sp = root(f_parcial_2015, x0, jac=j_parcial_2015, method="hybr", tol=1e-12)
    print(f"\n[SciPy root] X = ({sp.x[0]:.10f}, {sp.x[1]:.10f}, {sp.x[2]:.10f}), ||F||_M = {norma_m(sp.fun):.3e}")

    generar_graficos(res_n, hist_pf, args.out_dir)
    print(f"\nGráfico guardado en: {args.out_dir}")


if __name__ == "__main__":
    main()
