"""Método Explícito para EDDP Parabólicas 1D (Ecuación del Calor / Difusión).

Implementa el esquema de la cátedra (CLASE8_23.md):
    U_i^{n+1} = r * (U_{i+1}^n + U_{i-1}^n) + (1 - 2*r) * U_i^n
    con r = k * dt / (c * rho * dx^2)

Condición de estabilidad en 1D: r <= 0.5 (r = 1/6 minimiza el error de truncamiento).
"""

from __future__ import annotations

import argparse
from dataclasses import dataclass
from pathlib import Path
from typing import Callable

import matplotlib.pyplot as plt
import numpy as np
from scipy.integrate import solve_ivp


@dataclass
class ResultadoExplicito:
    x: np.ndarray
    tiempos: list[float]
    perfiles: list[np.ndarray]
    r: float
    estable: bool
    t_objetivo: float | None
    perfil_objetivo: np.ndarray | None


def _aplicar_borde_exp(
    u_nuevo: np.ndarray,
    idx_borde: int,
    idx_vecino: int,
    t_nuevo: float,
    dx: float,
    k: float,
    tipo: str,
    borde_fn: Callable[[float], float],
    robin_params: tuple[float, float] | None,
    neumann_q: float,
) -> float:
    """Calcula el valor de borde (dirichlet, neumann o robin) en método explícito."""
    if tipo == "dirichlet":
        return float(borde_fn(t_nuevo))
    if tipo == "neumann":
        signo = -1.0 if idx_borde == 0 else 1.0
        return float(u_nuevo[idx_vecino] + signo * dx * neumann_q)
    if tipo == "robin" and robin_params is not None:
        h_conv, t_inf = robin_params
        return float((u_nuevo[idx_vecino] + dx * (h_conv / k) * t_inf) / (1.0 + dx * (h_conv / k)))
    raise ValueError(f"Tipo de borde inválido o faltan parámetros: {tipo}")


def resolver_explicito(
    longitud: float,
    dx: float,
    dt: float,
    k: float,
    c: float,
    rho: float,
    t0_func: Callable[[np.ndarray], np.ndarray],
    borde_izq: Callable[[float], float],
    borde_der: Callable[[float], float],
    x_obj: float | None = None,
    temp_obj: float | None = None,
    t_max: float = 100000.0,
    tipo_izq: str = "dirichlet",
    tipo_der: str = "dirichlet",
    robin_izq: tuple[float, float] | None = None,
    robin_der: tuple[float, float] | None = None,
    neumann_izq: float = 0.0,
    neumann_der: float = 0.0,
    sentido_obj: str = "arriba",
    dtype: type[np.floating] = np.float64,
) -> ResultadoExplicito:
    """Ejecuta el método explícito FTCS con bordes Dirichlet, Neumann o Robin.

    Convenciones de parámetros no obvios:
    - tipo_izq / tipo_der: "dirichlet" (usa borde_izq/borde_der), "neumann" o "robin".
    - robin_izq / robin_der: tupla (h_conv, t_inf); k se toma del argumento k de la función.
    - neumann_izq / neumann_der: flujo dT/dx (0.0 = adiabático).
    - x_obj, temp_obj, sentido_obj: corte temprano opcional cuando u(x_obj) >= temp_obj ("arriba") o <= ("abajo").
    """
    n_nodos = int(round(longitud / dx)) + 1
    x = np.linspace(0.0, longitud, n_nodos, dtype=dtype)
    idx_obj = int(np.argmin(np.abs(x - x_obj))) if x_obj is not None else None

    alpha = k / (c * rho)
    r = alpha * dt / (dx**2)
    estable = r <= 0.5

    u = np.array(t0_func(x), dtype=dtype)
    t = 0.0
    tiempos = [t]
    perfiles = [u.copy()]

    t_objetivo: float | None = None
    perfil_objetivo: np.ndarray | None = None

    n_pasos = int(t_max / dt)
    for _ in range(n_pasos):
        t_nuevo = t + dt
        u_nuevo = u.copy()
        u_nuevo[1:-1] = r * (u[2:] + u[:-2]) + (1.0 - 2.0 * r) * u[1:-1]
        u_nuevo[0] = _aplicar_borde_exp(u_nuevo, 0, 1, t_nuevo, dx, k, tipo_izq, borde_izq, robin_izq, neumann_izq)
        u_nuevo[-1] = _aplicar_borde_exp(u_nuevo, -1, -2, t_nuevo, dx, k, tipo_der, borde_der, robin_der, neumann_der)

        u = u_nuevo
        t = t_nuevo
        tiempos.append(t)
        perfiles.append(u.copy())

        if idx_obj is not None and temp_obj is not None:
            cumple = (u[idx_obj] >= temp_obj) if sentido_obj == "arriba" else (u[idx_obj] <= temp_obj)
            if cumple:
                t_objetivo = t
                perfil_objetivo = u.copy()
                break

    return ResultadoExplicito(
        x=x,
        tiempos=tiempos,
        perfiles=perfiles,
        r=float(r),
        estable=estable,
        t_objetivo=t_objetivo,
        perfil_objetivo=perfil_objetivo,
    )


