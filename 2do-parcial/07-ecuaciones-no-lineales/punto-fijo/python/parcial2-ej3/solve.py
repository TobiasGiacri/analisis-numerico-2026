"""Resolución del Parcial 2 - Ejercicio 3 (incisos 3 y 4: Punto Fijo Sistemático) en Python."""

from __future__ import annotations

import math
import sys
from pathlib import Path

import numpy as np
from scipy.optimize import brentq

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
from punto_fijo import (
    estimate_systematic_lambda,
    graficar_cobweb,
    punto_fijo_sistematico,
)


def f_scalar(x: float) -> float:
    return math.log(x * x + 1.0) - math.exp(x / 2.0) * math.cos(math.pi * x)


def df_scalar(x: float) -> float:
    return (2.0 * x) / (x * x + 1.0) + math.exp(x / 2.0) * (
        math.pi * math.sin(math.pi * x) - 0.5 * math.cos(math.pi * x)
    )


def main() -> None:
    out_dir = Path(__file__).resolve().parent
    a, b = 0.0, 1.0
    x0 = 0.5

    lam, df_min, df_max = estimate_systematic_lambda(df_scalar, a, b)
    print(f"En [{a}, {b}]: f'(x)_min = {df_min:.6f}, f'(x)_max = {df_max:.6f}")
    print(f"lambda = 1 / f'(x)_max = {lam:.8f}")

    xs_check = np.linspace(a, b, 1000)
    gp_vals = np.array([1.0 - lam * df_scalar(float(x)) for x in xs_check])
    print(f"Rango de g'(x) en [{a}, {b}]: [{np.min(gp_vals):.6f}, {np.max(gp_vals):.6f}]")

    res = punto_fijo_sistematico(
        f=f_scalar,
        df=df_scalar,
        x0=x0,
        a=a,
        b=b,
        tol=1e-5,
        criterio="dx",
        max_iter=100,
        lam=lam,
    )

    print(f"\n--- Punto Fijo Sistemático (x0={x0}, tol=1e-5 en |x_i - x_{{i-1}}|) ---")
    print(f"{'i':>3} | {'x_{i-1}':>12} | {'x_i':>12} | {'|x_i - x_{i-1}|':>15} | {'|f(x_i)|':>13}")
    print("-" * 68)
    for s in res.history:
        print(
            f"{s.iteration:3d} | {s.x_prev:12.8f} | {s.x_curr:12.8f} | "
            f"{s.dx:15.6e} | {abs(s.fx):13.6e}"
        )

    ref_root = brentq(f_scalar, a, b, xtol=1e-15, rtol=1e-15)
    print(
        f"\nResultado: raiz={res.root:.8f}, iteraciones={res.iterations}, "
        f"|x_i - x_{{i-1}}|={res.dx:.6e}, |f(x_i)|={abs(res.fx):.6e}"
    )
    print(f"Referencia SciPy (brentq): {ref_root:.12f}, error_real_x={abs(res.root - ref_root):.6e}")

    def g_vec(x: np.ndarray) -> np.ndarray:
        fx = np.log(x**2 + 1.0) - np.exp(x / 2.0) * np.cos(np.pi * x)
        return x - lam * fx

    graficar_cobweb(
        g_vec=g_vec,
        history=res.history,
        x_min=0.0,
        x_max=1.0,
        output_path=out_dir / "grafico_cobweb.png",
        title=rf"Punto Fijo Sistemático ($\lambda={lam:.4f}$, $x_0={x0}$)",
    )


if __name__ == "__main__":
    main()
