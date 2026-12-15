"""Método Explícito para EDDP Hiperbólicas 1D (Ecuación de Onda).

Implementa el esquema de la cátedra (CLASE8_23.md, págs. 52-56):
- Velocidad de onda: c = sqrt(T * g / w)  (o parámetro c directo)
- Paso temporal con r = c * dt / dx <= 1 (óptimo r = 1 => dt = dx / c):
  * Primer paso (j=1) usando velocidad inicial v(x):
      u_i^1 = r^2/2 * (u_{i+1}^0 + u_{i-1}^0) + (1 - r^2) * u_i^0 + dt * v_i
      (para r = 1: u_i^1 = 0.5 * (u_{i+1}^0 + u_{i-1}^0) + dt * v_i)
  * Pasos siguientes (j >= 1):
      u_i^{j+1} = r^2 * (u_{i+1}^j + u_{i-1}^j) + 2*(1 - r^2) * u_i^j - u_i^{j-1}
      (para r = 1: u_i^{j+1} = u_{i+1}^j + u_{i-1}^j - u_i^{j-1})
"""

from __future__ import annotations

import argparse
from dataclasses import dataclass
from pathlib import Path
from typing import Callable

import matplotlib.pyplot as plt
import numpy as np


@dataclass
class ResultadoOnda:
    x: np.ndarray
    tiempos: np.ndarray
    u_hist: np.ndarray
    c: float
    dt: float
    r: float
    periodo_num: float | None
    frecuencia_num: float | None


def resolver_onda_1d(
    longitud: float,
    dx: float,
    c: float,
    u0_func: Callable[[np.ndarray], np.ndarray],
    v0_func: Callable[[np.ndarray], np.ndarray],
    n_pasos: int = 32,
    r: float = 1.0,
    u_izq: float = 0.0,
    u_der: float = 0.0,
    tol_periodo: float = 1e-6,
    dtype: type[np.floating] = np.float64,
) -> ResultadoOnda:
    """Resuelve la ecuación de onda 1D con extremos Dirichlet u(0,t)=u_izq, u(L,t)=u_der."""
    n_nodos = int(round(longitud / dx)) + 1
    x = np.linspace(0.0, longitud, n_nodos, dtype=dtype)
    dt = r * dx / c
    r2 = r**2

    u0 = np.array(u0_func(x), dtype=dtype)
    v0 = np.array(v0_func(x), dtype=dtype)
    u0[0] = u_izq
    u0[-1] = u_der

    hist = np.zeros((n_pasos + 1, n_nodos), dtype=dtype)
    hist[0] = u0

    # Primer paso (j = 1) eliminando nodo ficticio j = -1 con velocidad inicial v0
    u1 = np.zeros(n_nodos, dtype=dtype)
    u1[0], u1[-1] = u_izq, u_der
    u1[1:-1] = 0.5 * r2 * (u0[2:] + u0[:-2]) + (1.0 - r2) * u0[1:-1] + dt * v0[1:-1]
    hist[1] = u1

    # Pasos siguientes j >= 1
    for j in range(1, n_pasos):
        u_next = np.zeros(n_nodos, dtype=dtype)
        u_next[0], u_next[-1] = u_izq, u_der
        u_next[1:-1] = (
            r2 * (hist[j, 2:] + hist[j, :-2])
            + 2.0 * (1.0 - r2) * hist[j, 1:-1]
            - hist[j - 1, 1:-1]
        )
        hist[j + 1] = u_next

    tiempos = np.arange(n_pasos + 1, dtype=dtype) * dt

    # Detección de período completo: primer j > 0 donde ||u_j - u_0||_inf < tol_periodo
    periodo: float | None = None
    for j in range(2, n_pasos + 1):
        if np.max(np.abs(hist[j] - hist[0])) < tol_periodo:
            periodo = float(tiempos[j])
            break
    frec = (1.0 / periodo) if periodo is not None else None

    return ResultadoOnda(
        x=x,
        tiempos=tiempos,
        u_hist=hist,
        c=c,
        dt=dt,
        r=r,
        periodo_num=periodo,
        frecuencia_num=frec,
    )


