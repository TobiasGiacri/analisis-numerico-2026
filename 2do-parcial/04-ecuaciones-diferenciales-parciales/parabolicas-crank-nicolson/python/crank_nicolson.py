"""Método Implícito de Crank-Nicolson para EDDP Parabólicas 1D.

Implementa el esquema de la cátedra (CLASE8_23.md, págs. 35-42):
    -r * C_{i-1}^{j+1} + 2*(1 + r) * C_i^{j+1} - r * C_{i+1}^{j+1}
        = r * C_{i-1}^j + 2*(1 - r) * C_i^j + r * C_{i+1}^j
con r = D * dt / dx^2, resuelto en cada paso mediante el Algoritmo de Thomas
(matriz tridiagonal estrictamente diagonalmente dominante).

Soporta:
- Condiciones de contorno de Dirichlet fijas o dependientes del tiempo C(0,t), C(L,t).
- Difusividad D constante o dependiente de la concentración D(C).
- Comparación contra Método Explícito y referencia continua SciPy (solve_ivp).
"""

from __future__ import annotations

import argparse
from dataclasses import dataclass
from pathlib import Path
from typing import Callable

import matplotlib.pyplot as plt
import numpy as np
from scipy.integrate import solve_ivp


def resolver_thomas(a: np.ndarray, b: np.ndarray, c: np.ndarray, d: np.ndarray) -> np.ndarray:
    """Algoritmo de Thomas para sistema tridiagonal A*x = d en O(N)."""
    n = len(d)
    c_p = np.zeros(n - 1, dtype=float)
    d_p = np.zeros(n, dtype=float)
    x = np.zeros(n, dtype=float)

    c_p[0] = c[0] / b[0]
    d_p[0] = d[0] / b[0]
    for i in range(1, n - 1):
        denom = b[i] - a[i - 1] * c_p[i - 1]
        c_p[i] = c[i] / denom
        d_p[i] = (d[i] - a[i - 1] * d_p[i - 1]) / denom
    d_p[n - 1] = (d[n - 1] - a[n - 2] * d_p[n - 2]) / (b[n - 1] - a[n - 2] * c_p[n - 2])

    x[n - 1] = d_p[n - 1]
    for i in range(n - 2, -1, -1):
        x[i] = d_p[i] - c_p[i] * x[i + 1]
    return x


@dataclass
class ResultadoCN:
    x: np.ndarray
    tiempos: list[float]
    perfiles: list[np.ndarray]
    r_inicial: float
    t_objetivo: float | None
    c_anterior: float | None
    c_posterior: float | None
    t_anterior: float | None


