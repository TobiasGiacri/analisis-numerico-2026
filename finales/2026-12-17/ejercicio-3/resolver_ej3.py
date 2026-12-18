"""Resolucion Ejercicio 3 - Final 2026-12-17.

Reutiliza los modulos de la catedra en Python:
- 2do-parcial/05-aproximacion-funciones/polinomio-interpolante/python/polinomio_interpolante.py
- 2do-parcial/05-aproximacion-funciones/minimos-cuadrados/python/minimos_cuadrados.py
"""

from __future__ import annotations

import sys
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np
from scipy.interpolate import BarycentricInterpolator

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "2do-parcial/05-aproximacion-funciones/polinomio-interpolante/python"))
sys.path.insert(0, str(ROOT / "2do-parcial/05-aproximacion-funciones/minimos-cuadrados/python"))

from minimos_cuadrados import analyze_degrees, fit_least_squares  # noqa: E402
from polinomio_interpolante import eval_poly, fit_interpolating_polynomial  # noqa: E402


def main() -> None:
    out_dir = Path(__file__).resolve().parent

    x = np.array([-2.0, -1.5, -1.0, -0.5, 0.0, 0.5, 1.0, 1.5, 2.0], dtype=np.float64)
    y = np.array([-27.0, -13.78125, 0.0, 7.03125, 4.5, -5.90625, -18.0, -21.09375, 0.0], dtype=np.float64)
    y2 = np.array([-26.965, -13.080, -0.224, 7.726, 4.441, -6.545, -17.404, -20.273, -0.637], dtype=np.float64)

    # Inciso 1: Polinomio interpolante
    res_int = fit_interpolating_polynomial(x, y)
    assert np.allclose(res_int.coeffs, res_int.coeffs_ref, rtol=1e-10, atol=1e-12)
    bary = BarycentricInterpolator(x, y)
    x_grid = np.linspace(-2.0, 2.0, 500)
    assert np.allclose(eval_poly(res_int.coeffs, x_grid), bary(x_grid), rtol=1e-10, atol=1e-12)

    print("=== INCISO 1: Polinomio Interpolante ===")
    print(f"Grado maximo teorico: {res_int.degree}, cond(V): {res_int.cond_vandermonde:.4e}")
    for i, c in enumerate(res_int.coeffs):
        print(f"  a_{i} = {c:.8f}  (4 dec: {c:.4f})")

    # Inciso 2 y 3: Minimos Cuadrados
    print("\n=== INCISO 2 y 3: Minimos Cuadrados ===")
    ls_all = analyze_degrees(x, y2, max_degree=6)
    for r in ls_all:
        assert np.allclose(r.coeffs, r.coeffs_ref, rtol=1e-10, atol=1e-10)
        print(
            f"  Grado {r.degree}: SSE={r.sse:.6f}, RMS={r.rms:.6f}, "
            f"sigma^2={r.variance:.6f}, cond(A)={r.cond_normal:.3e}"
        )

    res_mc = fit_least_squares(x, y2, degree=4)
    print("\nPolinomio elegido (grado 4):")
    for i, c in enumerate(res_mc.coeffs):
        print(f"  a_{i} = {c:.8f}  (4 dec: {c:.4f})")
    print(f"  SSE = {res_mc.sse:.6f}")
    print(f"  RMS = {res_mc.rms:.6f}")
    print(f"  sigma^2 = {res_mc.variance:.6f}, sigma = {np.sqrt(res_mc.variance):.6f}")

    # Inciso 4: Evaluacion en x = 0.3 y x = 6
    print("\n=== INCISO 4: Evaluacion en x = 0.3 y x = 6 ===")
    for xv in [0.3, 6.0]:
        yi = float(eval_poly(res_int.coeffs, xv))
        ym = float(eval_poly(res_mc.coeffs, xv))
        print(f"  x = {xv}: P_interp = {yi:.6f} | P_mc = {ym:.6f}")

    # Graficos
    y_int_grid = eval_poly(res_int.coeffs, x_grid)
    y_mc_grid = eval_poly(res_mc.coeffs, x_grid)

    # Grafico 1: Interpolacion
    fig1, ax1 = plt.subplots(figsize=(8, 5))
    ax1.scatter(x, y, color="black", zorder=5, label="Puntos originales (x, y)")
    ax1.plot(x_grid, y_int_grid, color="tab:blue", linewidth=2, label="Polinomio interpolante (500 pts)")
    ax1.set_title("Inciso 1: Polinomio Interpolante")
    ax1.set_xlabel("x")
    ax1.set_ylabel("y")
    ax1.grid(True, alpha=0.3)
    ax1.legend()
    fig1.tight_layout()
    fig1.savefig(out_dir / "grafico_1_interpolacion.png", dpi=150)
    plt.close(fig1)

    # Grafico 2: Minimos Cuadrados
    fig2, ax2 = plt.subplots(figsize=(8, 5))
    ax2.scatter(x, y2, color="black", zorder=5, label="Mediciones en obra (x, y2)")
    ax2.plot(x_grid, y_mc_grid, color="tab:red", linewidth=2, label="Ajuste Minimos Cuadrados grado 4 (500 pts)")
    ax2.set_title("Inciso 3: Ajuste por Minimos Cuadrados (Grado 4)")
    ax2.set_xlabel("x")
    ax2.set_ylabel("y")
    ax2.grid(True, alpha=0.3)
    ax2.legend()
    fig2.tight_layout()
    fig2.savefig(out_dir / "grafico_3_minimos_cuadrados.png", dpi=150)
    plt.close(fig2)

    # Grafico combinado (por si la plataforma admite un solo archivo)
    fig3, (ax_l, ax_r) = plt.subplots(1, 2, figsize=(13, 5))
    ax_l.scatter(x, y, color="black", zorder=5, label="Puntos originales")
    ax_l.plot(x_grid, y_int_grid, color="tab:blue", linewidth=2, label="Polinomio interpolante (500 pts)")
    ax_l.set_title("Inciso 1: Polinomio Interpolante")
    ax_l.set_xlabel("x")
    ax_l.set_ylabel("y")
    ax_l.grid(True, alpha=0.3)
    ax_l.legend()

    ax_r.scatter(x, y2, color="black", zorder=5, label="Mediciones en obra")
    ax_r.plot(x_grid, y_mc_grid, color="tab:red", linewidth=2, label="Minimos Cuadrados grado 4 (500 pts)")
    ax_r.set_title("Inciso 3: Ajuste por Minimos Cuadrados")
    ax_r.set_xlabel("x")
    ax_r.set_ylabel("y")
    ax_r.grid(True, alpha=0.3)
    ax_r.legend()

    fig3.tight_layout()
    fig3.savefig(out_dir / "grafico_comparacion.png", dpi=150)
    plt.close(fig3)


if __name__ == "__main__":
    main()
