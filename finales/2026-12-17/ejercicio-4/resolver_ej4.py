"""Resolucion Ejercicio 4 - Final 2026-12-17.

Reutiliza biseccion.py y trapecios.py del repositorio y valida contra scipy.
"""

from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

import numpy as np
from scipy.integrate import quad, trapezoid
from scipy.optimize import brentq

ROOT = Path(__file__).resolve().parents[3]


def load_module(name: str, rel_path: str):
    path = ROOT / rel_path
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    assert spec is not None and spec.loader is not None
    sys.modules[name] = module
    spec.loader.exec_module(module)
    return module


bis_mod = load_module("biseccion", "2do-parcial/07-ecuaciones-no-lineales/biseccion/python/biseccion.py")
trap_mod = load_module("trapecios", "2do-parcial/06-integracion-numerica/trapecios/python/trapecios.py")


def Qe(t: float) -> float:
    return float(8.0 * np.exp(-((t / 4.0) ** 2)))


def Qs(t: float) -> float:
    return float(t)


def q(t: float) -> float:
    return Qe(t) - Qs(t)


def dq(t: float) -> float:
    return float(-t * np.exp(-((t / 4.0) ** 2)) - 1.0)


def main() -> None:
    print("=== INCISO (a) y (b): ECUACION NO LINEAL q(t) = 0 en [0, 8] ===")
    print(f"q(0) = {q(0.0):.6f}, q(8) = {q(8.0):.6f}")
    print(f"q'(0) = {dq(0.0):.6f}, q'(8) = {dq(8.0):.6f}")

    # Biseccion con criterio de error prospectivo en x: (b0 - a0) / 2^n <= tol < 0.05
    res_bis = bis_mod.biseccion(q, a=0.0, b=8.0, tol=0.05, criterio="x", max_iter=100)
    t_exact = brentq(q, 0.0, 8.0, xtol=1e-14)
    err_real = abs(t_exact - res_bis.root)

    print(f"Iteraciones Biseccion: {res_bis.iterations}")
    print(f"t_max (Biseccion) = {res_bis.root:.8f} min")
    print(f"q(t_max)          = {res_bis.f_root:.8e}")
    print(f"Cota error |t - t_n| <= (8 - 0)/2^{res_bis.iterations} = {res_bis.err_x_bound:.8f} min")
    print(f"t_exact (brentq)  = {t_exact:.12f} min")
    print(f"Error real        = {err_real:.8f} min (< 0.05: {err_real < 0.05})")
    print("\nTabla de iteraciones de Biseccion:")
    for st in res_bis.history:
        print(
            f"  i={st.iteration:2d}: a={st.a:.6f}, b={st.b:.6f}, m={st.m:.6f}, "
            f"q(m)={st.fm:+.6f}, cota={st.err_x_bound:.6f}"
        )

    print("\n=== INCISO (c): TRAPECIOS COMPUESTO EN [0, t_max] ===")
    t_max = res_bis.root
    M = 1.0  # cota dada: max_{[0,8]} |q''(t)| <= 1
    V0 = 30.0

    integral_ref_tmax, _ = quad(q, 0.0, t_max)
    V_ref_tmax = V0 + integral_ref_tmax
    integral_ref_8, _ = quad(q, 0.0, 8.0)
    V_ref_8 = V0 + integral_ref_8
    print(f"Referencia exacta (quad): I([0, t_max]) = {integral_ref_tmax:.8f}, V(t_max) = {V_ref_tmax:.8f} L")
    print(f"Referencia exacta (quad): V(8) = {V_ref_8:.6f} L (enunciado: ~26.23 L)")

    for n in (2, 4, 8):
        res_t = trap_mod.trapecios_funcion(q, 0.0, t_max, n=n)
        ref_trap = float(trapezoid(res_t.y, res_t.x))
        assert np.isclose(res_t.value, ref_trap, rtol=1e-12, atol=1e-12)

        h = res_t.h
        assert h is not None
        err_bound = ((t_max - 0.0) * (h**2) / 12.0) * M
        V_approx = V0 + res_t.value
        V_min = V_approx - err_bound
        V_max = V_approx + err_bound
        err_real_int = abs(integral_ref_tmax - res_t.value)

        print(f"\n--- n = {n} subintervalos (h = {h:.8f}) ---")
        print(f"  Nodos t: {[round(float(xi), 6) for xi in res_t.x]}")
        print(f"  Valores q(t): {[round(float(yi), 6) for yi in res_t.y]}")
        print(f"  I_trap = {res_t.value:.8f} L (scipy.trapezoid = {ref_trap:.8f} L)")
        print(f"  V_approx(t_max) = 30 + I_trap = {V_approx:.8f} L")
        print(f"  Cota error |E_T| <= (t_max * h^2 / 12) * 1 = {err_bound:.8f} L")
        print(f"  Intervalo garantizado V(t_max) in [{V_min:.6f}, {V_max:.6f}] L")
        print(f"  Error real de integracion = {err_real_int:.8f} L (<= cota: {err_real_int <= err_bound})")
        print(f"  Garantiza V(t_max) >= 46 L (V_min >= 46)? {V_min >= 46.0}")


if __name__ == "__main__":
    main()
