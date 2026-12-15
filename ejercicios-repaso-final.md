# Ejercicios clave para repasar antes del Final

Lista de ejercicios seleccionados (resueltos por cátedra o de parciales/guías avanzadas) para practicar en Python antes del examen final.

---

## 1. Sistemas de Ecuaciones Lineales — Métodos Directos

- **Parcial SEL (Gauss, Inversa, Condición y Sensibilidad)**
  - **Fuente:** `1er-parcial/parciales-anteriores/Ejercicio Resuelto de Parcial- SEL-V2.md` (incisos **a, b, c**) — Ing. Ezequiel Ayarzabal (UNMdP).
  - **Qué evalúa:** pivoteo por diagonal casi nula (`0.2`, `0.1`, `0.2`), triangulación de Gauss, cálculo de inversa $A^{-1}$ y verificación ($A \cdot A^{-1} = I$), cálculo del número de condición ($\text{cond}_M(A)$) y cota de perturbación aceptable para no superar el `1.7%` de variación en $X$.
- **Guía 3 — Ejercicio 1 (Gauss y Gauss-Jordan con Pivoteo Parcial)**
  - **Fuente:** `1er-parcial/guias-y-practicas/Ejercicio Resuelto Guía TP N°3 - 1.md` y `1er-parcial/guias-y-practicas/TP 03.pdf`.
  - **Qué evalúa:** triangulación de Gauss vs diagonalización de Gauss-Jordan y necesidad del pivoteo parcial.

---

## 2. Sistemas de Ecuaciones Lineales — Métodos Indirectos (Jacobi, Gauss-Seidel, SOR)

- **Parcial SEL (Jacobi por residuo vs diferencia, y Gauss-Seidel)**
  - **Fuente:** `1er-parcial/parciales-anteriores/Ejercicio Resuelto de Parcial- SEL-V2.md` (incisos **d, e, f**) — Ing. Ezequiel Ayarzabal (UNMdP).
  - **Qué evalúa:** reordenamiento/pivoteo previo obligatorio para evitar ceros/valores chicos en la diagonal y lograr convergencia, diferencia entre cortar por residuo (`|r| < 5e-4`) vs cortar por diferencia (`|X_i - X_{i-1}| < 5e-4`), evolución del residuo con Gauss-Seidel y comparación con SOR (`ω`).

---

## 3. Sistemas de Ecuaciones No Lineales (Punto Fijo Sistemático, Newton, Newton Modificado / Quasi-Newton)

- **Final — Sistemas No Lineales: $\Phi(X)$, elección de $X_0$ y Verdadero/Falso conceptuales**
  - **Fuente:** `finales/Ejercicios de Final resueltos.md` (preguntas **7, 12, 13** y ejercicio **10**; también en `finales/Ejercicios de Final resueltos.pdf`), con resolución incluida en el mismo archivo.
  - **Qué evalúa:** construcción de $\Phi(X) = X - \Lambda F(X)$ con $\Lambda = [F'(X_0)]^{-1}$, condición de no singularidad de $F'(X_0)$ ($\det(F'(X_0)) \neq 0$), cercanía a la raíz elegida, y comparación teórica de convergencia/iteraciones entre Punto Fijo Sistemático, Newton y Newton Modificado (Quasi-Newton).

---

## 4. Ecuaciones Diferenciales en Derivadas Parciales (Explícito, Crank-Nicolson, Elípticas, Hiperbólicas)

- **Final — EDDP Parabólica 3D: estabilidad ($r \le 1/6$) y comparación Explícito vs. Implícito**
  - **Fuente:** `finales/Ejercicios de Final resueltos.md` (líneas **177–280**; también en `finales/Ejercicios de Final resueltos.pdf`), con resolución incluida en el mismo archivo.
  - **Qué evalúa:** extensión de la discretización por diferencias finitas a 3D ($\Delta x = \Delta y = \Delta z = h$), condición de estabilidad y simplificación en 3D ($r \le 1/6$), y comparación de orden de error, estabilidad y costo computacional entre método explícito ($O(\Delta t, h^2)$) e implícito / Crank-Nicolson ($O(\Delta t^2, h^2)$).

---

## 5. Aproximación de Funciones (Mínimos Cuadrados, Lagrange, Diferencias Finitas, Splines Cúbicos)

- **Final — Splines Cúbicos (frontera mixta), Mínimos Cuadrados vs. Interpolación y Lagrange**
  - **Fuente:** `finales/Ejercicios de Final resueltos.md` (V/F **6, 8, 14** y preguntas **4** y **8**, líneas **47–90, 167–195, 313–318**; también en `finales/Ejercicios de Final resueltos.pdf`), con resolución incluida en el mismo archivo.
  - **Qué evalúa:** diferencia entre aproximación (Mínimos Cuadrados) e interpolación (Lagrange/Splines), criterio de selección de grado por varianza al cuadrado $\sigma^2(n)$ vs. RMS mínimo, condiciones de continuidad $C^2$ y frontera mixta (sujeta + libre) en Splines Cúbicos, y comparación de costo computacional y suavidad entre Spline y Lagrange.

---

## 6. Integración Numérica (Trapecios, 1/3 y 3/8 de Simpson, Romberg)

- **Final — Newton-Cotes cerradas vs. Romberg (orden de error y restricciones de subintervalos)**
  - **Fuente:** `finales/Ejercicios de Final resueltos.md` (pregunta **13**, líneas **423–426**, y V/F de Romberg/Simpson en `2do-parcial/parciales-anteriores/grupo 4 c6.md`, Pregunta 1).
  - **Qué evalúa:** fundamento teórico de las fórmulas cerradas de Newton-Cotes ($n=1, 2, 3$ y por qué no grados mayores), igualdad de orden $O(h^4)$ entre 1/3 y 3/8 de Simpson, requisitos sobre $N$ ($N$ par vs. múltiplo de 3) y cómo Romberg combina Trapecios + Extrapolación de Richardson.
