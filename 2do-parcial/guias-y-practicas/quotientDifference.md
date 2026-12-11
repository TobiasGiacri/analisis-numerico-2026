<!-- Source: quotientDifference.pdf -->

<!-- Page 1 -->

Algoritmo Q-D (Quotient Difference)

Este Algoritmo permite obtener todas las raíces de un polinomio, es decir permite aproximar a todos
factores lineales y cuadráticos, en los cuales se pueda expresar un polinomio de grado n.
Dado un polinomio con coeficientes reales y completo, es decir con todos sus coeficientes
diferentes de cero, armaremos una tabla de valores, utilizando dos conjuntos de fórmulas, la
primera, para calcular los valores de la iteración cero, y la segunda, para calcular los valores de de
las demás iteraciones.
Para ésto utilizaremos el siguiente esquema iterativo :




                             Disposición de valores en la Tabla de QD




Ejemplo Numérico:

Dado un polinomio con coeficientes reales y completo, es decir con todos sus coeficientes
diferentes de cero, armaremos una tabla de valores, utilizando dos conjuntos de fórmulas, una para
calcular los valores de la iteración cero y otro para calcular los valores del resto de las
iteraciones. Dado el polinomio.

---

<!-- Page 2 -->

e0       q1            e1           q2            e2           q3            e3           q4        e4
           2                          0                          0                          0
 0                    -0.625                      -0.2                    -0.03125                   0
        1.375                       0.425                    0.16875                    0.03125
 0                  -0.19318                   -0.07941                   -0.00579                   0
       1.18182                    0.53877                    0.24237                    0.03704
 0                  -0.08807                   -0.03572                   -0.00088                   0
       1.09375                    0.59111                    0.27722                    0.03792
 0                   -0.0476                   -0.01675                   -0.00012                   0
       1.04615                    0.62196                    0.29384                    0.03804
 0                   -0.0283                   -0.00792                   -0.00002                   0
       1.01786                    0.64234                    0.30175                    0.03806
 0                  -0.01786                   -0.00792                   -0.00000                   0
           1                      0.65476                    0.30546                    0.03806
 0                  -0.01172                   -0.00173                   -0.00000                   0
       0.98828                    0.66647                    0.30719                    0.03806
 0                  -0.00791                    -0.0008                   -0.00000                   0
       0.98037                    0.67358                     0.3799                    0.03806
 0                  -0.00543                   -0.00036                   -0.00000                   0




                                          Método de Bairstow

Si el polinomio posee raíces complejas, se observa que los valores de las columnas de error, no se
aproximan a cero sino que presentan valores oscilantes. En este caso, para determinar los valores de
dichas raíces, es necesario recurrir al método de Bairstow. Éste algoritmo permite refinar el factor
cuadrático de un polinomio, es decir aquel que contiene raíces co-modulares ( de igual módulo ), ya
sean complejas o reales. Para ello partimos del siguiente conjunto de datos :




Partiendo de u0 = - an-1/an y v0 = - an-1/an , la idea consiste en obtener una sucesión de valores de ui y
vi cada vez mas aproximados, de forma tal, que una vez que se hayan obtenido con la exactitud
deseada, nos permitan hallar las raíces que conforman dicho factor cuadrático.

Para ello, hay que calcular en cada iteración los valores de qt y pt , para t = 0,1,2, ... ,n por medio de
las siguientes expresiones :

---

<!-- Page 3 -->

con los valores de qt y pt calculados, podemos obtener los valores de h y k , que son solución del
siguiente sistema de ecuaciones lineales :




y por último calculamos los nuevos valores de u y v, por medio de la siguiente expresión :




Este proceso se detiene cuando, en alguna m-ésima iteración obtenemos valores de qn y qn-1
menores que la cota de error deseada, en caso contrario, continuamos con el proceso de calcular
nuevos valores de q y p.


Consideraciones para el Trabajo Final :

Con respecto al tema planteado, el mismo ofrece varias alternativas para explorar

- Implementación del algoritmo y comparación con otros métodos de obtención de raíces de
polinomios vistos en la asignatura.

- Este método requiere que todos los coeficientes del polinomio sean diferentes de cero y que las
raíces del mismo posean una separación adecuada por lo que es necesaria la implementación de
métodos de preprocesamiento de ciertos polinomios para lograr este objetivo.

Para cualquier consulta con respecto a este tema comunicarse con Francisco Lizarralde por medio
de la mensajería del Campus.