def referencia_scipy_mol(
    longitud: float,
    k: float,
    c: float,
    rho: float,
    t0_func: Callable[[np.ndarray], np.ndarray],
    borde_izq: Callable[[float], float],
    borde_der: Callable[[float], float],
    x_obj: float,
    temp_obj: float,
    t_max: float = 40000.0,
    n_fino: int = 81,
) -> tuple[float, float]:
    """Referencia continua usando método de líneas (SciPy solve_ivp RK45) en grilla fina."""
    x = np.linspace(0.0, longitud, n_fino)
    dx = x[1] - x[0]
    alpha = k / (c * rho)
    idx_obj = int(np.argmin(np.abs(x - x_obj)))

    def rhs(t: float, u_int: np.ndarray) -> np.ndarray:
        u_full = np.empty(n_fino)
        u_full[0] = borde_izq(t)
        u_full[-1] = borde_der(t)
        u_full[1:-1] = u_int
        d2u = (u_full[2:] - 2.0 * u_full[1:-1] + u_full[:-2]) / (dx**2)
        return alpha * d2u

    def evento_temp(t: float, u_int: np.ndarray) -> float:
        return float(u_int[idx_obj - 1] - temp_obj)

    evento_temp.terminal = True
    evento_temp.direction = 1

    u0 = t0_func(x)[1:-1]
    sol = solve_ivp(rhs, (0.0, t_max), u0, events=evento_temp, rtol=1e-8, atol=1e-10)
    if sol.t_events[0].size > 0:
        return float(sol.t_events[0][0]), float(sol.y_events[0][0][idx_obj - 1])
    return float(sol.t[-1]), float(sol.y[idx_obj - 1, -1])


def generar_graficos(
    res_a: ResultadoExplicito,
    res_b: ResultadoExplicito,
    res_c: ResultadoExplicito,
    out_dir: Path,
) -> None:
    out_dir.mkdir(parents=True, exist_ok=True)

    # 1) Evolución de T(x=2, t) en los tres incisos
    fig, ax = plt.subplots(figsize=(8, 4.8))
    for res, lbl, col in [
        (res_a, rf"a) $\Delta x=0.5$, $\Delta t=1399$ s ($r \approx 0.5$)", "#1f77b4"),
        (res_b, rf"b) $\Delta x=0.25$, $\Delta t=100$ s ($r \approx 0.143$)", "#2ca02c"),
        (res_c, rf"c) Borde variable $250 - t/1000$ ($r \approx 0.143$)", "#d62728"),
    ]:
        idx = int(np.argmin(np.abs(res.x - 2.0)))
        ts = np.array(res.tiempos)
        temps = np.array([p[idx] for p in res.perfiles])
        ax.plot(ts, temps, lw=2, color=col, label=lbl)

    ax.axhline(200.0, color="black", ls="--", lw=1.1, label=r"Objetivo $T = 200^\circ\mathrm{C}$")
    ax.set_xlabel("Tiempo t [s]")
    ax.set_ylabel("Temperatura en x = 2 m [°C]")
    ax.set_title("EDP Parabólica (Método Explícito) — Evolución en el nodo central")
    ax.grid(True, alpha=0.3)
    ax.legend()
    fig.tight_layout()
    fig.savefig(out_dir / "evolucion_nodo_central.png", dpi=150)
    plt.close(fig)

    # 2) Perfiles espaciales T(x) en t=0 y en el instante final de cada inciso
    fig, ax = plt.subplots(figsize=(8, 4.8))
    ax.plot(res_b.x, res_b.perfiles[0], "k:", lw=1.8, label=r"Inicial $T_0(x) = 50x^2 - 200x + 250$")
    ax.plot(res_a.x, res_a.perfiles[-1], "o-", color="#1f77b4", label=f"a) t = {res_a.tiempos[-1]:.0f} s")
    ax.plot(res_b.x, res_b.perfiles[-1], "s--", color="#2ca02c", ms=4, label=f"b) t = {res_b.tiempos[-1]:.0f} s")
    ax.plot(res_c.x, res_c.perfiles[-1], "^-", color="#d62728", ms=4, label=f"c) t = {res_c.tiempos[-1]:.0f} s")
    ax.axhline(200.0, color="gray", ls=":", lw=1.0)
    ax.set_xlabel("Posición x [m]")
    ax.set_ylabel("Temperatura T(x) [°C]")
    ax.set_title("Perfiles espaciales de temperatura al superar 200 °C en x = 2 m")
    ax.grid(True, alpha=0.3)
    ax.legend()
    fig.tight_layout()
    fig.savefig(out_dir / "perfiles_temperatura.png", dpi=150)
    plt.close(fig)


