"""Método de Punto Fijo Sistemático para Sistemas de Ecuaciones No Lineales.

Implementa el esquema de la cátedra (CLASE13_23.md, págs. 22-34):
    Phi(X) = X - Lambda * F(X),   con Lambda = [F'(X0)]^(-1)
    X_{k+1} = Phi(X_k)

Soporta los dos criterios de corte de la cátedra usando Norma M (norma infinito):
    - 'residuo': ||F(X_k)||_M <= tol
    - 'paso':    ||X_k - X_{k-1}||_M <= tol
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
    """Norma M (norma infinito / máximo valor absoluto) de un vector."""
    return float(np.max(np.abs(v)))


@dataclass
class IteracionPF:
    k: int
    x: np.ndarray
    fx: np.ndarray
    norma_fx: float
    norma_dx: float | None
    l_est: float | None


@dataclass
class ResultadoPF:
    convergio: bool
    x_final: np.ndarray
    iteraciones: list[IteracionPF]
    det_j0: float
    lambda_mat: np.ndarray
    motivo: str


def punto_fijo_sistematico(
    f_vec: Callable[[np.ndarray], np.ndarray],
    jacobiano: Callable[[np.ndarray], np.ndarray],
    x0: np.ndarray,
    tol: float = 1e-6,
    max_iter: int = 100,
    criterio: str = "residuo",
    dtype: type[np.floating] = np.float64,
) -> ResultadoPF:
    """Ejecuta Punto Fijo Sistemático con Lambda = [F'(X0)]^(-1) constante."""
    x = np.array(x0, dtype=dtype)
    j0 = np.array(jacobiano(x), dtype=dtype)
    det_j0 = float(np.linalg.det(j0))

    if np.isclose(det_j0, 0.0, atol=1e-14):
        return ResultadoPF(
            convergio=False,
            x_final=x,
            iteraciones=[],
            det_j0=det_j0,
            lambda_mat=np.full_like(j0, np.nan),
            motivo=f"F'(X0) singular (det = {det_j0:.3e}). No existe Lambda.",
        )

    lambda_mat = np.linalg.inv(j0)
    fx = np.array(f_vec(x), dtype=float)
    historial: list[IteracionPF] = [
        IteracionPF(
            k=0,
            x=x.copy(),
            fx=fx.copy(),
            norma_fx=norma_m(fx),
            norma_dx=None,
            l_est=None,
        )
    ]

    dx_prev: float | None = None
    error = norma_m(fx) if criterio == "residuo" else np.inf

    for k in range(1, max_iter + 1):
        if criterio == "residuo" and error <= tol:
            break

        x_nuevo = x - lambda_mat @ fx
        dx = float(norma_m(x_nuevo - x))
        fx_nuevo = np.array(f_vec(x_nuevo), dtype=float)
        n_fx = norma_m(fx_nuevo)

        l_est = (dx / dx_prev) if (dx_prev is not None and dx_prev > 0.0) else None

        historial.append(
            IteracionPF(
                k=k,
                x=x_nuevo.copy(),
                fx=fx_nuevo.copy(),
                norma_fx=n_fx,
                norma_dx=dx,
                l_est=l_est,
            )
        )

        x = x_nuevo
        fx = fx_nuevo
        dx_prev = dx
        error = n_fx if criterio == "residuo" else dx

        if not np.all(np.isfinite(x)) or norma_m(x) > 1e12:
            return ResultadoPF(
                convergio=False,
                x_final=x,
                iteraciones=historial,
                det_j0=det_j0,
                lambda_mat=lambda_mat,
                motivo="Divergencia detectada (valores no finitos o fuera de rango).",
            )

        if error <= tol:
            return ResultadoPF(
                convergio=True,
                x_final=x,
                iteraciones=historial,
                det_j0=det_j0,
                lambda_mat=lambda_mat,
                motivo=f"Convergió por criterio '{criterio}' (error={error:.3e} <= {tol:.1e}).",
            )

    convergio = error <= tol
    motivo = (
        f"Convergió en {len(historial) - 1} iteraciones."
        if convergio
        else f"Alcanzó max_iter={max_iter} sin cumplir tol={tol:.1e} (error={error:.3e})."
    )
    return ResultadoPF(
        convergio=convergio,
        x_final=x,
        iteraciones=historial,
        det_j0=det_j0,
        lambda_mat=lambda_mat,
        motivo=motivo,
    )


def f_parcial2(v: np.ndarray) -> np.ndarray:
    """Sistema de Parcial_2.pdf (págs. 16-17)."""
    x, y = v[0], v[1]
    return np.array([
        (x**2) / 4.0 + (y**2) / 9.0 - 1.0,
        y - np.exp(-x),
    ])


def j_parcial2(v: np.ndarray) -> np.ndarray:
    """Matriz Jacobiana F'(x, y) del sistema de Parcial_2.pdf."""
    x, y = v[0], v[1]
    return np.array([
        [x / 2.0, 2.0 * y / 9.0],
        [np.exp(-x), 1.0],
    ])


def generar_graficos(
    res_der: ResultadoPF,
    res_izq: ResultadoPF,
    out_dir: Path,
) -> None:
    """Genera gráfico de curvas de nivel + trayectorias y gráfico de convergencia."""
    out_dir.mkdir(parents=True, exist_ok=True)

    # 1) Plano (x, y): elipse f=0, exponencial g=0 y trayectorias
    xs = np.linspace(-2.5, 2.5, 500)
    ys = np.linspace(-3.5, 3.5, 500)
    X, Y = np.meshgrid(xs, ys)
    F1 = (X**2) / 4.0 + (Y**2) / 9.0 - 1.0
    F2 = Y - np.exp(-X)

    fig, ax = plt.subplots(figsize=(8, 6))
    ax.contour(X, Y, F1, levels=[0.0], colors=["#1f77b4"], linewidths=2.0)
    ax.contour(X, Y, F2, levels=[0.0], colors=["#d62728"], linewidths=2.0)

    # Leyendas manuales para los contornos
    ax.plot([], [], color="#1f77b4", lw=2, label=r"$f(x,y) = x^2/4 + y^2/9 - 1 = 0$")
    ax.plot([], [], color="#d62728", lw=2, label=r"$g(x,y) = y - e^{-x} = 0$")

    if res_der.iteraciones:
        pts_d = np.array([it.x for it in res_der.iteraciones])
        ax.plot(pts_d[:, 0], pts_d[:, 1], "o-", color="#2ca02c", ms=5, label=r"Trayectoria desde $X_0=(1, 0)$")
        ax.scatter([pts_d[-1, 0]], [pts_d[-1, 1]], color="black", zorder=5, s=60, label="Raíz derecha")

    if res_izq.iteraciones:
        pts_i = np.array([it.x for it in res_izq.iteraciones])
        ax.plot(pts_i[:, 0], pts_i[:, 1], "s--", color="#9467bd", ms=5, label=r"Trayectoria desde $X_0=(-1, 2.5)$")
        ax.scatter([pts_i[-1, 0]], [pts_i[-1, 1]], color="#444444", marker="D", zorder=5, s=55, label="Raíz izquierda")

    ax.scatter([0.0], [0.0], color="orange", marker="x", s=90, linewidths=2.5, zorder=6, label=r"$(0,0)$: $F'(0,0)$ singular")
    ax.axhline(0, color="gray", lw=0.6)
    ax.axvline(0, color="gray", lw=0.6)
    ax.set_xlim(-2.4, 2.4)
    ax.set_ylim(-1.0, 3.3)
    ax.set_xlabel("x")
    ax.set_ylabel("y")
    ax.set_title("Punto Fijo Sistemático — Parcial 2 (Elipse y Exponencial)")
    ax.grid(True, alpha=0.3)
    ax.legend(loc="lower left", fontsize=8.5)
    fig.tight_layout()
    fig.savefig(out_dir / "trayectorias_pf_sistematico.png", dpi=150)
    plt.close(fig)

    # 2) Convergencia del residuo ||F(X_k)||_M
    fig, ax = plt.subplots(figsize=(7.5, 4.5))
    if res_der.iteraciones:
        ks_d = [it.k for it in res_der.iteraciones]
        errs_d = [max(it.norma_fx, 1e-16) for it in res_der.iteraciones]
        ax.semilogy(ks_d, errs_d, "o-", color="#2ca02c", label=r"$X_0 = (1, 0)$ (raíz derecha)")
    if res_izq.iteraciones:
        ks_i = [it.k for it in res_izq.iteraciones]
        errs_i = [max(it.norma_fx, 1e-16) for it in res_izq.iteraciones]
        ax.semilogy(ks_i, errs_i, "s--", color="#9467bd", label=r"$X_0 = (-1, 2.5)$ (raíz izquierda)")
    ax.set_xlabel("Iteración k")
    ax.set_ylabel(r"$\|F(X_k)\|_M$ (escala log)")
    ax.set_title("Convergencia lineal de Punto Fijo Sistemático")
    ax.grid(True, which="both", alpha=0.3)
    ax.legend()
    fig.tight_layout()
    fig.savefig(out_dir / "convergencia_pf_sistematico.png", dpi=150)
    plt.close(fig)


def main() -> None:
    parser = argparse.ArgumentParser(description="Punto Fijo Sistemático para sistemas no lineales")
    parser.add_argument("--x0", type=float, nargs=2, default=[1.0, 0.0], help="Punto inicial (x0, y0)")
    parser.add_argument("--tol", type=float, default=1e-6, help="Tolerancia")
    parser.add_argument("--max-iter", type=int, default=100, help="Iteraciones máximas")
    parser.add_argument("--criterio", choices=["residuo", "paso"], default="residuo", help="Criterio de corte")
    parser.add_argument("--out-dir", type=Path, default=Path(__file__).parent / "parcial2-punto-fijo")
    args = parser.parse_args()

    # Prueba trampa: (0, 0)
    res_cero = punto_fijo_sistematico(f_parcial2, j_parcial2, np.array([0.0, 0.0]), args.tol, args.max_iter, args.criterio)
    print(f"[Trampa (0,0)] {res_cero.motivo}")

    # Caso principal del parcial: X0 = (1, 0)
    res_der = punto_fijo_sistematico(f_parcial2, j_parcial2, np.array(args.x0), args.tol, args.max_iter, args.criterio)
    print(f"\n[Principal X0={tuple(args.x0)}] {res_der.motivo}")
    print(f"det(F'(X0)) = {res_der.det_j0:.6f}")
    print("Lambda = [F'(X0)]^(-1) =")
    print(res_der.lambda_mat)
    print("k | x_k | y_k | ||F(X_k)||_M | ||dX||_M | L_est")
    for it in res_der.iteraciones:
        dx_str = f"{it.norma_dx:.3e}" if it.norma_dx is not None else "-"
        l_str = f"{it.l_est:.4f}" if it.l_est is not None else "-"
        print(f"{it.k:2d} | {it.x[0]:11.8f} | {it.x[1]:11.8f} | {it.norma_fx:.3e} | {dx_str} | {l_str}")

    # Validación SciPy raíz derecha
    sp_der = root(f_parcial2, args.x0, jac=j_parcial2, method="hybr", tol=1e-12)
    print(f"\n[SciPy root raíz derecha] x = ({sp_der.x[0]:.10f}, {sp_der.x[1]:.10f}), ||F||_M = {norma_m(sp_der.fun):.3e}")

    # Raíz izquierda con X0 = (-1, 2.5)
    res_izq = punto_fijo_sistematico(f_parcial2, j_parcial2, np.array([-1.0, 2.5]), args.tol, args.max_iter, args.criterio)
    sp_izq = root(f_parcial2, [-1.0, 2.5], jac=j_parcial2, method="hybr", tol=1e-12)
    print(f"\n[Raíz izquierda X0=(-1, 2.5)] {res_izq.motivo} -> ({res_izq.x_final[0]:.8f}, {res_izq.x_final[1]:.8f})")
    print(f"[SciPy root raíz izquierda] x = ({sp_izq.x[0]:.10f}, {sp_izq.x[1]:.10f}), ||F||_M = {norma_m(sp_izq.fun):.3e}")

    generar_graficos(res_der, res_izq, args.out_dir)
    print(f"\nGráficos guardados en: {args.out_dir}")


if __name__ == "__main__":
    main()