def crank_nicolson(
    longitud: float,
    dx: float,
    dt: float,
    d_func: Callable[[np.ndarray], np.ndarray],
    c0_func: Callable[[np.ndarray], np.ndarray],
    borde_izq: Callable[[float], float],
    borde_der: Callable[[float], float],
    x_obj: float | None = None,
    c_obj: float | None = None,
    t_max: float = 50000.0,
    tipo_izq: str = "dirichlet",
    tipo_der: str = "dirichlet",
    robin_izq: tuple[float, float, float] | None = None,
    robin_der: tuple[float, float, float] | None = None,
    neumann_izq: float = 0.0,
    neumann_der: float = 0.0,
    sentido_obj: str = "arriba",
    dtype: type[np.floating] = np.float64,
) -> ResultadoCN:
    """Ejecuta Crank-Nicolson con bordes Dirichlet, Neumann o Robin y D constante o D(C).

    Convenciones de parámetros no obvios:
    - tipo_izq / tipo_der: "dirichlet" (usa borde_izq/borde_der), "neumann" o "robin".
    - robin_izq / robin_der: tupla (h_conv, k_cond, t_inf) para condición convectiva.
    - neumann_izq / neumann_der: derivada dC/dx (0.0 = impermeable/adiabático).
    - x_obj, c_obj, sentido_obj: corte temprano opcional cuando C(x_obj) > c_obj ("arriba") o < ("abajo").
    """
    n_nodos = int(round(longitud / dx)) + 1
    x = np.linspace(0.0, longitud, n_nodos, dtype=dtype)
    idx_obj = int(np.argmin(np.abs(x - x_obj))) if x_obj is not None else None

    u = np.array(c0_func(x), dtype=dtype)
    t = 0.0
    tiempos = [t]
    perfiles = [u.copy()]

    r_init = float(np.mean(d_func(u)) * dt / (dx**2))
    t_objetivo: float | None = None
    c_anterior: float | None = None
    c_posterior: float | None = None
    t_anterior: float | None = None
    ambos_dirichlet = (tipo_izq == "dirichlet" and tipo_der == "dirichlet")

    for _ in range(int(t_max / dt)):
        t_nuevo = t + dt
        if ambos_dirichlet:
            u_izq_np1, u_der_np1 = borde_izq(t_nuevo), borde_der(t_nuevo)
            r_vec = np.array(d_func(u[1:-1]), dtype=dtype) * dt / (dx**2)

            a = -r_vec[1:]
            b = 2.0 * (1.0 + r_vec)
            c = -r_vec[:-1]

            rhs = r_vec * u[:-2] + 2.0 * (1.0 - r_vec) * u[1:-1] + r_vec * u[2:]
            rhs[0] += r_vec[0] * u_izq_np1
            rhs[-1] += r_vec[-1] * u_der_np1

            u_int_nuevo = resolver_thomas(a, b, c, rhs)
            u_nuevo = np.empty_like(u)
            u_nuevo[0] = u_izq_np1
            u_nuevo[-1] = u_der_np1
            u_nuevo[1:-1] = u_int_nuevo
        else:
            r_full = np.array(d_func(u), dtype=dtype) * dt / (dx**2)
            a = -r_full[1:].copy()
            b = 2.0 * (1.0 + r_full).copy()
            c = -r_full[:-1].copy()
            rhs = np.zeros(n_nodos, dtype=dtype)
            rhs[1:-1] = r_full[1:-1] * u[:-2] + 2.0 * (1.0 - r_full[1:-1]) * u[1:-1] + r_full[1:-1] * u[2:]

            # Borde izquierdo i = 0
            if tipo_izq == "dirichlet":
                b[0], c[0], rhs[0] = 1.0, 0.0, borde_izq(t_nuevo)
            elif tipo_izq == "neumann":
                c[0] = -2.0 * r_full[0]
                rhs[0] = 2.0 * (1.0 - r_full[0]) * u[0] + 2.0 * r_full[0] * u[1] - 4.0 * r_full[0] * dx * neumann_izq
            elif tipo_izq == "robin" and robin_izq is not None:
                h_c, k_c, t_inf = robin_izq
                beta = h_c * dx / k_c
                b[0] = 2.0 * (1.0 + r_full[0] * (1.0 + beta))
                c[0] = -2.0 * r_full[0]
                rhs[0] = 2.0 * (1.0 - r_full[0] * (1.0 + beta)) * u[0] + 2.0 * r_full[0] * u[1] + 4.0 * r_full[0] * beta * t_inf

            # Borde derecho i = n_nodos - 1
            if tipo_der == "dirichlet":
                a[-1], b[-1], rhs[-1] = 0.0, 1.0, borde_der(t_nuevo)
            elif tipo_der == "neumann":
                a[-1] = -2.0 * r_full[-1]
                rhs[-1] = 2.0 * r_full[-1] * u[-2] + 2.0 * (1.0 - r_full[-1]) * u[-1] + 4.0 * r_full[-1] * dx * neumann_der
            elif tipo_der == "robin" and robin_der is not None:
                h_c, k_c, t_inf = robin_der
                beta = h_c * dx / k_c
                a[-1] = -2.0 * r_full[-1]
                b[-1] = 2.0 * (1.0 + r_full[-1] * (1.0 + beta))
                rhs[-1] = 2.0 * r_full[-1] * u[-2] + 2.0 * (1.0 - r_full[-1] * (1.0 + beta)) * u[-1] + 4.0 * r_full[-1] * beta * t_inf

            u_nuevo = resolver_thomas(a, b, c, rhs).astype(dtype)

        if idx_obj is not None and c_obj is not None:
            cumple = (u_nuevo[idx_obj] > c_obj) if sentido_obj == "arriba" else (u_nuevo[idx_obj] < c_obj)
            if cumple:
                t_anterior = t
                c_anterior = float(u[idx_obj])
                t_objetivo = t_nuevo
                c_posterior = float(u_nuevo[idx_obj])
                tiempos.append(t_nuevo)
                perfiles.append(u_nuevo.copy())
                break

        u = u_nuevo
        t = t_nuevo
        tiempos.append(t)
        perfiles.append(u.copy())

    return ResultadoCN(
        x=x,
        tiempos=tiempos,
        perfiles=perfiles,
        r_inicial=r_init,
        t_objetivo=t_objetivo,
        c_anterior=c_anterior,
        c_posterior=c_posterior,
        t_anterior=t_anterior,
    )


