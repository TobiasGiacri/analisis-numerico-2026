"""Resolución del Parcial 2 - Ejercicio 3 (Bisección) en Python."""

from __future__ import annotations

import math
import sys
from pathlib import Path

import numpy as np
from scipy.optimize import brentq

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
from biseccion import biseccion, graficar_funcion, validate_bolzano


def f_scalar(x: float) -> float:
    return math.log(x * x + 1.0) - math.exp(x / 2.0) * math.cos(math.pi * x)


def f_vec(x: np.ndarray) -> np.ndarray:
    return np.log(x**2 + 1.0) - np.exp(x / 2.0) * np.cos(np.pi * x)


def main() -> None:
    out_dir = Path(__file__).resolve().parent

    # 1. Gráfico en [-5, 6]
    graficar_funcion(
        f_vec,
        -5.0,
        6.0,
        out_dir / "grafico_[-5_6].png",
        title=r"$f(x) = \ln(x^2 + 1) - e^{x/2}\cos(\pi x)$ en $[-5, 6]$",
        highlight_interval=(0.0, 1.0),
    )

    # Verificación de Bolzano en [0, 1]
    ok, fa, fb = validate_bolzano(f_scalar, 0.0, 1.0)
    print(f"Bolzano en [0, 1]: ok={ok}, f(0)={fa:.6f}, f(1)={fb:.6f}")

    # 2. Bisección con criterio |f(x_i)| < 1e-5
    res_f = biseccion(f_scalar, 0.0, 1.0, tol=1e-5, criterio="f", max_iter=100)
    print("\n--- Bisección con criterio |f(m_i)| < 1e-5 en [0, 1] ---")
    print(f"{'i':>3} | {'a_i':>12} | {'b_i':>12} | {'m_i':>12} | {'f(m_i)':>13} | {'cota_x':>12}")
    print("-" * 78)
    for s in res_f.history:
        print(
            f"{s.iteration:3d} | {s.a:12.8f} | {s.b:12.8f} | "
            f"{s.m:12.8f} | {s.fm:13.6e} | {s.err_x_bound:12.6e}"
        )

    print(
        f"\nResultado (criterio |f(m_i)| < 1e-5): "
        f"raiz={res_f.root:.8f}, iteraciones={res_f.iterations}, "
        f"|f(m)|={res_f.err_y:.6e}, cota_x=(b-a)/2^n={res_f.err_x_bound:.6e}"
    )

    # Zoom en [0, 2] marcando la raíz hallada
    graficar_funcion(
        f_vec,
        0.0,
        2.0,
        out_dir / "grafico_zoom_[0_2].png",
        title=r"Zoom en $[0, 2]$ — Primera raíz para $x > 0$",
        highlight_interval=(0.0, 1.0),
        root_marker=(res_f.root, res_f.f_root),
    )

    # Comparación con criterio en x: (b-a)/2^n <= 1e-5
    res_x = biseccion(f_scalar, 0.0, 1.0, tol=1e-5, criterio="x", max_iter=100)
    print(
        f"Comparación (criterio cota_x <= 1e-5): "
        f"raiz={res_x.root:.8f}, iteraciones={res_x.iterations}, "
        f"|f(m)|={res_x.err_y:.6e}, cota_x={res_x.err_x_bound:.6e}"
    )

    # Referencia SciPy brentq
    ref_root = brentq(f_scalar, 0.0, 1.0, xtol=1e-15, rtol=1e-15)
    print(f"Referencia SciPy (brentq): raiz={ref_root:.12f}, error_real_f={abs(res_f.root - ref_root):.6e}")


if __name__ == "__main__":
    main()
