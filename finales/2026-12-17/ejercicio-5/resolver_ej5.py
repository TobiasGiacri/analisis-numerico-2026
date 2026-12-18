"""Resolucion numerica del Ejercicio 5 - Final 2026-12-17 (Sistema de EDO - PVI)."""

from __future__ import annotations

import sys
from pathlib import Path

import numpy as np
from scipy.integrate import solve_ivp
from scipy.linalg import expm

REPO_ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(REPO_ROOT / "1er-parcial" / "02-edo-pvi" / "sistemas-edo" / "python"))

from sistemas_edo import solve_sistema_edo  # noqa: E402

# Constantes del sistema
M1 = 196.0
M2 = 252.0
K1 = 148.0
K2 = 50.0
K3 = 132.0
C = 140.0

Y0 = np.array([1.5, 0.0, -2.8, 0.0], dtype=np.float64)

# Matriz del sistema lineal autonomo (para analisis de estabilidad y solucion exacta)
A = np.array(
    [
        [0.0, 1.0, 0.0, 0.0],
        [-(K1 + K2) / M1, -C / M1, K2 / M1, C / M1],
        [0.0, 0.0, 0.0, 1.0],
        [K2 / M2, C / M2, -(K2 + K3) / M2, -C / M2],
    ],
    dtype=np.float64,
)


def f_no_forzado(t: float, y: np.ndarray) -> np.ndarray:
    x1, v1, x2, v2 = y
    a1 = (-K1 * x1 + K2 * (x2 - x1) - C * (v1 - v2)) / M1
    a2 = (-K3 * x2 - K2 * (x2 - x1) - C * (v2 - v1)) / M2
    return np.array([v1, a1, v2, a2], dtype=np.float64)


def f_forzado(t: float, y: np.ndarray) -> np.ndarray:
    x1, v1, x2, v2 = y
    a1 = (120.0 * np.cos(1.3 * t) - K1 * x1 + K2 * (x2 - x1) - C * (v1 - v2)) / M1
    a2 = (-K3 * x2 - K2 * (x2 - x1) - C * (v2 - v1)) / M2
    return np.array([v1, a1, v2, a2], dtype=np.float64)


def main() -> None:
    eigs = np.linalg.eigvals(A)
    print("Autovalores de A:")
    for lam in eigs:
        print(f"  {lam.real:+.6f} {lam.imag:+.6f}j  (|lam| = {abs(lam):.6f})")

    # b) 12 valores en [0, 11] -> h = 1.0 con RK4 (y comparacion contra otros metodos)
    res_b_rk4 = solve_sistema_edo(f_no_forzado, 0.0, Y0, xf=11.0, h=1.0, metodo="rk4")
    res_b_es = solve_sistema_edo(f_no_forzado, 0.0, Y0, xf=11.0, h=1.0, metodo="euler_simple")
    res_b_em = solve_sistema_edo(f_no_forzado, 0.0, Y0, xf=11.0, h=1.0, metodo="euler_modificado")

    y_exact_b = np.array([expm(A * t) @ Y0 for t in res_b_rk4.x])
    print("\nError maximo en [0, 11] con h = 1.0 respecto a solucion exacta (expm):")
    print(f"  Euler Simple     : {np.max(np.abs(res_b_es.y[:, [0, 2]] - y_exact_b[:, [0, 2]])):.6e}")
    print(f"  Euler Modificado : {np.max(np.abs(res_b_em.y[:, [0, 2]] - y_exact_b[:, [0, 2]])):.6e}")
    print(f"  RK4              : {np.max(np.abs(res_b_rk4.y[:, [0, 2]] - y_exact_b[:, [0, 2]])):.6e}")

    print("\nb) Tabla de 12 valores en [0, 11] con RK4 (h = 1.0):")
    print("   t |       x1(t) |       x2(t)")
    for t, y in zip(res_b_rk4.x, res_b_rk4.y):
        print(f"  {t:2.0f} | {y[0]:11.6f} | {y[2]:11.6f}")

    # c) h adecuado = 0.05 con RK4
    h_c = 0.05
    res_c = solve_sistema_edo(f_no_forzado, 0.0, Y0, xf=11.0, h=h_c, metodo="rk4")
    t_eval_c = [2.5, 8.25, 10.75]
    ref_c = solve_ivp(
        lambda t, y: f_no_forzado(t, np.asarray(y)),
        (0.0, 11.0),
        Y0,
        method="DOP853",
        t_eval=t_eval_c,
        rtol=1e-12,
        atol=1e-14,
    )

    print(f"\nc) Valores con RK4 (h = {h_c}) y validacion DOP853:")
    for k, tv in enumerate(t_eval_c):
        idx = int(round(tv / h_c))
        assert abs(res_c.x[idx] - tv) < 1e-12
        x1_c, x2_c = res_c.y[idx, 0], res_c.y[idx, 2]
        x1_ref, x2_ref = ref_c.y[0, k], ref_c.y[2, k]
        assert abs(x1_c - x1_ref) < 1e-6 and abs(x2_c - x2_ref) < 1e-6
        print(
            f"  t = {tv:5.2f} -> x1 = {x1_c:11.6f} (err={abs(x1_c - x1_ref):.2e}), "
            f"x2 = {x2_c:11.6f} (err={abs(x2_c - x2_ref):.2e})"
        )

    # d) Sistema forzado con RK4 (h = 0.05) y validacion DOP853
    res_d = solve_sistema_edo(f_forzado, 0.0, Y0, xf=11.0, h=h_c, metodo="rk4")
    ref_d = solve_ivp(
        lambda t, y: f_forzado(t, np.asarray(y)),
        (0.0, 11.0),
        Y0,
        method="DOP853",
        t_eval=[5.0, 10.0],
        rtol=1e-12,
        atol=1e-14,
    )

    print("\nd) Comparacion en t = 5 y t = 10 (b: RK4 h=1, c: RK4 h=0.05, d: Forzado RK4 h=0.05):")
    for k, tv in enumerate([5.0, 10.0]):
        ib = int(round(tv / 1.0))
        ic = int(round(tv / h_c))
        assert abs(res_b_rk4.x[ib] - tv) < 1e-12
        assert abs(res_c.x[ic] - tv) < 1e-12
        assert abs(res_d.x[ic] - tv) < 1e-12

        x1_b, x2_b = res_b_rk4.y[ib, 0], res_b_rk4.y[ib, 2]
        x1_c, x2_c = res_c.y[ic, 0], res_c.y[ic, 2]
        x1_d, x2_d = res_d.y[ic, 0], res_d.y[ic, 2]

        assert abs(x1_d - ref_d.y[0, k]) < 1e-6 and abs(x2_d - ref_d.y[2, k]) < 1e-6

        print(f"\n  t = {tv:.0f}:")
        print(f"    b) x1 = {x1_b:11.6f}, x2 = {x2_b:11.6f}")
        print(f"    c) x1 = {x1_c:11.6f}, x2 = {x2_c:11.6f}")
        print(f"    d) x1 = {x1_d:11.6f}, x2 = {x2_d:11.6f}")
        print(f"    |b - c|: dx1 = {abs(x1_b - x1_c):.6f}, dx2 = {abs(x2_b - x2_c):.6f}")
        print(f"    |b - d|: dx1 = {abs(x1_b - x1_d):.6f}, dx2 = {abs(x2_b - x2_d):.6f}")
        print(f"    |c - d|: dx1 = {abs(x1_c - x1_d):.6f}, dx2 = {abs(x2_c - x2_d):.6f}")


if __name__ == "__main__":
    main()