def referencia_scipy_mol(
    longitud: float,
    d_func: Callable[[np.ndarray], np.ndarray],
    c0_func: Callable[[np.ndarray], np.ndarray],
    borde_izq: Callable[[float], float],
    borde_der: Callable[[float], float],
    x_obj: float,
    c_obj: float,
    t_max: float = 50000.0,
    n_fino: int = 81,
) -> float:
    """Referencia continua con SciPy solve_ivp (método de líneas)."""
    x = np.linspace(0.0, longitud, n_fino)
    dx = x[1] - x[0]
    idx_obj = int(np.argmin(np.abs(x - x_obj)))

    def rhs(t: float, u_int: np.ndarray) -> np.ndarray:
        u_full = np.empty(n_fino)
        u_full[0] = borde_izq(t)
        u_full[-1] = borde_der(t)
        u_full[1:-1] = u_int
        d_vals = d_func(u_full[1:-1])
        d2u = (u_full[2:] - 2.0 * u_full[1:-1] + u_full[:-2]) / (dx**2)
        return d_vals * d2u

    def evento(t: float, u_int: np.ndarray) -> float:
        return float(u_int[idx_obj - 1] - c_obj)

    evento.terminal = True
    evento.direction = 1

    sol = solve_ivp(rhs, (0.0, t_max), c0_func(x)[1:-1], events=evento, rtol=1e-8, atol=1e-10)
    return float(sol.t_events[0][0]) if sol.t_events[0].size > 0 else float(sol.t[-1])


def generar_graficos(res_a: ResultadoCN, res_b: ResultadoCN, res_c: ResultadoCN, out_dir: Path) -> None:
    out_dir.mkdir(parents=True, exist_ok=True)

    fig, ax = plt.subplots(figsize=(8, 4.8))
    for res, lbl, col in [
        (res_a, "a) Extremos fijos C=1, D=0.196", "#1f77b4"),
        (res_b, "b) Extremos variables exp(-t/10000), D=0.196", "#d62728"),
        (res_c, "c) Extremos fijos C=1, D(C)=0.2-0.02*C", "#2ca02c"),
    ]:
        idx = int(np.argmin(np.abs(res.x - 50.0)))
        ax.plot(res.tiempos, [p[idx] for p in res.perfiles], lw=2, color=col, label=lbl)

    ax.axhline(0.5, color="black", ls="--", lw=1.1, label="Objetivo C = 0.5")
    ax.set_xlabel("Tiempo t [s]")
    ax.set_ylabel("Concentración C(x=50 cm)")
    ax.set_title("Crank-Nicolson — Evolución en el centro del tubo (x = 50 cm)")
    ax.grid(True, alpha=0.3)
    ax.legend()
    fig.tight_layout()
    fig.savefig(out_dir / "evolucion_crank_nicolson.png", dpi=150)
    plt.close(fig)


def main() -> None:
    parser = argparse.ArgumentParser(description="Crank-Nicolson para EDP Parabólica 1D")
    parser.add_argument("--dt", type=float, default=100.0, help="Paso temporal dt [s]")
    parser.add_argument("--out-dir", type=Path, default=Path(__file__).parent / "parcial2017-ej1")
    args = parser.parse_args()

    L, dx, dt = 100.0, 10.0, args.dt
    c0 = lambda x: np.where((x > 0.0) & (x < L), 0.2, 1.0)
    c0_var = lambda x: np.where((x > 0.0) & (x < L), 0.2, 1.0)
    d_const = lambda c: np.full_like(c, 0.196, dtype=float)
    d_var = lambda c: 0.2 - 0.02 * c

    borde_fijo = lambda t: 1.0
    borde_var = lambda t: float(np.exp(-t / 10000.0))

    res_a = crank_nicolson(L, dx, dt, d_const, c0, borde_fijo, borde_fijo, 50.0, 0.5)
    res_b = crank_nicolson(L, dx, dt, d_const, c0_var, borde_var, borde_var, 50.0, 0.5)
    res_c = crank_nicolson(L, dx, dt, d_var, c0, borde_fijo, borde_fijo, 50.0, 0.5)

    for nombre, res in [("Inciso a (fijo, D=0.196)", res_a), ("Inciso b (var, D=0.196)", res_b), ("Inciso c (fijo, D(C))", res_c)]:
        print(f"[{nombre}] r_init = {res.r_inicial:.4f}, t_ant = {res.t_anterior} s (C={res.c_anterior:.6f}) -> t_post = {res.t_objetivo} s (C={res.c_posterior:.6f})")

    t_sp_a = referencia_scipy_mol(L, d_const, c0, borde_fijo, borde_fijo, 50.0, 0.5)
    t_sp_b = referencia_scipy_mol(L, d_const, c0_var, borde_var, borde_var, 50.0, 0.5)
    t_sp_c = referencia_scipy_mol(L, d_var, c0, borde_fijo, borde_fijo, 50.0, 0.5)
    print(f"\n[SciPy solve_ivp ref continua]")
    print(f"  a) t = {t_sp_a:.2f} s | b) t = {t_sp_b:.2f} s | c) t = {t_sp_c:.2f} s")

    generar_graficos(res_a, res_b, res_c, args.out_dir)
    print(f"\nGráfico guardado en: {args.out_dir}")


if __name__ == "__main__":
    main()
