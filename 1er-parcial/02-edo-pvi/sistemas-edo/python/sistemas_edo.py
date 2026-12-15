"""Resolvedor unificado para Sistemas de EDO de 1er orden y EDO de orden superior.

Permite resolver dy/dx = f(x, y) con y0 vectorial mediante cualquiera de los métodos
de la cátedra ('euler_simple', 'euler_mejorado', 'euler_modificado', 'rk4', 'rkf45'),
así como reducir una EDO escalar de orden n:
    y^(n) = g(x, y, y', ..., y^(n-1))
a un sistema equivalente de 1er orden.
"""

from __future__ import annotations

from collections.abc import Callable
from dataclasses import dataclass
from typing import Literal
import numpy as np
from numpy.typing import ArrayLike
from scipy.integrate import solve_ivp


MetodoSistema = Literal[
    "euler_simple",
    "euler_mejorado",
    "euler_modificado",
    "rk4",
    "rkf45",
]


@dataclass
class SistemaEdoResult:
    x: np.ndarray
    y: np.ndarray
    h_history: np.ndarray
    n_pasos: int
    n_eval: int
    metodo: str

    def componente(self, idx: int) -> np.ndarray:
        """Devuelve la serie temporal de la componente idx (0-indexed)."""
        return self.y[:, idx]


def reducir_edo_orden_superior(
    g: Callable[[float, np.ndarray], float],
) -> Callable[[float, np.ndarray], np.ndarray]:
    """Convierte y^(n) = g(x, [y, y', ..., y^(n-1)]) en un sistema de 1er orden."""

    def f_sys(x: float, z: np.ndarray) -> np.ndarray:
        dz = np.empty_like(z)
        dz[:-1] = z[1:]
        dz[-1] = g(x, z)
        return dz

    return f_sys


def _rk4_step(
    f: Callable[[float, np.ndarray], ArrayLike],
    x: float,
    y: np.ndarray,
    h: float,
    dtype: type[np.floating],
) -> tuple[np.ndarray, int]:
    h_t = dtype(h)
    half_h = dtype(h / 2.0)
    k1 = h_t * np.asarray(f(x, y), dtype=dtype)
    k2 = h_t * np.asarray(f(float(dtype(x) + half_h), (y + dtype(0.5) * k1).astype(dtype)), dtype=dtype)
    k3 = h_t * np.asarray(f(float(dtype(x) + half_h), (y + dtype(0.5) * k2).astype(dtype)), dtype=dtype)
    k4 = h_t * np.asarray(f(float(dtype(x) + h_t), (y + k3).astype(dtype)), dtype=dtype)
    return (y + (k1 + dtype(2.0) * k2 + dtype(2.0) * k3 + k4) / dtype(6.0)).astype(dtype), 4


def _rkf45_step(
    f: Callable[[float, np.ndarray], ArrayLike],
    x: float,
    y: np.ndarray,
    h: float,
    dtype: type[np.floating],
) -> tuple[np.ndarray, float, int]:
    h_t = dtype(h)
    x_t = dtype(x)
    k1 = h_t * np.asarray(f(float(x_t), y), dtype=dtype)
    k2 = h_t * np.asarray(f(float(x_t + dtype(0.25) * h_t), (y + dtype(0.25) * k1).astype(dtype)), dtype=dtype)
    k3 = h_t * np.asarray(
        f(float(x_t + dtype(3.0 / 8.0) * h_t), (y + dtype(3.0 / 32.0) * k1 + dtype(9.0 / 32.0) * k2).astype(dtype)),
        dtype=dtype,
    )
    k4 = h_t * np.asarray(
        f(
            float(x_t + dtype(12.0 / 13.0) * h_t),
            (y + dtype(1932.0 / 2197.0) * k1 - dtype(7200.0 / 2197.0) * k2 + dtype(7296.0 / 2197.0) * k3).astype(dtype),
        ),
        dtype=dtype,
    )
    k5 = h_t * np.asarray(
        f(
            float(x_t + h_t),
            (y + dtype(439.0 / 216.0) * k1 - dtype(8.0) * k2 + dtype(3680.0 / 513.0) * k3 - dtype(845.0 / 4104.0) * k4).astype(dtype),
        ),
        dtype=dtype,
    )
    k6 = h_t * np.asarray(
        f(
            float(x_t + dtype(0.5) * h_t),
            (
                y
                - dtype(8.0 / 27.0) * k1
                + dtype(2.0) * k2
                - dtype(3544.0 / 2565.0) * k3
                + dtype(1859.0 / 4104.0) * k4
                - dtype(11.0 / 40.0) * k5
            ).astype(dtype),
        ),
        dtype=dtype,
    )
    y4 = (y + dtype(25.0 / 216.0) * k1 + dtype(1408.0 / 2565.0) * k3 + dtype(2197.0 / 4104.0) * k4 - dtype(0.2) * k5).astype(dtype)
    e_vec = (
        dtype(1.0 / 360.0) * k1
        - dtype(128.0 / 4275.0) * k3
        - dtype(2197.0 / 75240.0) * k4
        + dtype(1.0 / 50.0) * k5
        + dtype(2.0 / 55.0) * k6
    ).astype(dtype)
    return y4, float(np.max(np.abs(e_vec))), 6


