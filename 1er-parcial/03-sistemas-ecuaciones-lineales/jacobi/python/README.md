# Método de Jacobi — Práctica en Python

Implementación configurable en [jacobi.py](jacobi.py) con parámetros equivalentes a los programas Fortran de la cátedra (`--tol`, `--max-iter`, `--dtype float32|float64`, `--stop diff|rel_diff|residuo`).

## Consigna vinculada: Guía 3 — Ejercicio 9

Fuente: [TP 03.pdf](../../../guias-y-practicas/TP%2003.pdf) y [Resolución Ej9G3- Ignacio- RvCarla_vc.md](../../../guias-y-practicas/Resoluci%C3%B3n%20Ej9G3-%20Ignacio-%20RvCarla_vc.md).

Sistema 6×6 con $x^{(0)} = 0$ y tolerancia $5 \cdot 10^{-6}$:

```text
 4 x1 - 2 x2        -   x4               =  0
   x1 + 4 x2 -   x3        -   x5        =  5
          x2 + 4 x3               -   x6 =  0
-  x1               + 4 x4 -   x5        =  6
      -   x2        -   x4 +   x5 -   x6 = -2
             -   x3        -   x5 + 4 x6 =  6
```

## Ejecuciones y análisis

1. **Dominancia diagonal vs. convergencia real:**
   - En la fila 5, $|a_{55}| = 1 < |-1| + |-1| + |-1| = 3$, por lo que **no es estrictamente diagonalmente dominante**.
   - Aun así converge porque el radio espectral de la matriz de iteración es $\rho(T_J) = 0.871495 < 1$ (la dominancia diagonal es condición suficiente, no necesaria).
   - Número de condición: $\text{cond}_\infty(A) = 54.0909$.

2. **Criterio de parada (`--stop diff` vs `--stop residuo`, `float64`, `tol=5e-6`):**
   ```bash
   uv run 1er-parcial/03-sistemas-ecuaciones-lineales/jacobi/python/jacobi.py --dtype float64 --stop diff
   ```
   - Corta en **95 iteraciones**, con error real $\|x - x_{\text{exacto}}\|_\infty = 2.780 \times 10^{-5}$ y residuo $1.028 \times 10^{-5}$.
   - Con `--stop residuo`: requiere **101 iteraciones**, deja residuo $4.506 \times 10^{-6}$ y error real $1.218 \times 10^{-5}$.

3. **Efecto de precisión (`--dtype float32 --tol 1e-8`):**
   ```bash
   uv run 1er-parcial/03-sistemas-ecuaciones-lineales/jacobi/python/jacobi.py --dtype float32 --stop diff --tol 1e-8 --no-plot
   ```
   - Corta en **119 iteraciones** con error real de $4.335 \times 10^{-7}$ (limitado por la mantisa de 23 bits de `REAL(4)` / `float32`).

- Solución exacta de referencia: `[2.6363636, 3.0113636, 0.2272727, 4.5227273, 9.4545455, 3.9204545]`
- Gráfico de convergencia: [convergencia_jacobi.png](convergencia_jacobi.png)
