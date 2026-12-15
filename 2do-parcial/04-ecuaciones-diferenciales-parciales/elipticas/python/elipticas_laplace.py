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


def optimal_omega(nx: int, ny: int) -> float:
    """Factor omega óptimo para Liebmann/SOR en grilla rectangular nx x ny."""
    rho = 0.5 * (np.cos(np.pi / (nx - 1)) + np.cos(np.pi / (ny - 1)))
    return float(2.0 / (1.0 + np.sqrt(1.0 - rho**2)))


def resolver_sistema_directo(
    t_init: np.ndarray,
    dx: float = 1.0,
    dy: float = 1.0,
    f_fuente: np.ndarray | None = None,
    fixed_mask: np.ndarray | None = None,
) -> np.ndarray:
    """Arma y resuelve A*T_int = b para nodos interiores con dx, dy generales (Laplace o Poisson)."""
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
            if fixed_mask is not None and fixed_mask[r, c]:
                a_mat[k, k] = 1.0
                b_vec[k] = t_init[r, c]
                continue
            a_mat[k, k] = ac
            if f_fuente is not None:
                b_vec[k] += float(f_fuente[r, c])
            # Vecinos horizontales (c-1, c+1)
            if c - 1 == 0 or (fixed_mask is not None and fixed_mask[r, c - 1]):
                b_vec[k] -= ax * t_init[r, c - 1]
            else:
                a_mat[k, idx(r, c - 1)] = ax
            if c + 1 == nx - 1 or (fixed_mask is not None and fixed_mask[r, c + 1]):
                b_vec[k] -= ax * t_init[r, c + 1]
            else:
                a_mat[k, idx(r, c + 1)] = ax
            # Vecinos verticales (r-1, r+1)
            if r - 1 == 0 or (fixed_mask is not None and fixed_mask[r - 1, c]):
                b_vec[k] -= ay * t_init[r - 1, c]
            else:
                a_mat[k, idx(r - 1, c)] = ay
            if r + 1 == ny - 1 or (fixed_mask is not None and fixed_mask[r + 1, c]):
                b_vec[k] -= ay * t_init[r + 1, c]
            else:
                a_mat[k, idx(r + 1, c)] = ay

    sol = np.linalg.solve(a_mat, b_vec)
    t_res = t_init.copy()
    t_res[1:-1, 1:-1] = sol.reshape((n_int_y, n_int_x))
    return t_res


def _actualizar_borde_edp(
    t: np.ndarray,
    bordes: dict[str, tuple[str, float, float]] | None,
    dx: float,
    dy: float,
    ax: float,
    ay: float,
    denom: float,
) -> None:
    """Actualiza bordes Neumann ('neumann', q, 0) o Robin ('robin', h_sobre_k, t_amb) por nodo ficticio."""
    if not bordes:
        return
    ny, nx = t.shape
    if "left" in bordes:
        tipo, p1, p2 = bordes["left"]
        for r in range(1, ny - 1):
            if tipo == "neumann":
                t[r, 0] = (2.0 * ax * (t[r, 1] - dx * p1) + ay * (t[r - 1, 0] + t[r + 1, 0])) / denom
            elif tipo == "robin":
                t[r, 0] = (2.0 * ax * (t[r, 1] + dx * p1 * p2) + ay * (t[r - 1, 0] + t[r + 1, 0])) / (denom + 2.0 * ax * dx * p1)
    if "right" in bordes:
        tipo, p1, p2 = bordes["right"]
        for r in range(1, ny - 1):
            if tipo == "neumann":
                t[r, -1] = (2.0 * ax * (t[r, -2] + dx * p1) + ay * (t[r - 1, -1] + t[r + 1, -1])) / denom
            elif tipo == "robin":
                t[r, -1] = (2.0 * ax * (t[r, -2] + dx * p1 * p2) + ay * (t[r - 1, -1] + t[r + 1, -1])) / (denom + 2.0 * ax * dx * p1)
    if "top" in bordes:
        tipo, p1, p2 = bordes["top"]
        for c in range(1, nx - 1):
            if tipo == "neumann":
                t[0, c] = (2.0 * ay * (t[1, c] - dy * p1) + ax * (t[0, c - 1] + t[0, c + 1])) / denom
            elif tipo == "robin":
                t[0, c] = (2.0 * ay * (t[1, c] + dy * p1 * p2) + ax * (t[0, c - 1] + t[0, c + 1])) / (denom + 2.0 * ay * dy * p1)
    if "bottom" in bordes:
        tipo, p1, p2 = bordes["bottom"]
        for c in range(1, nx - 1):
            if tipo == "neumann":
                t[-1, c] = (2.0 * ay * (t[-2, c] + dy * p1) + ax * (t[-1, c - 1] + t[-1, c + 1])) / denom
            elif tipo == "robin":
                t[-1, c] = (2.0 * ay * (t[-2, c] + dy * p1 * p2) + ax * (t[-1, c - 1] + t[-1, c + 1])) / (denom + 2.0 * ay * dy * p1)


def resolver_liebmann_sor(
    t_init: np.ndarray,
    omega: float = 1.0,
    tol: float = 1e-6,
    max_iter: int = 500,
    dx: float = 1.0,
    dy: float = 1.0,
    f_fuente: np.ndarray | None = None,
    fixed_mask: np.ndarray | None = None,
    bordes: dict[str, tuple[str, float, float]] | None = None,
) -> ResultadoEliptica:
    """Resuelve Laplace/Poisson por Liebmann (omega=1) o SOR (1 < omega < 2).

    Parámetros opcionales:
    - f_fuente: grilla 2D con el término fuente f(x,y) de u_xx + u_yy = f.
    - fixed_mask: máscara booleana 2D con nodos interiores fijos (no se actualizan).
    - bordes: dict con claves "left"|"right"|"top"|"bottom" y tuplas:
        ("neumann", q, 0.0) con derivada saliente dT/dn = q, o
        ("robin", h_sobre_k, t_amb) para convección h/k y temperatura ambiente t_amb.
    """
    t = t_init.copy()
    ny, nx = t.shape
    ax = 1.0 / (dx**2)
    ay = 1.0 / (dy**2)
    denom = 2.0 * (ax + ay)

    hist: list[float] = []
    for it in range(1, max_iter + 1):
        max_diff = 0.0
        t_prev_edges = t.copy() if bordes else None
        _actualizar_borde_edp(t, bordes, dx, dy, ax, ay, denom)
        if t_prev_edges is not None:
            max_diff = max(max_diff, float(np.max(np.abs(t - t_prev_edges))))

        for r in range(1, ny - 1):
            for c in range(1, nx - 1):
                if fixed_mask is not None and fixed_mask[r, c]:
                    continue
                fuente = float(f_fuente[r, c]) if f_fuente is not None else 0.0
                t_gs = (ax * (t[r, c - 1] + t[r, c + 1]) + ay * (t[r - 1, c] + t[r + 1, c]) - fuente) / denom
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
