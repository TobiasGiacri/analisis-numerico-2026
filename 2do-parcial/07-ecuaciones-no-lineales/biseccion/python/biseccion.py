"""Parameterized Bisection method and plotting utilities (UNMdP - Análisis Numérico).

Supports:
- Configurable interval [a, b], tolerance, max_iter, and precision (float32 / float64).
- Stopping criteria:
  - "f": |f(m_i)| < tol (residual criterion)
  - "x": (b0 - a0) / 2**i <= tol (prospective x-error bound, as in Clase 12)
- Plotting over [x_min, x_max] with optional zoom and root markers.
"""

from __future__ import annotations

from dataclasses import dataclass
from pathlib import Path
from typing import Callable

import matplotlib.pyplot as plt
import numpy as np


@dataclass
class BisectionStep:
    iteration: int
    a: float
    b: float
    m: float
    fm: float
    err_x_bound: float


@dataclass
class BisectionResult:
    root: float
    f_root: float
    iterations: int
    final_a: float
    final_b: float
    err_x_bound: float
    err_y: float
    converged: bool
    history: list[BisectionStep]


def validate_bolzano(f: Callable[[float], float], a: float, b: float) -> tuple[bool, float, float]:
    """Check sign change f(a) * f(b) < 0 on [a, b]."""
    fa = float(f(a))
    fb = float(f(b))
    return (fa * fb < 0.0), fa, fb


def biseccion(
    f: Callable[[float], float],
    a: float,
    b: float,
    tol: float = 1e-5,
    criterio: str = "f",
    max_iter: int = 100,
    dtype: type = np.float64,
) -> BisectionResult:
    """Run the Bisection method on [a, b].

    Parameters
    ----------
    f : callable
        Continuous scalar function f(x).
    a, b : float
        Initial bracket endpoints with f(a) * f(b) < 0.
    tol : float
        Tolerance for stopping criterion.
    criterio : {"f", "x"}
        "f" stops when |f(m_i)| < tol.
        "x" stops when (b0 - a0) / 2**i <= tol.
    max_iter : int
        Maximum number of iterations.
    dtype : np.float64 or np.float32
        Floating-point precision.
    """
    a_cur = dtype(a)
    b_cur = dtype(b)
    width0 = abs(float(b_cur - a_cur))

    ok, fa, fb = validate_bolzano(f, float(a_cur), float(b_cur))
    if fa == 0.0 or fb == 0.0:
        exact_x = float(a_cur) if fa == 0.0 else float(b_cur)
        exact_f = fa if fa == 0.0 else fb
        step = BisectionStep(iteration=0, a=float(a_cur), b=float(b_cur), m=exact_x, fm=exact_f, err_x_bound=0.0)
        return BisectionResult(
            root=exact_x,
            f_root=exact_f,
            iterations=0,
            final_a=float(a_cur),
            final_b=float(b_cur),
            err_x_bound=0.0,
            err_y=abs(exact_f),
            converged=True,
            history=[step],
        )
    if not ok:
        raise ValueError(
            f"Bolzano sign-change condition failed on [{a}, {b}]: f(a)={fa}, f(b)={fb}"
        )

    history: list[BisectionStep] = []
    converged = False
    m_cur = dtype((a_cur + b_cur) / dtype(2.0))
    fm = float(f(float(m_cur)))

    for i in range(1, max_iter + 1):
        m_cur = dtype((a_cur + b_cur) / dtype(2.0))
        fm = float(f(float(m_cur)))
        err_x_bound = width0 / (2.0**i)

        history.append(
            BisectionStep(
                iteration=i,
                a=float(a_cur),
                b=float(b_cur),
                m=float(m_cur),
                fm=fm,
                err_x_bound=err_x_bound,
            )
        )

        if criterio == "f" and abs(fm) < tol:
            converged = True
            break
        if criterio == "x" and err_x_bound <= tol:
            converged = True
            break
        if fm == 0.0:
            converged = True
            break

        if fa * fm < 0.0:
            b_cur = m_cur
            fb = fm
        else:
            a_cur = m_cur
            fa = fm

    return BisectionResult(
        root=float(m_cur),
        f_root=fm,
        iterations=len(history),
        final_a=float(a_cur),
        final_b=float(b_cur),
        err_x_bound=history[-1].err_x_bound,
        err_y=abs(fm),
        converged=converged,
        history=history,
    )


def graficar_funcion(
    f_vec: Callable[[np.ndarray], np.ndarray],
    x_min: float,
    x_max: float,
    output_path: Path,
    title: str = "f(x)",
    num_points: int = 2000,
    highlight_interval: tuple[float, float] | None = None,
    root_marker: tuple[float, float] | None = None,
) -> None:
    """Plot f(x) over [x_min, x_max] and save to output_path."""
    x = np.linspace(x_min, x_max, num_points)
    y = f_vec(x)

    fig, ax = plt.subplots(figsize=(10, 5))
    ax.plot(x, y, linewidth=1.6, label="f(x)")
    ax.axhline(0.0, color="black", linewidth=0.9, linestyle="--")
    ax.axvline(0.0, color="gray", linewidth=0.7, linestyle=":")

    if highlight_interval is not None:
        a_h, b_h = highlight_interval
        ax.axvspan(a_h, b_h, color="tab:green", alpha=0.15, label=f"Intervalo [{a_h}, {b_h}]")

    if root_marker is not None:
        rx, ry = root_marker
        ax.scatter([rx], [ry], color="tab:red", zorder=5, label=f"Raíz ≈ {rx:.6f}")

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
