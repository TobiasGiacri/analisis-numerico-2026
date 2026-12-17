<!-- Source: final numérico 1.jpg, 2.jpg, 3.jpg, 4.jpg, 5.jpg (sin fecha visible en las capturas; archivos de julio 2024) -->
# Final — Sin fecha confirmada (capturas de Moodle)

## Pregunta 1 — Teórico (15,00 pts, `final numérico 1.jpg`)

Seleccionar las opciones que consideres verdaderas:

- [ ] **a.** En el método de Newton-Raphson una condición de convergencia es que la recta tangente en el punto del intervalo de mínima pendiente cruce al eje x dentro del intervalo de convergencia.
- [ ] **b.** El método de 3/8 Simpson calcula el valor numérico de una integral definida, a partir de la integral de un polinomio interpolante que podría ser un spline cúbico.
- [ ] **c.** En una variable `REAL(8)` puede almacenarse cualquier valor real dentro de un rango determinado por un valor máximo y un valor mínimo, positivos y negativos.
- [ ] **d.** Para poder utilizar el método de Punto Fijo Sistemático para resolver sistemas de ecuaciones no lineales, es necesario asegurarse que la matriz jacobiana evaluada en los valores iniciales, sea inversible.
- [ ] **e.** Las limitaciones de aplicación del método de Lagrange pueden evitarse si se utiliza el método de Newton divididas.
- [ ] **f.** En una EDDP Parabólica, resuelta por el método explícito, siempre se logra estabilidad en la resolución si el valor de `r < 1/2`.

---

## Pregunta — Código Fortran: Euler Modificado (`final numérico 2.jpg`)

Marque únicamente los fragmentos de código que implementan **correctamente** el método de Euler Modificado:

- [x] **a.**
```fortran
SUBROUTINE EulerModificado(v, h, n)
REAL(8), DIMENSION(0:n) :: vp, v
INTEGER n
REAL(8) h
  vp = v_prima(v)
  v = v + h*(vp + v_prima(v + h*vp)/2.0)
END SUBROUTINE
```
- [x] **b.**
```fortran
SUBROUTINE EulerModificado(v, h, n)
REAL(8), DIMENSION(0:n) :: v
INTEGER n
REAL(8) h
  v = v + h*(v_prima(v) + v_prima(v + h*v_prima(v)))/2.0
END SUBROUTINE
```
- [x] **c.**
```fortran
SUBROUTINE EulerModificado(v, h, n)
REAL(8), DIMENSION(0:n) :: vp, v
INTEGER n
REAL(8) h
  vp = v_prima(v)/2.
  v = v + h*(vp + v_prima(v+h*vp*2)/2)
END SUBROUTINE
```
- [ ] **d.**
```fortran
SUBROUTINE EulerModificado(v, h, n)
REAL(8), DIMENSION(0:n) :: vp, v
INTEGER n
REAL(8) h
  vp = v_prima(v)
  v = v + h*v_prima(v+vp*h/2)
END SUBROUTINE
```
- [ ] **e.**
```fortran
SUBROUTINE EulerModificado(v, h, n)
REAL(8), DIMENSION(0:n) :: vp, v
INTEGER n
REAL(8) h
  vp = v_prima(v)
  v = v + h*vp + h*v_prima(v + h*vp)/2.0
END SUBROUTINE
```

*(Las casillas `[x]` reflejan lo marcado en la captura.)*

---

## Pregunta — Teórico (`final numérico 3.jpg`)

Seleccione las afirmaciones verdaderas (Seleccione una o más de una):

- [x] **a.** Las representaciones binarias, son discretas.
- [ ] **b.** No tiene sentido aplicar el refinamiento iterativo en los métodos indirectos para la resolución de ecuaciones lineales. Se aplican en métodos directos.
- [ ] **c.** Siendo `A`, `B` y `C` tres vectores reales de 10 elementos definidos en FORTRAN como: `REAL A(10), B(10), C(10)`; no es posible hacer la siguiente asignación: `C = A*B(2)` ya que solo está permitido hacer operaciones entre vectores.
- [ ] **d.** `GNUPLOT` es una orden de FORTRAN que permite hacer gráficos.
- [ ] **e.** Todos los valores reales pueden ser representados en binario si se tienen muchos dígitos.

*(Las casillas `[x]` reflejan lo marcado en la captura.)*

---

## Pregunta — Sistemas de Ecuaciones Lineales (`final numérico 4.jpg`)

Dado el siguiente sistema de ecuaciones lineales:

```text
 32 x1 - 63 x2 + 37 x3         = -77
-30 x1 + 14 x2                 =  -3
                 12 x3 - 36 x4 = -34
         23 x2 - 76 x3 + 55 x4 =   6
```

**a)** Obtenga el vector solución del sistema propuesto utilizado un método directo adecuado para este caso. Indique el método utilizado y justifique su elección.
**b)** Realice una iteración de refinamiento de la solución. Compare la `|r|` entre las dos soluciones obtenidas.
**c)** Invierta la matriz mediante la utilización de una método indirecto. Indique método utilizado y describa que debió hacer la hallar la solución.

---

## Pregunta — EDP Hiperbólica (`final numérico 5.jpg`)

Una cuerda de `1,5 m` se encuentra tensada y con una posición inicial dada por los valores indicados:

```text
x: 0   0.1  0.2  0.3  0.4  0.5  0.6  0.7  0.8  0.9  1   1.1  1.2  1.3  1.4  1.5
U: 0   40   80   120  110  100  90   80   70   60   50  40   30   20   10   0
```

Considere que la ecuación diferencial: `d^2U / dt^2 = d^2U / dx^2`

**a.** Plantee y transcriba una ecuación de discretización de la ecuación a derivadas parciales para todos los `t > 0` y obtenga un valor de `Delta t` adecuado. Las velocidades son nulas para todos los nodos.
**b.** Obtenga el tiempo en el cual la cuerda pasa por primera vez por el centro (`U = 0`) en la posición `x = 0.30`.
**c.** Calcule nuevamente el inciso b) pero reduciendo el valor de `Delta t`, a `1/4` del obtenido en a). Indique si debió hacer algún cambio en la discretización utilizada.
