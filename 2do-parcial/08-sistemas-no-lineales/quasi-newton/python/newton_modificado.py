"""Método de Newton Modificado (Quasi-Newton) para Sistemas No Lineales.

Implementa el esquema de la cátedra (CLASE13_23.md, págs. 46-49):
    DV_i = f_i(X_k) / (df_i/dx_i)(X_k)
    X_{k+1} = X_k - DV

Desprecia los términos fuera de la diagonal principal del Jacobiano y no
resuelve un sistema lineal en cada iteración.
Criterio de corte por defecto (pág. 48): error = ||DV||_M <= tol.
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
class IteracionQN:
    k: int
    x: np.ndarray
    fx: np.ndarray
    norma_dx: float | None
    norma_fx: float


@dataclass
class ResultadoQN:
    convergio: bool
    x_final: np.ndarray
    iteraciones: list[IteracionQN]
    motivo: str


def newton_modificado(
    f_vec: Callable[[np.ndarray], np.ndarray],
    diag_jacobiano: Callable[[np.ndarray], np.ndarray],
    x0: np.ndarray,
    tol: float = 1e-6,
    max_iter: int = 200,
    criterio: str = "paso",
    dtype: type[np.floating] = np.float64,
) -> ResultadoQN:
    """Ejecuta Newton Modificado (Quasi-Newton de cátedra) con cocientes escalares."""
    x = np.array(x0, dtype=dtype)
    fx = np.array(f_vec(x), dtype=dtype)
    historial: list[IteracionQN] = [
        IteracionQN(k=0, x=x.copy(), fx=fx.copy(), norma_dx=None, norma_fx=norma_m(fx))
    ]

    for k in range(1, max_iter + 1):
        derivs = np.array(diag_jacobiano(x), dtype=dtype)
        if np.any(np.isclose(derivs, 0.0, atol=1e-14)):
            return ResultadoQN(
                convergio=False,
                x_final=x,
                iteraciones=historial,
                motivo=f"Derivada diagonal nula en k={k-1}: diag(J)={derivs}. División por cero.",
            )

        dv = (fx / derivs).astype(dtype)
        x_nuevo = (x - dv).astype(dtype)
        fx_nuevo = np.array(f_vec(x_nuevo), dtype=dtype)
        n_dx = norma_m(dv)
        n_fx = norma_m(fx_nuevo)

        historial.append(
            IteracionQN(
                k=k,
                x=x_nuevo.copy(),
                fx=fx_nuevo.copy(),
                norma_dx=n_dx,
                norma_fx=n_fx,
            )
        )

        x = x_nuevo
        fx = fx_nuevo

        if not np.all(np.isfinite(x)) or norma_m(x) > 1e12:
            return ResultadoQN(
                convergio=False,
                x_final=x,
                iteraciones=historial,
                motivo="Divergencia detectada (valores no finitos o fuera de rango).",
            )

        if criterio != "fijo":
            err = n_dx if criterio == "paso" else n_fx
            if err <= tol:
                return ResultadoQN(
                    convergio=True,
                    x_final=x,
                    iteraciones=historial,
                    motivo=f"Convergió en {k} iteraciones por '{criterio}' (error={err:.3e} <= {tol:.1e}).",
                )

    return ResultadoQN(
        convergio=False,
        x_final=x,
        iteraciones=historial,
        motivo=f"Alcanzó max_iter={max_iter} sin cumplir tol={tol:.1e}.",
    )


def newton_completo(
    f_vec: Callable[[np.ndarray], np.ndarray],
    jacobiano: Callable[[np.ndarray], np.ndarray],
    x0: np.ndarray,
    tol: float = 1e-6,
    max_iter: int = 50,
) -> list[tuple[int, np.ndarray, float, float]]:
    """Newton completo para comparar velocidad de convergencia."""
    x = np.array(x0, dtype=float)
    hist: list[tuple[int, np.ndarray, float, float]] = [(0, x.copy(), np.inf, norma_m(f_vec(x)))]
    for k in range(1, max_iter + 1):
        fx = np.array(f_vec(x), dtype=float)
        jk = np.array(jacobiano(x), dtype=float)
        if np.isclose(np.linalg.det(jk), 0.0, atol=1e-14):
            break
        dv = np.linalg.solve(jk, fx)
        x = x - dv
        n_dx = norma_m(dv)
        n_fx = norma_m(f_vec(x))
        hist.append((k, x.copy(), n_dx, n_fx))
        if n_dx <= tol:
            break
    return hist


def f_parcial2(v: np.ndarray) -> np.ndarray:
    x, y = v[0], v[1]
    return np.array([(x**2) / 4.0 + (y**2) / 9.0 - 1.0, y - np.exp(-x)])


def diag_j_parcial2(v: np.ndarray) -> np.ndarray:
    """Derivadas de la diagonal principal: [df1/dx, df2/dy] = [x/2, 1]."""
    x, _ = v[0], v[1]
    return np.array([x / 2.0, 1.0])


def j_parcial2(v: np.ndarray) -> np.ndarray:
    x, y = v[0], v[1]
    return np.array([[x / 2.0, 2.0 * y / 9.0], [np.exp(-x), 1.0]])


def generar_graficos(
    res_qn: ResultadoQN,
    hist_newton: list[tuple[int, np.ndarray, float, float]],
    out_dir: Path,
) -> None:
    out_dir.mkdir(parents=True, exist_ok=True)

    # 1) Trayectorias en el plano (x, y)
    xs = np.linspace(-2.5, 2.5, 400)
    ys = np.linspace(-1.0, 3.3, 400)
    X, Y = np.meshgrid(xs, ys)
    F1 = (X**2) / 4.0 + (Y**2) / 9.0 - 1.0
    F2 = Y - np.exp(-X)

    fig, ax = plt.subplots(figsize=(8, 5.5))
    ax.contour(X, Y, F1, levels=[0.0], colors=["#1f77b4"], linewidths=2.0)
    ax.contour(X, Y, F2, levels=[0.0], colors=["#d62728"], linewidths=2.0)
    ax.plot([], [], color="#1f77b4", lw=2, label=r"$f(x,y)=0$")
    ax.plot([], [], color="#d62728", lw=2, label=r"$g(x,y)=0$")

    pts_qn = np.array([it.x for it in res_qn.iteraciones])
    ax.plot(pts_qn[:, 0], pts_qn[:, 1], "o-", color="#ff7f0e", ms=4, label="Newton Modificado (Quasi-Newton)")
    pts_n = np.array([row[1] for row in hist_newton])
    ax.plot(pts_n[:, 0], pts_n[:, 1], "s--", color="#2ca02c", ms=5, label="Newton completo")

    ax.scatter([0.0], [0.0], color="red", marker="x", s=90, linewidths=2.5, zorder=6, label=r"$(0,0)$: $\partial f/\partial x = 0$")
    ax.set_xlim(-0.5, 2.5)
    ax.set_ylim(-0.5, 1.5)
    ax.set_xlabel("x")
    ax.set_ylabel("y")
    ax.set_title("Newton Modificado vs Newton Completo desde X0=(1, 0)")
    ax.grid(True, alpha=0.3)
    ax.legend()
    fig.tight_layout()
    fig.savefig(out_dir / "trayectorias_newton_modificado.png", dpi=150)
    plt.close(fig)

    # 2) Convergencia ||dX||_M
    fig, ax = plt.subplots(figsize=(7.5, 4.5))
    ks_qn = [it.k for it in res_qn.iteraciones if it.norma_dx is not None]
    dxs_qn = [max(it.norma_dx, 1e-16) for it in res_qn.iteraciones if it.norma_dx is not None]
    ax.semilogy(ks_qn, dxs_qn, "o-", color="#ff7f0e", ms=4, label="Newton Modificado (Quasi-Newton)")

    ks_n = [row[0] for row in hist_newton if np.isfinite(row[2])]
    dxs_n = [max(row[2], 1e-16) for row in hist_newton if np.isfinite(row[2])]
    ax.semilogy(ks_n, dxs_n, "s--", color="#2ca02c", ms=5, label="Newton completo")

    ax.axhline(1e-6, color="gray", ls=":", label=r"Tolerancia $10^{-6}$")
    ax.set_xlabel("Iteración k")
    ax.set_ylabel(r"$\|X_k - X_{k-1}\|_M$ (escala log)")
    ax.set_title("Convergencia: Newton Modificado vs Newton Completo")
    ax.grid(True, which="both", alpha=0.3)
    ax.legend()
    fig.tight_layout()
    fig.savefig(out_dir / "convergencia_qn_vs_newton.png", dpi=150)
    plt.close(fig)


def main() -> None:
    parser = argparse.ArgumentParser(description="Newton Modificado (Quasi-Newton) para sistemas")
    parser.add_argument("--x0", type=float, nargs=2, default=[1.0, 0.0], help="Punto inicial")
    parser.add_argument("--tol", type=float, default=1e-6, help="Tolerancia")
    parser.add_argument("--max-iter", type=int, default=200, help="Iteraciones máximas")
    parser.add_argument("--criterio", choices=["paso", "residuo"], default="paso")
    parser.add_argument("--out-dir", type=Path, default=Path(__file__).parent / "parcial2-quasi-newton")
    args = parser.parse_args()

    res_cero = newton_modificado(f_parcial2, diag_j_parcial2, np.array([0.0, 0.0]), args.tol, args.max_iter, args.criterio)
    print(f"[Trampa (0,0)] {res_cero.motivo}")

    x0 = np.array(args.x0, dtype=float)
    res_qn = newton_modificado(f_parcial2, diag_j_parcial2, x0, args.tol, args.max_iter, args.criterio)
    print(f"\n[Newton Modificado X0={tuple(args.x0)}] {res_qn.motivo}")
    for it in res_qn.iteraciones:
        dx_s = f"{it.norma_dx:.3e}" if it.norma_dx is not None else "-"
        print(f"  k={it.k:2d} | x={it.x[0]:10.7f} | y={it.x[1]:10.7f} | ||dX||_M={dx_s} | ||F||_M={it.norma_fx:.3e}")

    hist_n = newton_completo(f_parcial2, j_parcial2, x0, args.tol)
    print(f"\n[Newton completo X0={tuple(args.x0)}] iteraciones={len(hist_n)-1}, X_final=({hist_n[-1][1][0]:.7f}, {hist_n[-1][1][1]:.7f}), ||dX||_M={hist_n[-1][2]:.3e}")

    sp = root(f_parcial2, x0, jac=j_parcial2, method="hybr", tol=1e-12)
    print(f"[SciPy root] X = ({sp.x[0]:.10f}, {sp.x[1]:.10f}), ||F||_M = {norma_m(sp.fun):.3e}")

    generar_graficos(res_qn, hist_n, args.out_dir)
    print(f"\nGráficos guardados en: {args.out_dir}")


if __name__ == "__main__":
    main()
