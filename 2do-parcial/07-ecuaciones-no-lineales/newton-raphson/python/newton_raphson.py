"""Parameterized Newton-Raphson method (UNMdP - Análisis Numérico).

Supports:
- Configurable x0, tol, max_iter, dtype (float32 / float64)
- Stopping criteria:
  - "dx": |x_i - x_{i-1}| < tol
  - "f":  |f(x_i)| < tol
- Tangent-line visualization on [x_min, x_max].
"""

from __future__ import annotations

from dataclasses import dataclass
from pathlib import Path
from typing import Callable

import matplotlib.pyplot as plt
import numpy as np


@dataclass
class NewtonStep:
    iteration: int
    x_prev: float
    x_curr: float
    dx: float
    fx_prev: float
    dfx_prev: float
    fx_curr: float


@dataclass
class NewtonResult:
    root: float
    iterations: int
    dx: float
    fx: float
    converged: bool
    history: list[NewtonStep]


def check_fourier_bracket(
    f: Callable[[float], float],
    df: Callable[[float], float],
    x0: float,
    a: float,
    b: float,
) -> tuple[bool, bool]:
    """Check Bolzano f(a)*f(b) < 0 and tangent step |f(x0)/f'(x0)| <= (b - a) (NewtonRaphson.f90)."""
    bolzano_ok = float(f(a)) * float(f(b)) < 0.0
    df0 = float(df(x0))
    step_ok = df0 != 0.0 and abs(float(f(x0)) / df0) <= abs(b - a)
    return bolzano_ok, step_ok


def newton_raphson(
    f: Callable[[float], float],
    df: Callable[[float], float],
    x0: float,
    tol: float = 1e-5,
    criterio: str = "dx",
    max_iter: int = 100,
    dtype: type = np.float64,
) -> NewtonResult:
    """Run Newton-Raphson iteration x_i = x_{i-1} - f(x_{i-1}) / f'(x_{i-1})."""
    x_prev = dtype(x0)
    history: list[NewtonStep] = []
    converged = False

    for i in range(1, max_iter + 1):
        fx_prev = float(f(float(x_prev)))
        dfx_prev = float(df(float(x_prev)))
        if dfx_prev == 0.0:
            raise ZeroDivisionError(f"f'(x) = 0 at iteration {i}, x = {x_prev}")

        x_curr = dtype(float(x_prev) - fx_prev / dfx_prev)
        dx = abs(float(x_curr - x_prev))
        fx_curr = float(f(float(x_curr)))

        history.append(
            NewtonStep(
                iteration=i,
                x_prev=float(x_prev),
                x_curr=float(x_curr),
                dx=dx,
                fx_prev=fx_prev,
                dfx_prev=dfx_prev,
                fx_curr=fx_curr,
            )
        )

        if criterio == "dx" and dx < tol:
            converged = True
            break
        if criterio == "f" and abs(fx_curr) < tol:
            converged = True
            break

        x_prev = x_curr

    last = history[-1]
    return NewtonResult(
        root=last.x_curr,
        iterations=len(history),
        dx=last.dx,
        fx=last.fx_curr,
        converged=converged,
        history=history,
    )


def graficar_tangentes(
    f_vec: Callable[[np.ndarray], np.ndarray],
    history: list[NewtonStep],
    x_min: float,
    x_max: float,
    output_path: Path,
    title: str = "Newton-Raphson — Rectas Tangentes",
) -> None:
    """Plot f(x) and the first tangent lines from Newton-Raphson iterations."""
    xs = np.linspace(x_min, x_max, 500)
    ys = f_vec(xs)

    fig, ax = plt.subplots(figsize=(8, 5))
    ax.plot(xs, ys, label="f(x)", linewidth=2.0)
    ax.axhline(0.0, color="black", linewidth=0.9, linestyle="--")

    colors = ["tab:orange", "tab:green", "tab:purple"]
    for idx, step in enumerate(history[:3]):
        c = colors[idx % len(colors)]
        # Tangent line from (x_prev, f(x_prev)) to (x_curr, 0)
        ax.plot(
            [step.x_prev, step.x_prev],
            [0.0, step.fx_prev],
            linestyle=":",
            color=c,
            linewidth=1.0,
        )
        ax.plot(
            [step.x_prev, step.x_curr],
            [step.fx_prev, 0.0],
            color=c,
            linewidth=1.4,
            label=f"Tangente iter {step.iteration}: x_{step.iteration}={step.x_curr:.5f}",
        )
        ax.scatter([step.x_prev], [step.fx_prev], color=c, zorder=5)

    if history:
        rx = history[-1].x_curr
        ax.scatter([rx], [0.0], color="tab:red", zorder=6, label=f"Raíz ≈ {rx:.6f}")

    ax.set_xlim(x_min, x_max)
    ax.set_title(title)
    ax.set_xlabel("x")
    ax.set_ylabel("f(x)")
    ax.grid(True, alpha=0.3)
    ax.legend()
    fig.tight_layout()
    output_path.parent.mkdir(parents=True, exist_ok=True)
    fig.savefig(output_path, dpi=150)
    plt.close(fig)
