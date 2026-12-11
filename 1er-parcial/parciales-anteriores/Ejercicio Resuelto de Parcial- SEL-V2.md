<!-- Source: Ejercicio Resuelto de Parcial- SEL-V2.pdf -->

<!-- Page 1 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto
                                                                                Ejemplo de Parcial
Tema: Solución Numérica de Sistemas de Ecuaciones Lineales

Ejercicio Ejemplo de Parcial

El siguiente sistema representa una estructura reticulada perteneciente al techo de un
estadio. B corresponden a las fuerzas externas, A contiene las constantes relacionadas con
la rigidez de la estructura y X contiene las fuerzas generadas sobre cada una de estas barras.
Para dimensionar la estructura es necesario conocer qué fuerza actúa sobre cada barra, es
decir, se requiere conocer X. (A * X = b).

A=                                       B=
 0.2      9       7    -1    1           -19
 -6      0.1     -8     7    -8          -71
 -4      -6      0.2   -8    -7           39
  7       2       2     3    -9           17
  9       5       5    -7    2           -71

    a) Obtenga el vector solución X del sistema mediante el método de Gauss. Indique las
       modificaciones realizadas sobre el sistema, en el caso que fuera necesario.

    b) Obtenga la matriz inversa de A. ¿Cómo puede asegurar que la matriz inversa
       obtenida es la correcta?

    c) Con las modificaciones necesarias obtenga el número de condición. Calcule el error
       aceptable en la medición de los coeficientes de la matriz A si se quiere asegurar que
       la perturbación no afecte más de 1.7 % en la solución X. Indique qué norma utilizó
       para el cálculo del número de condición.

    d) Obtenga el vector solución X del sistema mediante el método de Jacobi asegurando
       que |r|< 5x10-4. Indique las modificaciones realizadas sobre el sistema, en caso de
       ser necesario. Indique la cantidad de iteraciones necesarias para encontrar la
       solución y la norma del vector residuo en las ultimas dos iteraciones.

    e) Obtenga el vector solución X del sistema mediante el método de Jacobi asegurando
       que |Xi – Xi-1| < 5x10-4. Indique las modificaciones realizadas sobre el sistema, en
       caso de ser necesario. Indique la cantidad de iteraciones necesarias para encontrar la
       solución y la norma del vector residuo en las ultimas dos iteraciones.

    f) Grafique la evolución de la norma del vector residuo en función del número de
       iteraciones utilizando el método de Gauss-Seidel.

A continuación, se resuelven los incisos a, b y c y se dejan propuestos para resolver los
incisos d, e y f.




   Ing. Ezequiel Ayarzabal                              Facultad de Ingeniería – UNMdP - 2020

---

<!-- Page 2 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto
                                                                                    Ejemplo de Parcial
Resolución

Antes de comenzar con la resolución del sistema de ecuaciones hay que identificar si es o
no necesario realizar alguna modificación sobre la matriz de coeficientes A. Ahora bien, a
qué nos referimos con realizar modificaciones sobre la matriz? El ejercicio nos solicita
utilizar para la resolución los métodos de Gauss (método directo), Jacobi y Gauss-Sidel
(métodos indirectos). En estos métodos los valores de la diagonal de la matriz A son
utilizados como pivotes y, por lo tanto, surge naturalmente que debemos asegurarnos que
sean distintos de cero. Además de lo dicho anteriormente, hay que considerar que se debe
buscar que los elementos de mayor valor absoluto se encuentren sobre la diagonal. El
objetivo, en este caso, es evitar la amplificación de los errores producidos por trabajar con
aritmética finita. Finalmente, para suplir los inconvenientes mencionados, contamos con las
estrategias de pivoteo. Las más utilizadas son el pivoteo parcial por filas, o por columnas y
el pivoteo total.