def generar_graficos(res: ResultadoOnda, out_dir: Path) -> None:
    out_dir.mkdir(parents=True, exist_ok=True)

    # 1) Instantáneas de la cuerda durante medio ciclo y ciclo completo
    fig, ax = plt.subplots(figsize=(8, 4.8))
    for j in [0, 2, 4, 6, 8, 16]:
        if j < len(res.tiempos):
            ax.plot(res.x, res.u_hist[j], "o-", ms=4, label=f"iter {j} (t={res.tiempos[j]*1e3:.3f} ms)")
    ax.axhline(0.0, color="gray", lw=0.8)
    ax.set_xlabel("Posición x [cm]")
    ax.set_ylabel("Desplazamiento u(x, t) [cm]")
    ax.set_title("EDP Hiperbólica (Cuerda vibrante) — Perfiles en distintos pasos")
    ax.grid(True, alpha=0.3)
    ax.legend(fontsize=8.5)
    fig.tight_layout()
    fig.savefig(out_dir / "perfiles_cuerda_onda.png", dpi=150)
    plt.close(fig)

    # 2) Oscilación del nodo x = 20 cm en el tiempo
    idx_20 = int(np.argmin(np.abs(res.x - 20.0)))
    fig, ax = plt.subplots(figsize=(7.5, 4.2))
    ax.plot(res.tiempos * 1e3, res.u_hist[:, idx_20], "o-", color="#1f77b4", ms=4)
    ax.axhline(0.0, color="gray", lw=0.8)
    ax.set_xlabel("Tiempo t [ms]")
    ax.set_ylabel("u(x=20 cm, t) [cm]")
    ax.set_title("Oscilación temporal en x = 20 cm")
    ax.grid(True, alpha=0.3)
    fig.tight_layout()
    fig.savefig(out_dir / "oscilacion_nodo_20cm.png", dpi=150)
    plt.close(fig)


def main() -> None:
    parser = argparse.ArgumentParser(description="EDP Hiperbólica 1D (Ecuación de Onda)")
    parser.add_argument("--r", type=float, default=1.0, help="Número de Courant r = c*dt/dx (<= 1)")
    parser.add_argument("--n-pasos", type=int, default=20, help="Cantidad de pasos temporales")
    parser.add_argument("--out-dir", type=Path, default=Path(__file__).parent / "clase8-cuerda-banjo")
    args = parser.parse_args()

    # Parámetros de CLASE8_23.md (pág. 54): L=80 cm, masa=1.0 g, F=40 kgf, g=980 cm/s^2
    L = 80.0
    dx = 10.0
    fuerza_kg = 40.0
    masa_g = 1.0
    g_cgs = 980.0
    # T = 40 kgf = 40000 gf; densidad lineal w/g = (1 g / 80 cm) => c = sqrt(F_gf * g / (masa_g / L))
    c = float(np.sqrt((fuerza_kg * 1000.0 * g_cgs) / (masa_g / L)))

    u0_func = lambda x: np.where(x <= 20.0, 0.03 * x, (80.0 - x) / 100.0)
    v0_func = lambda x: np.zeros_like(x)

    res = resolver_onda_1d(L, dx, c, u0_func, v0_func, n_pasos=args.n_pasos, r=args.r)
    print(f"Velocidad de onda c = {res.c:.2f} cm/s ({res.c/100:.2f} m/s)")
    print(f"dx = {dx} cm, r = {res.r}, dt = {res.dt:.6e} s ({res.dt*1e3:.4f} ms)")
    print("\nPrimeras 7 iteraciones (comparar con CLASE8_23.md pág. 56):")
    for j in range(min(7, len(res.tiempos))):
        vals = " ".join(f"{v:6.2f}" for v in res.u_hist[j])
        print(f"  iter {j:2d}: {vals}")

    # Validación analítica: período fundamental T = 2*L / c, frecuencia f = c / (2*L)
    periodo_teorico = 2.0 * L / c
    frec_teorica = 1.0 / periodo_teorico
    print(f"\n[Numérico] Período = {res.periodo_num:.6e} s, Frecuencia = {res.frecuencia_num:.2f} Hz")
    print(f"[Analítico 2L/c] Período = {periodo_teorico:.6e} s, Frecuencia = {frec_teorica:.2f} Hz")

    generar_graficos(res, args.out_dir)
    print(f"\nGráficos guardados en: {args.out_dir}")


if __name__ == "__main__":
    main()
