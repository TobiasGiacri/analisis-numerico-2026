<!-- Source: totalizador.docx (imágenes embebidas, Moodle 12/07/2022 09:11-09:14, Gastón Aristizabal) -->
# Totalizador / Final — 12 de julio de 2022 (Gastón Aristizabal)

## Pregunta 1 — Sistemas de Ecuaciones Lineales y Refinamiento Iterativo (50,00 pts)

Al resolver el siguiente Sistema de Ecuaciones Lineales:

```text
A(1,1) =  3.2   A(1,2) = -2.1   A(1,3) =  8.1
A(2,1) =  5.2   A(2,2) = -3.7   A(2,3) =  2.6
A(3,1) =  1.2   A(3,2) =  0.3   A(3,3) = -1.4

b(1,1) =  9.2
b(2,1) =  7.5
b(3,1) = -2.7
```

Se obtuvo la siguiente solución aproximada:

```text
x(1,1) = -0.7
x(2,1) = -2.4
x(3,1) =  0.7
```

1. Calcule el residuo correspondiente a dicha solución.
2. Exprese el sistema que permita refinar iterativamente dicha solución y resuelva dicho sistema.
3. Calcule el nuevo valor de `x` y vuelva a calcular el residuo correspondiente.
4. Repita el proceso del inciso 3 y analice los resultados obtenidos.

> **Nota:** Utilice variables de tipo `REAL(8)` en todos los cálculos y transcriba los resultados con todos los decimales obtenidos.

---

## Pregunta 2 — Aproximación de Funciones (50,00 pts)

Dado el siguiente **conjunto de puntos**:

```text
1.0000  -54.4021
1.1250  -23.3442
1.2500    3.3189
1.3750   14.2063
1.5000    6.6289
1.6250   -4.8844
1.7500  -17.5904
1.8750  -23.1347
2.0000  -28.9731
2.1250  -22.1449
2.2500  -19.0482
2.3750  -15.5424
2.5000  -12.1088
2.6250   -8.9885
2.7500   -6.2787
2.8750   -3.9966
3.0000   -0.1174
```

1. Elija un método de aproximación que verifique que `F(x_i) = P(x_i)` y calcule los coeficientes del polinomio `P(x)`. Transcriba los coeficientes obtenidos y justifique la elección del método.
2. Calcule y transcriba los coeficientes del polinomio de **mínimos cuadrados** que mejor aproxime a los datos. Justifique numéricamente por qué considera que es la aproximación óptima.
3. Realice un sólo gráfico en el que se observen los datos (puntos) y las aproximaciones de ambos polinomios (Adjunte el archivo gráfico).