Una vez dicho esto, volvamos a analizar el sistema de ecuaciones:

                                    0.2    9     7    -1   1
                                    -6    0.1   -8    7    -8
                          A=        -4    -6    0.2   -8   -7
                                     7     2     2    3    -9
                                     9     5     5    -7   2

Se aprecia rápidamente que sobre la diagonal de la matriz contamos con valores pequeños y
que, además, en ningún caso los pivotes son los mayores en valor absoluto. En este caso
con realizar un pivoteo parcial por filas es posible ubicar los mayores valores sobre la
diagonal.

En general, el pivoteo podría ser realizado de forma manual o bien, contar con una función
dentro del código que se encargue de hacerlo de manera automática.

●    La forma manual consta en operar con la matriz intercambiando filas para luego
     ingresar al código la matriz ya pivoteada.

●    En el caso de pivoteo automático, se ingresaría la matriz tal y como se presenta en el
     ejercicio y la función pivoteo obtendría la matriz con las modificaciones
     correspondientes. De más está decir que la función de pivoteo automático debe ser
     programada e incorporada al código de cada uno de los métodos. Para aquellos que
     decidan tomar esta vía, tengan en cuenta que dicha función simplemente consta en
     buscar el mayor valor primer columna y, al encontrarlo, envía la fila completa a la
     primera fila. En la matriz de este ejercicio, la fila 5 sería ubicada como fila 1. Una vez
     hecho esto, la función debería volver a buscar el siguiente mayor valor comenzando
     desde la columna 2 e ignorando la fila que ya fue ubicada en el primer lugar. En el caso
     de ejemplo, debería buscar el mayor valor de entre 9, 0.1, -6 y 2. Claro está que la fila
     que contiene el 9 será ubicada como segunda fila. Procediendo de igual forma se
     reordenará la matriz completa.




    Ing. Ezequiel Ayarzabal                                 Facultad de Ingeniería – UNMdP - 2020

---

<!-- Page 3 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto
                                                                                    Ejemplo de Parcial
Para el caso de ejemplo, el pivoteo manual es simple de realizar puesto que se trata de una
matriz de 5x5. En el caso de sistemas de 20x20 no sería tan simple. Aun más difícil sería
para sistemas de 1000x1000 o de mayor dimensión. En otras palabras, es recomendable que
se tomen el tiempo de programar la función pivoteo.

Dicho esto, la matriz resultante luego de aplicar el pivoteo sería:

                                     9     5     5    -7   2
                                    0.2    9     7    -1   1
                         A=         -6    0.1   -8    7    -8
                                    -4    -6    0.2   -8   -7
                                     7     2     2    3    -9

Llego a este punto podríamos comenzar con la resolución en sí de ejercicio.

Sea cual fuere el camino que eligen para el pivoteo, les comento a modo de recomendación
que ingresen la matriz al código de la siguiente manera dentro del código:




De igual forma podrían ingresar el vector o matriz de términos independientes.

Esto evita o reduce los errores de tipeo. En muchos casos deciden solicitar los coeficientes
por teclado al ejecutar el programa y esto conlleva a cometer errores que son difíciles de
detectar. Además, el ingresar los coeficientes en el código les permitirá ahorrar mucho
tiempo en la resolución.

a) Obtenga el vector solución X del sistema mediante el método de Gauss. Indique
   las modificaciones realizadas sobre el sistema, en el caso que fuera necesario.

Con indicar lo siguiente estaría respondido el hecho de indicar las modificaciones
realizadas sobre el sistema:

Fue necesario aplicar un pivoteo parcial a fin de ubicar los mayores valores absolutos
sobre la diagonal. Para ello, se realizó un pivoteo parcial por filas. La matriz resultante es
la siguiente:
                                 9     5     5 -7 2
                                0.2    9     7 -1 1
                       A=       -6 0.1 -8 7 -8
                                -4    -6 0.2 -8 -7
                                 7     2     2    3 -9
