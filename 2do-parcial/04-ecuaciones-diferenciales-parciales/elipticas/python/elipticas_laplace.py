"""Método de Diferencias Finitas para EDDP Elípticas (Ecuación de Laplace 2D).

Implementa la resolución de la cátedra (CLASE7_23.md, págs. 25-56):
1) Sistema lineal directo A*T = b (equivalente a Gauss) para dx, dy generales.
2) Método iterativo de Liebmann (omega = 1.0) y Sobrerrelajación SOR (omega in (1, 2)):
       T_{i,j}^{nuevo} = omega * T_{i,j}^{GS} + (1 - omega) * T_{i,j}^{viejo}
   con criterio de corte por Norma M del cambio: max |T^{nuevo} - T^{viejo}| <= tol.
"""

from __future__ import annotations

import argparse
from dataclasses import dataclass
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np


@dataclass
class ResultadoEliptica:
    t_grid: np.ndarray
    iteraciones: int
    historial_err: list[float]


def construir_placa_veron() -> np.ndarray:
    """Construye la placa 9x6 (nx=9 columnas, ny=6 filas) de Ejercicio 2 Veron.txt."""
    t = np.zeros((6, 9), dtype=float)
    # Fila 0 (borde superior en la tabla): 256, 240.0625, ..., 144.4375, 1
    for i in range(8):
        t[0, i] = 256.0 - 15.9375 * i
    t[0, 8] = 1.0
    # Borde izquierdo (col 0) = 256, borde derecho (col 8) = 1
    t[:, 0] = 256.0
    t[:, 8] = 1.0
    # Borde inferior (fila 5): col 0=256, cols 1..7=0, col 8=1
    t[5, 1:8] = 0.0
    return t


def resolver_sistema_directo(t_init: np.ndarray, dx: float = 1.0, dy: float = 1.0) -> np.ndarray:
    """Arma y resuelve A*T_int = b para nodos interiores con dx, dy generales."""
    ny, nx = t_init.shape
    n_int_y, n_int_x = ny - 2, nx - 2
    n_tot = n_int_y * n_int_x

    ax = 1.0 / (dx**2)
    ay = 1.0 / (dy**2)
    ac = -2.0 * (ax + ay)

    a_mat = np.zeros((n_tot, n_tot), dtype=float)
    b_vec = np.zeros(n_tot, dtype=float)

    def idx(r: int, c: int) -> int:
        return (r - 1) * n_int_x + (c - 1)

    for r in range(1, ny - 1):
        for c in range(1, nx - 1):
            k = idx(r, c)
            a_mat[k, k] = ac
            # Vecinos horizontales (c-1, c+1)
            if c - 1 == 0:
                b_vec[k] -= ax * t_init[r, 0]
            else:
                a_mat[k, idx(r, c - 1)] = ax
            if c + 1 == nx - 1:
                b_vec[k] -= ax * t_init[r, nx - 1]
            else:
                a_mat[k, idx(r, c + 1)] = ax
            # Vecinos verticales (r-1, r+1)
            if r - 1 == 0:
                b_vec[k] -= ay * t_init[0, c]
            else:
                a_mat[k, idx(r - 1, c)] = ay
            if r + 1 == ny - 1:
                b_vec[k] -= ay * t_init[ny - 1, c]
            else:
                a_mat[k, idx(r + 1, c)] = ay

    sol = np.linalg.solve(a_mat, b_vec)
    t_res = t_init.copy()
    t_res[1:-1, 1:-1] = sol.reshape((n_int_y, n_int_x))
    return t_res