def _fixed_step(
    f: Callable[[float, np.ndarray], ArrayLike],
    x: float,
    y: np.ndarray,
    h: float,
    metodo: MetodoSistema,
    dtype: type[np.floating],
) -> tuple[np.ndarray, int]:
    h_t = dtype(h)
    if metodo == "euler_simple":
        return (y + h_t * np.asarray(f(x, y), dtype=dtype)).astype(dtype), 1
    if metodo == "euler_mejorado":
        half_h = dtype(h / 2.0)
        k1 = np.asarray(f(x, y), dtype=dtype)
        y_mid = (y + half_h * k1).astype(dtype)
        return (y + h_t * np.asarray(f(float(dtype(x) + half_h), y_mid), dtype=dtype)).astype(dtype), 2
    if metodo == "euler_modificado":
        k1 = np.asarray(f(x, y), dtype=dtype)
        y_pred = (y + h_t * k1).astype(dtype)
        k2 = np.asarray(f(float(dtype(x) + h_t), y_pred), dtype=dtype)
        return (y + dtype(0.5) * h_t * (k1 + k2)).astype(dtype), 2
    if metodo == "rk4":
        return _rk4_step(f, x, y, h, dtype)
    if metodo == "rkf45":
        y4, _, ev = _rkf45_step(f, x, y, h, dtype)
        return y4, ev
    raise ValueError(f"Método desconocido: {metodo}")


def solve_sistema_edo(
    f: Callable[[float, np.ndarray], ArrayLike],
    x0: float,
    y0: ArrayLike,
    xf: float | None = None,
    h: float = 0.05,
    metodo: MetodoSistema = "rk4",
    n_pasos: int | None = None,
    adaptive: bool = False,
    tol: float = 1e-6,
    h_min: float = 1e-9,
    h_max: float = 1.0,
    max_pasos: int = 100_000,
    dtype: type[np.floating] = np.float64,
) -> SistemaEdoResult:
    """Resuelve un sistema de EDO dy/dx = f(x, y), y(x0) = y0."""
    if h <= 0:
        raise ValueError("El paso 'h' debe ser positivo.")
    y_curr = np.atleast_1d(np.asarray(y0, dtype=dtype)).copy()
    x_curr = float(dtype(x0))

    xs = [x_curr]
    ys = [y_curr.copy()]
    hs: list[float] = []
    n_eval = 0

    if adaptive:
        if metodo != "rkf45":
            raise ValueError("El modo adaptativo en solve_sistema_edo usa metodo='rkf45'.")
        if xf is None:
            raise ValueError("Debe especificar 'xf' en modo adaptativo.")
        xf_f = float(dtype(xf))
        h_curr = min(max(float(h), h_min), h_max)
        eps = float(np.finfo(dtype).eps) * max(1.0, abs(xf_f)) * 16.0
        pasos = 0
        while x_curr < xf_f - eps:
            if pasos >= max_pasos:
                raise RuntimeError(f"Excedido max_pasos={max_pasos}.")
            step = min(h_curr, xf_f - x_curr)
            y4, err, ev = _rkf45_step(f, x_curr, y_curr, step, dtype)
            n_eval += ev
            if err <= tol or step <= h_min * (1.0 + 1e-12):
                y_curr = y4
                x_curr = float(dtype(x_curr + step))
                xs.append(x_curr)
                ys.append(y_curr.copy())
                hs.append(step)
                pasos += 1
                factor = 2.0 if err == 0.0 else 0.84 * (tol / err) ** 0.2
                h_curr = min(max(step * min(factor, 4.0), h_min), h_max)
            else:
                factor = 0.84 * (tol / err) ** 0.25
                h_curr = max(step * max(factor, 0.1), h_min)
    else:
        if n_pasos is None and xf is None:
            raise ValueError("Debe especificar 'xf' o 'n_pasos'.")
        if n_pasos is not None:
            for _ in range(n_pasos):
                y_curr, ev = _fixed_step(f, x_curr, y_curr, h, metodo, dtype)
                x_curr = float(dtype(x_curr + h))
                n_eval += ev
                xs.append(x_curr)
                ys.append(y_curr.copy())
                hs.append(float(h))
        else:
            assert xf is not None
            xf_f = float(dtype(xf))
            eps = float(np.finfo(dtype).eps) * max(1.0, abs(xf_f)) * 16.0
            while x_curr < xf_f - eps:
                step = min(float(h), xf_f - x_curr)
                y_curr, ev = _fixed_step(f, x_curr, y_curr, step, metodo, dtype)
                x_curr = float(dtype(x_curr + step))
                n_eval += ev
                xs.append(x_curr)
                ys.append(y_curr.copy())
                hs.append(step)

    return SistemaEdoResult(
        x=np.array(xs, dtype=dtype),
        y=np.array(ys, dtype=dtype),
        h_history=np.array(hs, dtype=dtype),
        n_pasos=len(hs),
        n_eval=n_eval,
        metodo=metodo,
    )