Esta matriz se utilizará de entrada para todos los métodos de resolución solicitados en los
diferentes ítems del ejercicio.



   Ing. Ezequiel Ayarzabal                                  Facultad de Ingeniería – UNMdP - 2020

---

<!-- Page 4 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto
                                                                                Ejemplo de Parcial


Una vez que contemos con la matriz pivoteada sólo resta llamar a la función Gauss para
resolver el sistema. No nos centraremos en el código puesto que ya fue presentado en el
módulo de la teoría. Ver el documento “Transparencias CLASE 5 (2020)" en el campus de
la cátedra.

Finalmente, utilizando el método de Gauss se obtiene la siguiente solución:

         X( 1)= -2.6535
         X( 2)=-15.6069
         X( 3)= 18.7389
         X( 4)= 8.8839
         X( 5)= -0.2954

A modo de aclaración, no es necesario este nivel de detalle para resolver la consigna del
punto a). Con indicar lo remarcado en cursiva es suficiente, es decir, con las modificaciones
realizadas sobre la matriz y presentar los resultados.

b) Obtenga la matriz inversa de A. ¿Cómo puede asegurar que la matriz inversa
   obtenida es la correcta?

Es posible hallar la inversa de una matriz por medio del método de Gauss-Jordan.
Simplemente se ingresan tantos versores como sea el orden de la matriz y se aplica el
método a todos los sistemas simultáneamente. Como la solución de cada sistema
corresponde a cada una de las columnas de la matriz inversa, al finalizar el proceso de
diagonalización, se obtendrá la matriz inversa completa.

Siguiendo lo explicado anteriormente, utilizando el método de Gauss-Jordan se obtiene la
matriz inversa de A:

         | 0.05648 -0.06411 -0.01104 -0.03511 0.04255 |
         | 0.08847 0.05866 0.09510 -0.01812 -0.04426 |
A-1=    | -0.12977 0.07281 -0.12393 0.02287 0.07162 |
         | -0.09928 0.00616 -0.04319 -0.05443 0.05935 |
         | 0.00165 -0.01860 -0.02939 -0.04440 -0.05216 |
Una manera de corroborar si la inversa que obtuvieron es la correcta, pueden
multiplicarla por la matriz A. Si es correcta, deberían obtener como resultado la matriz
identidad.

Nuevamente, con indicar lo que está en cursiva, el ejercicio estaría resuelto y completo.

En este punto les recomiendo que, además de calcular la inversa, aprovechen y calculen la
norma de la matriz A y de su inversa y el número de condición. En mi caso extraigo todos
estos datos en un archivo txt. Además, a fin de corroborar no estaría de más que les
devuelva la matriz A. Como ejemplo les dejo qué contiene el archivo de salida que genero
cuando obtengo la matriz inversa:




   Ing. Ezequiel Ayarzabal                              Facultad de Ingeniería – UNMdP - 2020

---

<!-- Page 5 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto
                                                                               Ejemplo de Parcial




c) Con las modificaciones necesarias obtenga el número de condición. Calcule el
   error aceptable en la medición de los coeficientes de la matriz A si se quiere
   asegurar que la perturbación no afecte más de 1.7 % en la solución X. Indique
   qué norma utilizó para el cálculo del número de condición.

Para obtener el número de condición primero deben obtener la norma de la matriz A y de su
inversa. En mi caso utilicé la norma de máximo o norma M. El número de condición
obtenido es el siguiente:

         Norma de Matriz A = 29.10000
         Norma de Matriz Inversa de A = 0.42100
         Número de Condición (A) = 12.25101

Para el cálculo del error aceptable en la medición de los coeficientes de la matriz A se
cuenta con:




En el caso en cuestión, se quiere asegurar que la perturbación no afecte más de 1.7 % en la
solución X. Por lo tanto, ||ΔA||/||A|| ≤1.7% / 12.25101= 0.13876%.




   Ing. Ezequiel Ayarzabal                             Facultad de Ingeniería – UNMdP - 2020
