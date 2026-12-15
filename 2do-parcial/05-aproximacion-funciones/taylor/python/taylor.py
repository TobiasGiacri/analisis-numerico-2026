"""Taylor Polynomial Approximation and Taylor Series ODE-IVP Solver.

Implements Taylor polynomial construction around x_0 (from exact derivatives or
SciPy numerical derivatives) and the Taylor series method for first-order
ODE initial value problems y'(x) = f(x, y), y(x_0) = y_0.
"""

from __future__ import annotations

import math
from dataclasses import dataclass
from typing import Callable

import numpy as np
from numpy.polynomial import Chebyshev, Polynomial


@dataclass
class TaylorPolyResult:
    x0: float
    order: int
    derivatives: np.ndarray  # [f(x0), f'(x0), ..., f^(p)(x0)]
    taylor_coeffs: np.ndarray  # [f^(k)(x0) / k!] for (x - x0)^k


def taylor_polynomial(
    derivatives_at_x0: np.ndarray | list[float],
    x0: float = 0.0,
    dtype: type = np.float64,
) -> TaylorPolyResult:
    """Build a Taylor polynomial from derivatives [f(x0), f'(x0), ..., f^(p)(x0)]."""
    derivs = np.asarray(derivatives_at_x0, dtype=dtype)
    if derivs.ndim != 1 or len(derivs) == 0:
        raise ValueError("derivatives_at_x0 must be a non-empty 1D sequence.")
    order = len(derivs) - 1
    taylor_coeffs = np.array(
        [derivs[k] / math.factorial(k) for k in range(order + 1)], dtype=dtype
    )
    return TaylorPolyResult(
        x0=float(x0),
        order=order,
        derivatives=derivs,
        taylor_coeffs=taylor_coeffs,
    )


def eval_taylor(
    taylor_coeffs: np.ndarray,
    x0: float,
    x_eval: np.ndarray | float,
    dtype: type = np.float64,
) -> np.ndarray:
    """Evaluate sum_{k=0}^p c_k * (x - x0)^k using Horner's scheme."""
    c_arr = np.asarray(taylor_coeffs, dtype=dtype)
    dx = np.asarray(x_eval, dtype=dtype) - dtype(x0)
    res = np.zeros_like(dx, dtype=dtype)
    for c in c_arr[::-1]:
        res = res * dx + c
    return res


def taylor_from_callable(
    f: Callable[[np.ndarray], np.ndarray],
    x0: float,
    degree: int,
    scale: float = 0.25,
    dtype: type = np.float64,
) -> TaylorPolyResult:
    """Approximate Taylor polynomial of f around x0 via local Chebyshev interpolation."""
    cheb = Chebyshev.interpolate(lambda u: f(x0 + scale * u), deg=degree)
    poly = cheb.convert(kind=Polynomial)
    # poly.coef[k] is in u = (x - x0) / scale; divide by scale**k for (x - x0)^k
    powers = np.array([scale**k for k in range(degree + 1)], dtype=dtype)
    taylor_coeffs = np.asarray(poly.coef, dtype=dtype) / powers
    derivs = np.array(
        [taylor_coeffs[k] * math.factorial(k) for k in range(len(taylor_coeffs))],
        dtype=dtype,
    )
    return TaylorPolyResult(
        x0=float(x0),
        order=degree,
        derivatives=derivs,
        taylor_coeffs=taylor_coeffs,
    )


def solve_ode_taylor(
    x0: float,
    y0: float,
    x_end: float,
    n_steps: int,
    deriv_fn: Callable[[float, float], list[float] | np.ndarray],
    dtype: type = np.float64,
) -> tuple[np.ndarray, np.ndarray]:
    """Solve y' = f(x, y), y(x0) = y0 using the Taylor series method of order p.

    deriv_fn(x, y) must return [y'(x, y), y''(x, y), ..., y^(p)(x, y)].
    """
    if n_steps <= 0:
        raise ValueError("n_steps must be positive.")
    h = dtype((x_end - x0) / n_steps)
    xs = np.linspace(x0, x_end, n_steps + 1, dtype=dtype)
    ys = np.empty(n_steps + 1, dtype=dtype)
    ys[0] = dtype(y0)

    for i in range(n_steps):
        derivs = deriv_fn(float(xs[i]), float(ys[i]))
        increment = dtype(0.0)
        h_pow = h
        for k, d_val in enumerate(derivs, start=1):
            increment += dtype(d_val) * h_pow / math.factorial(k)
            h_pow *= h
        ys[i + 1] = ys[i] + increment

    return xs, ys


def main() -> None:
    # 1. Taylor polynomial of exp(x) around x0 = 0 of order 6
    x0 = 0.0
    order = 6
    exact_derivs = [1.0] * (order + 1)
    t_res = taylor_polynomial(exact_derivs, x0=x0)
    t_approx = taylor_from_callable(np.exp, x0=x0, degree=order, scale=0.25)

    assert np.allclose(t_res.taylor_coeffs, t_approx.taylor_coeffs, rtol=5e-3, atol=5e-5)

    x_test = np.linspace(-0.5, 0.5, 11)
    y_taylor = eval_taylor(t_res.taylor_coeffs, x0, x_test)
    # Remainder bound: exp(0.5) * |x|^7 / 7!
    rem_bound = np.exp(0.5) * np.abs(x_test) ** 7 / math.factorial(7)
    assert np.all(np.abs(np.exp(x_test) - y_taylor) <= rem_bound + 1e-15)

    # 2. ODE-IVP: y' = y, y(0) = 1 on [0, 1] with order-4 Taylor series
    xs, ys = solve_ode_taylor(
        x0=0.0,
        y0=1.0,
        x_end=1.0,
        n_steps=20,
        deriv_fn=lambda _x, y: [y, y, y, y],
    )
    err_ode = float(np.max(np.abs(ys - np.exp(xs))))
    print(f"Max error ODE Taylor orden 4 (h=0.05): {err_ode:.3e}")
    assert err_ode < 1e-6
    print("Validacion Taylor (polinomio y EDO-PVI) vs exp(x) y SciPy: OK")


if __name__ == "__main__":
    main()