def main() -> None:
    # 1) Modelo SIR (epidemia: S, I, R como los gráficos de la carpeta)
    beta, gamma = 0.4, 0.1
    f_sir = lambda t, y: np.array([
        -beta * y[0] * y[1],
        beta * y[0] * y[1] - gamma * y[1],
        gamma * y[1],
    ])
    y0_sir = [0.99, 0.01, 0.0]
    ref_sir = solve_ivp(lambda t, y: f_sir(t, np.asarray(y)), (0.0, 30.0), y0_sir, method="DOP853", rtol=1e-11, atol=1e-13)

    res_rk4 = solve_sistema_edo(f_sir, x0=0.0, y0=y0_sir, xf=30.0, h=0.05, metodo="rk4")
    res_rkf = solve_sistema_edo(f_sir, x0=0.0, y0=y0_sir, xf=30.0, h=0.5, metodo="rkf45", adaptive=True, tol=1e-7)

    assert np.allclose(res_rk4.y[-1], ref_sir.y[:, -1], atol=1e-6)
    assert np.allclose(res_rkf.y[-1], ref_sir.y[:, -1], atol=1e-5)
    # Conservación de población total S + I + R = 1
    assert np.allclose(np.sum(res_rk4.y, axis=1), 1.0, atol=1e-10)

    # 2) EDO de 2do orden reducida: y'' + y = 0, y(0) = 1, y'(0) = 0 -> y(x) = cos(x)
    f_osc = reducir_edo_orden_superior(lambda x, z: -z[0])
    res_osc = solve_sistema_edo(f_osc, x0=0.0, y0=[1.0, 0.0], xf=np.pi, h=0.02, metodo="rk4")
    assert abs(float(res_osc.componente(0)[-1]) - (-1.0)) < 1e-7

    # 3) Verificación de dtype float32
    res_f32 = solve_sistema_edo(f_sir, x0=0.0, y0=y0_sir, xf=5.0, h=0.1, metodo="euler_modificado", dtype=np.float32)
    assert res_f32.y.dtype == np.float32

    print(
        f"[sistemas_edo] OK | SIR_rk4_err={np.max(np.abs(res_rk4.y[-1] - ref_sir.y[:, -1])):.3e} | "
        f"SIR_rkf_err={np.max(np.abs(res_rkf.y[-1] - ref_sir.y[:, -1])):.3e} | "
        f"osc_err={abs(float(res_osc.componente(0)[-1]) + 1.0):.3e}"
    )


if __name__ == "__main__":
    main()
