<!-- Source: final cande 6 de agosto 2024.docx (incluye transcripción completa de las imágenes embebidas) -->
# Final — 6 de agosto de 2024 (Cande)

## Ejercicio 1 — Integración Numérica (Pintura / Trapecios y Simpson 1/3)

Se desea realizar un recubrimiento con una pintura protectora sobre la superficie encerrada por el siguiente conjunto de puntos y el eje x (considere que los valores están expresados en metros):

| X | Y |
|---|---|
| 1.0000 | 63.3189 |
| 1.2500 | 44.4021 |
| 1.5000 | 16.6289 |
| 1.7500 | -17.5904 |
| 2.0000 | -23.9731 |
| 2.2500 | -19.0482 |
| 2.5000 | -12.1088 |
| 2.7500 | 4.2787 |
| 3.0000 | 2.1174 |

1. Realice un gráfico aproximado de los datos uniéndolos por líneas rectas y sombree el área a cubrir. (Adjunte el gráfico)
2. Calcule el valor del **área encerrada** por el siguiente **conjunto de puntos** aplicando únicamente el método de **TRAPECIOS**, tratando de cometer **mínimo error posible**. Explique el procedimiento utilizado para realizar dicho cálculo.
3. Sería posible realizar el cálculo de dicha área utilizando el método de **1/3 de SIMPSON** ? Explique en detalle como realizaría el cálculo de la misma.

### Resolución / Notas originales del alumno
Lo hice creando un archivo `.txt` con los puntos y chatgpt hizo esto:

```gnuplot
set grid
set xlabel 'X'
set ylabel 'Y'
set title 'Gráfico con Área Sombreada'
set style line 1 lc rgb 'blue' lt 1 lw 2
set style fill solid 0.2 border -1
plot 'puntos_pintura' using 1:2 with lines linestyle 1 title 'Datos', \
'' using 1:2 with filledcurves above y=0 linestyle 1 notitle
```

Abri gnuplot, abri el archivo de puntos y pegue el script anterior y me grafico.

---

## Ejercicio 2 — Ecuaciones Diferenciales Ordinarias (Sistema de Lorenz)

El siguiente sistema de ecuaciones diferenciales ordinarias representa un modelo atmosférico simplificado para estudiar el fenómeno de convección.

- `x' = -s*x + s*y`
- `y' = -x*z + r*x - y`
- `z' = x*y - b*z`

Siendo `s = 10`, `r = 28` y `b = 8.0/3.0`. Valores iniciales: `x(0) = 1.3`, `y(0) = 2.4`, `z(0) = 2.8`.

Determine el valor de `h` más adecuado en cada caso y explique cuál fue su criterio de elección.
Simule el sistema para `0 <= t <= 40.0`.

1. Realice dos gráficos: **y en función de x** e **y en función de z**. (Adjunte el gráfico, el código y el script utilizado)
2. Grafique (en un mismo gráfico) los errores de todas las variables luego de resolver por Runge-Kutta-Fehlberg utilizando un **paso h fijo de 0.1** (Adjunte el gráfico y el código utilizado)
3. Grafique el mayor error en valor absoluto de todas las variables luego de resolver por Euler Modificado utilizando una **estrategia de ajuste de paso** para que los errores en las variables sean inferiores a una **tolerancia de 10^-4**. (Adjunte el gráfico y el código utilizado)
4. Analice los valores absolutos de error obtenidos en los incisos 2 y 3. Exprese sus conclusiones al respecto.

> **Nota:** Adjunte los archivos arrastrando y tirando en la caja correspondiente (maximice su pantalla para verla). No se aceptarán archivos por otro medio.

**Comentario de corrección:** 1. Correcto. 2. Incorrecto. No explica cómo obtuvo ese resultado. 3. Incorrecto.

---

## Ejercicio 3 — Teórico (15,00 pts)

Marque **sólo** las afirmaciones que considere **correctas** (Seleccione una o más de una):

- [x] **a.** Una variable de tipo REAL sólo permite almacenar valores discretos dentro de un rango determinado.
- [x] **b.** El método de Bisección controla si se cumple que `|f(x_i)|` es menor o igual que una cota de error establecida previamente.
- [x] **c.** El método de refinamiento iterativo permite mejorar la exactitud de la solución obtenida por el método de Gauss.
- [ ] **d.** El método de Newton-Rapshon no permite calcular raíces complejas.
- [ ] **e.** El método de Newton Modificado para sistemas de ecuaciones no lineales puede divergir si el punto de partida está alejado de la solución.
- [x] **f.** El método de spline cúbico permite aproximar un conjunto de puntos por medio de un polinomio de tercer grado.

*(Las casillas `[x]` reflejan lo marcado en la captura de la alumna.)*

**Comentario de corrección:** Dos respuestas correctas y dos incorrectas.

---

## Ejercicio 4 — Teórico (15,00 pts)

Marque **sólo** las afirmaciones que considere **correctas** (Seleccione una o más de una):

- [ ] **a.** El método de Punto Fijo Sistemático permite hallar las raíces de un sistema de ecuaciones no lineales sólo si el determinante de la matriz Jacobiana, evaluada en los valores iniciales, es diferente de cero.
- [ ] **b.** La factorización Crout utiliza el mismo espacio que la matriz original porque no es necesario almacenar los valores de la diagonal de L.
- [x] **c.** El método de Thomas es una forma particular del método de Gauss para sistemas tri-diagonales.
- [x] **d.** El método de Gauss-Jordan puede no converger si la matriz no es estrictamente diagonalmente dominante.
- [ ] **e.** La factorización Cholesky utiliza el mismo espacio que la matriz original porque no es necesario almacenar los valores de la diagonal de L.
- [ ] **f.** No es posible calcular el valor de la integral numérica por el método de Romberg si los puntos dato tienen valores positivos y negativos.

*(Las casillas `[x]` reflejan lo marcado en la captura de la alumna.)*

**Comentario de corrección:** Dos respuestas correctas y dos incorrectas.