def resolver_liebmann_sor(
    t_init: np.ndarray,
    omega: float = 1.0,
    tol: float = 1e-6,
    max_iter: int = 500,
    dx: float = 1.0,
    dy: float = 1.0,
) -> ResultadoEliptica:
    """Resuelve Laplace por Liebmann (omega=1) o SOR (1 < omega < 2)."""
    t = t_init.copy()
    ny, nx = t.shape
    ax = 1.0 / (dx**2)
    ay = 1.0 / (dy**2)
    denom = 2.0 * (ax + ay)

    hist: list[float] = []
    for it in range(1, max_iter + 1):
        max_diff = 0.0
        for r in range(1, ny - 1):
            for c in range(1, nx - 1):
                t_gs = (ax * (t[r, c - 1] + t[r, c + 1]) + ay * (t[r - 1, c] + t[r + 1, c])) / denom
                t_nuevo = omega * t_gs + (1.0 - omega) * t[r, c]
                diff = abs(t_nuevo - t[r, c])
                if diff > max_diff:
                    max_diff = diff
                t[r, c] = t_nuevo
        hist.append(max_diff)
        if max_diff <= tol:
            return ResultadoEliptica(t_grid=t, iteraciones=it, historial_err=hist)

    return ResultadoEliptica(t_grid=t, iteraciones=max_iter, historial_err=hist)


def generar_graficos(
    t_directo: np.ndarray,
    res_gs: ResultadoEliptica,
    res_sor: ResultadoEliptica,
    out_dir: Path,
) -> None:
    out_dir.mkdir(parents=True, exist_ok=True)

    # 1) Mapa de calor 2D (igual que Ejercicio 2.png, con fila 0 arriba = y=5)
    fig, ax = plt.subplots(figsize=(8, 4.5))
    im = ax.imshow(np.flipud(t_directo), origin="lower", cmap="inferno", aspect="auto")
    fig.colorbar(im, ax=ax, label="Temperatura [°C]")
    ax.set_xlabel("Nodo x (i)")
    ax.set_ylabel("Nodo y (j)")
    ax.set_title("Distribución de Temperaturas en Placa Rectangular (Laplace)")
    fig.tight_layout()
    fig.savefig(out_dir / "mapa_temperaturas_placa.png", dpi=150)
    plt.close(fig)

    # 2) Convergencia Liebmann (omega=1.0) vs SOR
    fig, ax = plt.subplots(figsize=(7.5, 4.5))
    ax.semilogy(range(1, res_gs.iteraciones + 1), res_gs.historial_err, "o-", ms=3, label="Liebmann (Gauss-Seidel, ω=1.0)")
    ax.semilogy(range(1, res_sor.iteraciones + 1), res_sor.historial_err, "s-", ms=3, label="SOR (Sobrerrelajación, ω=1.35)")
    ax.axhline(1e-6, color="gray", ls=":", label=r"Tolerancia $10^{-6}$")
    ax.set_xlabel("Iteración")
    ax.set_ylabel(r"$\max |T^{\mathrm{nuevo}} - T^{\mathrm{viejo}}|$")
    ax.set_title("Convergencia iterativa en Laplace: Liebmann vs SOR")
    ax.grid(True, which="both", alpha=0.3)
    ax.legend()
    fig.tight_layout()
    fig.savefig(out_dir / "convergencia_liebmann_vs_sor.png", dpi=150)
    plt.close(fig)


def main() -> None:
    parser = argparse.ArgumentParser(description="EDP Elíptica (Laplace 2D)")
    parser.add_argument("--omega", type=float, default=1.35, help="Factor de relajación SOR")
    parser.add_argument("--tol", type=float, default=1e-6, help="Tolerancia")
    parser.add_argument("--out-dir", type=Path, default=Path(__file__).parent / "parcial2023-veron-ej2")
    args = parser.parse_args()

    t0 = construir_placa_veron()
    t_directo = resolver_sistema_directo(t0)
    res_gs = resolver_liebmann_sor(t0, omega=1.0, tol=args.tol)
    res_sor = resolver_liebmann_sor(t0, omega=args.omega, tol=args.tol)

    print("Distribución de temperatura (sistema directo 28x28):")
    for row in t_directo:
        print(" ".join(f"{val:9.4f}" for val in row))

    print(f"\n[Liebmann omega=1.0] iteraciones = {res_gs.iteraciones}, diff_vs_directo = {np.max(np.abs(res_gs.t_grid - t_directo)):.3e}")
    print(f"[SOR omega={args.omega}] iteraciones = {res_sor.iteraciones}, diff_vs_directo = {np.max(np.abs(res_sor.t_grid - t_directo)):.3e}")

    generar_graficos(t_directo, res_gs, res_sor, args.out_dir)
    print(f"\nGráficos guardados en: {args.out_dir}")


if __name__ == "__main__":
    main()
