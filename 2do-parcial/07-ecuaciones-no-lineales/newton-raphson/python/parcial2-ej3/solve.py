"""Resolución del Parcial 2 - Ejercicio 3 (inciso 3 con Newton-Raphson) en Python."""

from __future__ import annotations

import math
import sys
from pathlib import Path

import numpy as np
from scipy.optimize import brentq

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
from newton_raphson import graficar_tangentes, newton_raphson


def f_scalar(x: float) -> float:
    return math.log(x * x + 1.0) - math.exp(x / 2.0) * math.cos(math.pi * x)


def df_scalar(x: float) -> float:
    return (2.0 * x) / (x * x + 1.0) + math.exp(x / 2.0) * (
        math.pi * math.sin(math.pi * x) - 0.5 * math.cos(math.pi * x)
    )


def f_vec(x: np.ndarray) -> np.ndarray:
    return np.log(x**2 + 1.0) - np.exp(x / 2.0) * np.cos(np.pi * x)


def main() -> None:
    out_dir = Path(__file__).resolve().parent
    x0 = 0.5

    res = newton_raphson(
        f=f_scalar,
        df=df_scalar,
        x0=x0,
        tol=1e-5,
        criterio="dx",
        max_iter=100,
    )

    print(f"--- Newton-Raphson (x0={x0}, tol=1e-5 en |x_i - x_{{i-1}}|) ---")
    print(f"{'i':>3} | {'x_{i-1}':>12} | {'x_i':>12} | {'|x_i - x_{i-1}|':>15} | {'|f(x_i)|':>13}")
    print("-" * 68)
    for s in res.history:
        print(
            f"{s.iteration:3d} | {s.x_prev:12.8f} | {s.x_curr:12.8f} | "
            f"{s.dx:15.6e} | {abs(s.fx_curr):13.6e}"
        )

    ref_root = brentq(f_scalar, 0.0, 1.0, xtol=1e-15, rtol=1e-15)
    print(
        f"\nResultado: raiz={res.root:.8f}, iteraciones={res.iterations}, "
        f"|x_i - x_{{i-1}}|={res.dx:.6e}, |f(x_i)|={abs(res.fx):.6e}"
    )
    print(f"Referencia SciPy (brentq): {ref_root:.12f}, error_real_x={abs(res.root - ref_root):.6e}")

    graficar_tangentes(
        f_vec=f_vec,
        history=res.history,
        x_min=0.35,
        x_max=0.60,
        output_path=out_dir / "grafico_tangentes.png",
        title=rf"Newton-Raphson ($x_0={x0}$)",
    )


if __name__ == "__main__":
    main()
