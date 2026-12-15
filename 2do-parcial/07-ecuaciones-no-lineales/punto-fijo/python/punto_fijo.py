"""Parameterized Fixed-Point and Systematic Fixed-Point methods (UNMdP - Análisis Numérico).

Supports:
- Standard Fixed-Point: x_{i} = g(x_{i-1})
- Systematic Fixed-Point: g(x) = x - lambda * f(x), with lambda = 1 / f'(x)_max (or user-supplied)
- Configurable x0, tol, max_iter, dtype (float32 / float64), and stopping criteria:
  - "dx": |x_i - x_{i-1}| < tol
  - "f":  |f(x_i)| < tol
- Cobweb plot showing y = g(x), y = x, and iteration steps.
"""

from __future__ import annotations

from dataclasses import dataclass
from pathlib import Path
from typing import Callable

import matplotlib.pyplot as plt
import numpy as np


@dataclass
class FixedPointStep:
    iteration: int
    x_prev: float
    x_curr: float
    dx: float
    fx: float | None


@dataclass
class FixedPointResult:
    root: float
    iterations: int
    dx: float
    fx: float | None
    converged: bool
    lam: float | None
    history: list[FixedPointStep]


def estimate_systematic_lambda(
    df: Callable[[float], float],
    a: float,
    b: float,
    num_samples: int = 1000,
) -> tuple[float, float, float]:
    """Compute lambda = 1 / f'(x)_max (preserving sign of f') on [a, b].

    Returns (lam, df_min, df_max_abs_signed).
    """
    xs = np.linspace(a, b, num_samples)
    vals = np.array([float(df(float(x))) for x in xs])
    idx_max = int(np.argmax(np.abs(vals)))
    df_ext = float(vals[idx_max])
    if df_ext == 0.0:
        raise ValueError("f'(x) is identically zero on the interval.")
    return 1.0 / df_ext, float(np.min(vals)), float(np.max(vals))


def punto_fijo(
    g: Callable[[float], float],
    x0: float,
    tol: float = 1e-5,
    criterio: str = "dx",
    max_iter: int = 100,
    f: Callable[[float], float] | None = None,
    dtype: type = np.float64,
    lam: float | None = None,
) -> FixedPointResult:
    """Run Fixed-Point iteration x_i = g(x_{i-1}).
    criterio: "dx" (|x_i-x_{i-1}|<tol), "f" (|f(x_i)|<tol), "dual" (ambos<tol), "df" (|f(x_i)-f(x_{i-1})|<tol).
    """
    x_prev = dtype(x0)
    fx_prev = float(f(float(x_prev))) if f is not None else None
    history: list[FixedPointStep] = []
    converged = False

    for i in range(1, max_iter + 1):
        x_curr = dtype(g(float(x_prev)))
        dx = abs(float(x_curr - x_prev))
        fx = float(f(float(x_curr))) if f is not None else None

        history.append(
            FixedPointStep(
                iteration=i,
                x_prev=float(x_prev),
                x_curr=float(x_curr),
                dx=dx,
                fx=fx,
            )
        )

        if criterio == "dx" and dx < tol:
            converged = True
            break
        if criterio == "f" and fx is not None and abs(fx) < tol:
            converged = True
            break
        if criterio == "dual" and fx is not None and dx < tol and abs(fx) < tol:
            converged = True
            break
        if criterio == "df" and fx is not None and fx_prev is not None and abs(fx - fx_prev) < tol:
            converged = True
            break

        x_prev = x_curr
        fx_prev = fx

    last = history[-1]
    return FixedPointResult(
        root=last.x_curr,
        iterations=len(history),
        dx=last.dx,
        fx=last.fx,
        converged=converged,
        lam=lam,
        history=history,
    )


def punto_fijo_sistematico(
    f: Callable[[float], float],
    df: Callable[[float], float],
    x0: float,
    a: float,
    b: float,
    tol: float = 1e-5,
    criterio: str = "dx",
    max_iter: int = 100,
    lam: float | None = None,
    dtype: type = np.float64,
    num_samples: int = 1000,
) -> FixedPointResult:
    """Run Systematic Fixed-Point with g(x) = x - lambda * f(x)."""
    if lam is None:
        lam, _, _ = estimate_systematic_lambda(df, a, b, num_samples=num_samples)

    def g(x: float) -> float:
        return x - lam * float(f(x))

    return punto_fijo(
        g=g,
        x0=x0,
        tol=tol,
        criterio=criterio,
        max_iter=max_iter,
        f=f,
        dtype=dtype,
        lam=lam,
    )


def graficar_cobweb(
    g_vec: Callable[[np.ndarray], np.ndarray],
    history: list[FixedPointStep],
    x_min: float,
    x_max: float,
    output_path: Path,
    title: str = "Punto Fijo — Diagrama Cobweb",
) -> None:
    """Plot y = g(x), y = x, and the cobweb iteration path."""
    xs = np.linspace(x_min, x_max, 500)
    ys = g_vec(xs)

    fig, ax = plt.subplots(figsize=(8, 6))
    ax.plot(xs, ys, label="y = g(x)", linewidth=2.0)
    ax.plot(xs, xs, label="y = x", linestyle="--", color="black", linewidth=1.2)

    # Cobweb path
    if history:
        x0 = history[0].x_prev
        path_x = [x0]
        path_y = [x0]
        for step in history[:12]:  # plot first 12 steps cleanly
            path_x.extend([step.x_prev, step.x_curr])
            path_y.extend([step.x_curr, step.x_curr])
        ax.plot(path_x, path_y, color="tab:red", linewidth=1.2, alpha=0.85, label="Iteraciones")
        ax.scatter([x0], [x0], color="tab:green", zorder=5, label=f"x0 = {x0}")
        last_x = history[-1].x_curr
        ax.scatter([last_x], [last_x], color="tab:red", zorder=6, label=f"Raíz ≈ {last_x:.6f}")

    ax.set_xlim(x_min, x_max)
    ax.set_title(title)
    ax.set_xlabel("x")
    ax.set_ylabel("y")
    ax.grid(True, alpha=0.3)
    ax.legend()
    fig.tight_layout()
    output_path.parent.mkdir(parents=True, exist_ok=True)
    fig.savefig(output_path, dpi=150)
    plt.close(fig)