def main() -> None:
    parser = argparse.ArgumentParser(description="Método Explícito para EDP Parabólica 1D")
    parser.add_argument("--out-dir", type=Path, default=Path(__file__).parent / "grupo2-c4-ej5")
    args = parser.parse_args()

    L = 4.0
    c, rho, k = 907.0, 2700.0, 217.0
    alpha = k / (c * rho)

    t0_func = lambda x: 50.0 * x**2 - 200.0 * x + 250.0
    borde_izq = lambda t: 250.0
    borde_der_fijo = lambda t: 250.0
    borde_der_var = lambda t: 250.0 - t / 1000.0

    # Inciso a): dx = 0.50 m -> dt_max (r=0.5) = 0.5 * dx^2 / alpha
    dx_a = 0.50
    dt_max_a = 0.5 * (dx_a**2) / alpha
    dt_a = 1399.0  # valor usado en el parcial (también probamos 1410.0)
    res_a = resolver_explicito(L, dx_a, dt_a, k, c, rho, t0_func, borde_izq, borde_der_fijo, 2.0, 200.0)
    res_a_opt = resolver_explicito(L, dx_a, (1.0 / 6.0) * (dx_a**2) / alpha, k, c, rho, t0_func, borde_izq, borde_der_fijo, 2.0, 200.0)

    print(f"[Inciso a] alpha = {alpha:.6e} m^2/s, dt_max (r=0.5) = {dt_max_a:.2f} s")
    print(f"  Con dx=0.50, dt=1399 s -> r = {res_a.r:.5f} (estable={res_a.estable})")
    print(f"  t_obj = {res_a.t_objetivo:.1f} s, T(x=2) = {res_a.perfil_objetivo[len(res_a.x)//2]:.4f} °C")
    print(f"  Con r=1/6 (óptimo): dt={ (1/6)*(dx_a**2)/alpha :.2f} s -> t_obj = {res_a_opt.t_objetivo:.1f} s, T(x=2) = {res_a_opt.perfil_objetivo[len(res_a_opt.x)//2]:.4f} °C")

    # Inciso b): dx = 0.25 m, dt = 100 s
    res_b = resolver_explicito(L, 0.25, 100.0, k, c, rho, t0_func, borde_izq, borde_der_fijo, 2.0, 200.0)
    print(f"\n[Inciso b] dx=0.25, dt=100 s -> r = {res_b.r:.5f} (estable={res_b.estable})")
    print(f"  t_obj = {res_b.t_objetivo:.1f} s, T(x=2) = {res_b.perfil_objetivo[len(res_b.x)//2]:.4f} °C")

    # Inciso c): dx = 0.25 m, dt = 100 s, borde derecho variable
    res_c = resolver_explicito(L, 0.25, 100.0, k, c, rho, t0_func, borde_izq, borde_der_var, 2.0, 200.0)
    idx_c = int(np.argmin(np.abs(res_c.x - 2.0)))
    print(f"\n[Inciso c] Borde derecho 250 - t/1000 -> r = {res_c.r:.5f}")
    print(f"  t_obj = {res_c.t_objetivo:.1f} s, T(1.75) = {res_c.perfil_objetivo[idx_c-1]:.4f} °C, T(2.00) = {res_c.perfil_objetivo[idx_c]:.4f} °C, T(2.25) = {res_c.perfil_objetivo[idx_c+1]:.4f} °C")

    # Validación SciPy (método de líneas)
    t_sp_ab, temp_sp_ab = referencia_scipy_mol(L, k, c, rho, t0_func, borde_izq, borde_der_fijo, 2.0, 200.0)
    t_sp_c, temp_sp_c = referencia_scipy_mol(L, k, c, rho, t0_func, borde_izq, borde_der_var, 2.0, 200.0)
    print(f"\n[SciPy solve_ivp ref continua]")
    print(f"  Borde fijo:     t = {t_sp_ab:.2f} s (T={temp_sp_ab:.4f} °C)")
    print(f"  Borde variable: t = {t_sp_c:.2f} s (T={temp_sp_c:.4f} °C)")

    generar_graficos(res_a, res_b, res_c, args.out_dir)
    print(f"\nGráficos guardados en: {args.out_dir}")


if __name__ == "__main__":
    main()
