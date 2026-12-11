<!-- Source: TRABAJO FINAL.pdf -->

<!-- Page 1 -->

TRABAJO FINAL
        ALGORITMO QUOTIENT DIFFERENCE
                  GRUPO 12
    AGÜERO MARCOS, ALEJANDRO OLAVE MIKEL, CORTEZ CAMILA BELEN,
                     PEREA ROBERTO AGUSTIN

    1. Introducción
El objetivo del siguiente informe es implementar el algoritmo Q-D (quotient Difference) para
calcular las raíces de un polinomio con coeficientes reales y completos. Por otro lado, en el
caso de que el polinomio tiene raíces complejas, se implementará el método de Bairstow. En
el caso de ser requerido, se implementará un preprocesamiento del polinomio para que
cumpla las condiciones necesarias para poder analizarlo. Finalmente se comparará los
resultados obtenidos con otros métodos de obtención de raíces.

    2. Algoritmo Quotient Difference
Este método sirve para aproximar todos los factores lineales y cuadráticos, en los cuales se
puede expresar un polinomio de grado n; se necesita que todos los coeficientes de dicho
polinomio sean diferentes a cero. De esta forma es posible calcular las raíces del polinomio.

                                                  𝑛         𝑛−1
Sea el polinomio real de grado n: 𝑝(𝑥) = 𝑎𝑛𝑥 + 𝑎𝑛−1𝑥              +... + 𝑎0 tal que 𝑎𝑘 ≠ 0 para
todo 𝑘 = 𝑛, 𝑛 − 1, ..., 0.

Las fórmulas de resolución utilizadas para calcular los valores requeridos de la iteración cero
son:




Para el resto de las iteraciones se utiliza:




A partir de las ecuaciones mostradas anteriormente se forma la siguiente tabla:

---

<!-- Page 2 -->

Los valores de las raíces irán convergiendo a un valor real, en la columna qi. Por otro lado, el
valor del error en la columna ei tenderá a cero. Si los valores oscilan, las raíces buscadas son
complejas y se debe recurrir al método de Bairstow.

   3. Método Bairstow
Permite refinar el factor cuadrático de un polinomio, es decir aquel que contiene raíces
co-modulares (de igual módulo), ya sean complejas o reales. Para esto es necesario conocer:

                                                                    𝑛            𝑛−1
  I.   El polinomio que contiene el factor cuadrático: 𝑝(𝑥) = 𝑎𝑛𝑥 + 𝑎𝑛−1𝑥              +... + 𝑎0
                                          2
 II.   El factor cuadrático aproximado 𝑥 − 𝑢 * 𝑥 − 𝑣
III.   Una cota para el error ε

El factor cuadrático se obtiene de la siguiente manera; siendo la iteración m-ésima de QD
donde la columna ei fluctua:




                                                                                  (𝑚)        (𝑚)
Cuando el proceso ya está estabilizado, m grande, se puede aproximar: 𝑢 = 𝑞𝑖             + 𝑞𝑖+1 y
       (𝑚−1)      (𝑚)
𝑣 = 𝑞𝑖         * 𝑞𝑖+1 luego es posible implementar el algoritmo de Bairstow.


       3.1 Algoritmo de Bairstow
                                                                        −𝑎𝑛−1             −𝑎𝑛−1
Se realiza un refinamiento del factor cuadrático partiendo de 𝑢0 =       𝑎𝑛
                                                                                y 𝑣0 =     𝑎𝑛
                                                                                                  , de
esta forma se obtiene una sucesión de valores de ui y vi cada vez más aproximados hasta
obtener las raíces del factor cuadrático.

---

<!-- Page 3 -->

En cada iteración es necesario calcular los valores de qt y pt para t = 0,1,2, …,n utilizando las
siguientes ecuaciones:
      𝑞𝑡 = 𝑎𝑡 + 𝑢𝑚 * 𝑞𝑡−1 + 𝑣𝑚 * 𝑞𝑡−2 para 0 < 𝑡 < 𝑛 y adoptando 𝑞−2 = 𝑞−1 = 0
    𝑝𝑡 = 𝑞𝑡 + 𝑢𝑚 * 𝑝𝑡−1 + 𝑣𝑚 * 𝑝𝑡−2 para 0 < 𝑡 < 𝑛 − 1 y adoptando 𝑝−2 = 𝑝−1 = 0


A partir de los valores de qt y pt se obtienen los valores de h y k, que son las soluciones del
siguiente sistema de ecuaciones lineales:
                                                               𝑞𝑛*𝑝𝑛−3−𝑞𝑛−1*𝑝𝑛−2
                𝑝𝑛−2 * ℎ + 𝑝𝑛−3 * 𝑘 = 𝑞𝑛−1 ➡ ℎ =                     2
                                                                 𝑝𝑛−2− 𝑝𝑛−1*𝑝𝑛−3
                                                              𝑞𝑛−1*𝑝𝑛−1−𝑞𝑛*𝑝𝑛−2
                 𝑝𝑛−1 * ℎ + 𝑝𝑛−2 * 𝑘 = 𝑞𝑛 ➡ 𝑘 =                  2
                                                                𝑝𝑛−2− 𝑝𝑛−1*𝑝𝑛−3


Luego se calculan los nuevos valores de u y v de la siguiente manera:
                                     𝑢𝑚+1 = 𝑢𝑚 + ℎ𝑚
                                        𝑣𝑚+1 = 𝑣𝑚 + 𝑘𝑚


Finalmente al obtener valores de qn y qn-1 menores que la cota de error, el proceso se detiene.

    4. Preprocesamiento de polinomios
El algoritmo QD requiere que el polinomio tenga coeficientes reales y sea un polinomio
completo, lo que limita la cantidad de polinomios que se pueden utilizar para obtener
resultados precisos con este método. Para solucionar este problema se emplean métodos de
transformación para adecuar al polinomio previo a la aplicación del del algoritmo QD

Los métodos de transformación se aplican en casos particulares:

Caso 1: Homotecia efectuada sobre un polinomio
Este método consiste en multiplicar el polinomio por un factor c.

                               P(x) → c P(x) = Q(x) (c ≠ 0)

Las raíces del polinomio transformado coinciden con las raíces del polinomio original y solo
altera el factor de escala de los coeficientes del polinomio a investigar. Este método es usado
para lograr polinomios mónicos, usando como factor c a la inversa del coeficiente de potencia
máxima.

Caso 2: Homotecia sobre la indeterminada
Este método consiste en multiplicar la indeterminada de un polinomio mediante un factor c.

                               P(x) → P(cx) = Q(x) (c ≠ 0)

---

<!-- Page 4 -->

Este efecto que tiene este método sobre las raíces del polinomio original consiste en una
combinación de dos procesos:

1.- un cambio de escala, por un factor |c|, en el eje x.
2.- si c es negativo, se invierte el sentido del eje x.

z es raíz del polinomio original si z/c lo es del polinomio transformado.
                               P(z) = 0 ↔ Q(z/c) = 0
                               P(cz) = 0 ↔ Q(z) = 0

Hay métodos de búsqueda de raíces que suponen que las raíces son positivas.
Este método es usado para el caso particular c=-1 permite considerar un polinomio cuyo
correspondiente cero es positivo.
Para este caso se tiene que:
1) Los coeficientes del polinomio Q(x) = P(-x) se obtienen como:
                              𝑘
               bk = [(− 1)] ak siendo ak el coeficiente de xk en P(x).
2) Los ceros del polinomio transformado son los opuestos del polinomio original P(x).
                                    P(-z) = 0 ↔ Q(z) = 0

Caso 3: La traslación efectuada sobre la indeterminada
Este método consiste en sumar un factor c a la indeterminada de un polinomio y simplificar .




k siendo k=0...n
La función es desplazada hacia la derecha si c > 0 y hacia la izquierda en caso de c < 0.
Los coeficientes de Q(x) están dados por




Las raíces reales del polinomio resultante también son desplazadas por el factor c. La relación
entre las raíces de ambos polinomios es

                                  P(z) = 0 ↔ Q(z-c) = 0

siendo z la raíz del polinomio original y c el factor sumado a la indeterminada

Es usado en caso de que el polinomio no sea completo, se hace un cambio de base en el
polinomio eligiendo un c adecuadamente que no anule ningún coeficiente en la combinación
lineal del nuevo polinomio.

Caso 4: Transformación recíproca

---

<!-- Page 5 -->

Se basa en llevar los coeficientes del polinomio a su inverso y se multiplica por xn para tener
un polinomio en términos de x:

                       P(x) → xn p(1/x) donde n es el grado del polinomio P(x)

Se tendrá entonces que:

                      Q (x) = xn P (1 / x) = xn ∑ ak (1 / x) = ∑ an-k xk = ∑ ak xn-k

Un número complejo z distinto de 0 será raíz del polinomio P(x) si, y sólo si, su recíproco 1/z
es cero del polinomio transformado Q(x).

                                        P(z) = 0 ↔ Q(1/z) = 0

Es usado cuando se quiere llevar las raíces de un polinomio a su complemento y viceversa.

   5. Ejemplos

Ejemplo 1:
Se desea calcular las raíces para el polinomio: P(x) = - 2x4 + 14x3 - 10x2 -32x + 23




Se realizaron 30 iteraciones hasta que el error fue igual a 0,0001 y se obtuvieron de forma
simultánea las 4 raíces del polinomio. A continuación se muestran las últimas 10 iteraciones.

---

<!-- Page 6 -->

En la iteración número 29 las raíces halladas son:
    ● x1 = 5,689289
    ● x2 = 2,030561
    ● x3 = -1,420625
    ● x4 = 0,700774

---

<!-- Page 7 -->

Ejemplo 2:
Se desean calcular las raíces del polinomio: P(x) = x3 - 2x2 -16x + 32




Como se puede ver en el gráfico, este polinomio tiene raíces co-modulares, es decir raíces
con el mismo módulo. En la tabla de iteraciones se puede ver que el valor de las columnas ei
va fluctuando lo que confirma que se trata de raíces co-modulares.

---

<!-- Page 8 -->

En este caso se necesita aplicar un refinamiento del factor cuadrático utilizando el método de
Bairstow. Las raíces calculadas por el método de Bairstow son:
   ● ( 4.0000 , 0.0000)
   ● ( -4.0000 , 0.0000)

Entonces las raíces del polinomio son:
   ● x 1 = 4.000
   ● x 2 = -4.000
   ● x 3 = 2.000

---

<!-- Page 9 -->

Ejemplo 3:
Se desea calcular las raíces del polinomio: P(x) = 10x5 - 7x4 + 2x3 + 8x2 + 6x - 11




Este polinomio presenta una raíz real y el resto son raíces complejas. Y esto se puede
confirmar al ver que los valores de la columna ei fluctúan, así que es necesario utilizar el
método de Bairstow

---

<!-- Page 10 -->

Raíces calculadas por el método de Bairstow
   ● ( 0.71552 , 1.00789 )
   ● ( 0.71552 , -1.00789 )
   ● (-0.75928 , 0.58114 )
   ● (-0.75928 , -0.58114 )

Finalmente todas las raíces halladas son:
   ● x 1 = 0.71552 + 1.00789 i
   ● x 2 = 0.71552 - 1.00789 i
   ● x 3 = -0.75928 + 0.58114 i
   ● x 4 = -0.75928 - 0.58114 i
   ● x 5 = 0.78752

Ejemplo 4:
Se desea calcular las raíces del polinomio: P(x) = 14x3 - 18x2 + 3




Como se trata de un polinomio incompleto, es necesario hacer una traslación para que todos
los coeficientes sean completos y así poder aplicar Q-D. En este caso se utiliza un factor c=2.

El nuevo polinomio queda: Q(x) = 14(x+2)3 - 18(x+2)2 + 3 = 14x3 + 66x2 + 96x + 43

---

<!-- Page 11 -->

Las raíces halladas para Q(x) son:
   ● x 1 = - 2.36093
   ● x 2 = - 1.46604
   ● x 3 = - 0.88732




Y para obtener las raíces de P(x) se necesita sumar el factor c a las raíces obtenidas de Q(x):
   ● x1 = - 0.36093
   ● x2 = 0.53396
   ● x3 = 1.11268

---

<!-- Page 12 -->

Ejemplo 5:
Se desea calcular las raíces del polinomio: P(x) = x⁴ − 4.11x³ + 6.331x − 4.332x + 1.111




Para que el error sea de 0.01, se realizaron 17 iteraciones, a partir de estas se pudo saber que
las raíces eran:

---

<!-- Page 13 -->

●   x1=     1.19778
   ●   x2=     1.07141
   ●   x3=     0.96553
   ●   x4=     0.87528

Para un error de 0.001, se realizaron 57 iteraciones y las raíces obtenidas fueron:




   ●   x1=     1.10805
   ●   x2=     1.04082
   ●   x3=     0.99891
   ●   x4=     0.96223

---

<!-- Page 14 -->

Se puede observar que la precisión aumentó a medida que la que la tolerancia fue menor,
pero para esto se necesitaron 57 iteraciones (40 más) que en estos ejemplos no afecta, pero a
gran escala este comportamiento se traduce como mayor capacidad computacional.

Por último, decidimos probar con otro método, como el Newton-raphson, sabiendo que este
solo calcula una raíz real, pero para ver su precisión.

El dato obtenido en Newton-raphson fue que la raíz obtenida es de -0.46891945002069502
para una tolerancia de 0.01 con un valor inicial de 1, y 200 iteraciones. Para una tolerancia de
0.001 no se vio alterado el valor. Aumentando las iteraciones a 900 y a 100000 el valor
continúa igual, así que en este método las iteraciones no afectan si no se aumenta la
tolerancia. Para una tolerancia de 1*10^20 y 900 iteraciones el valor obtenido fue:
-0.46866247306729558. Esto demuestra que a pesar de que con Newton-raphson pueda
obtener un valor de una raíz, para múltiples raíces y raíces de valores muy cercanos, es mejor
usar el algoritmo Q-D combinado con Bairstow.

    6. Conclusiones
En este informe se ha demostrado la implementación y aplicación del algoritmo Q-D y el
método de Bairstow para calcular las raíces de polinomios. Ambos métodos son efectivos en
sus respectivos contextos: el algoritmo Q-D es eficiente para polinomios con raíces reales y
completas, mientras que el método de Bairstow es ideal para polinomios con raíces
complejas. Es el método ideal para el cálculo de distintas raíces. Además, se ha ilustrado la
importancia del preprocesamiento de los polinomios para cumplir con las condiciones
necesarias para aplicar el algoritmo Q-D. La transformación de polinomios permite manejar
casos específicos y ajustar los polinomios para obtener resultados precisos. En conclusión, el
uso combinado de estos métodos proporciona una herramienta robusta para la determinación
de raíces polinomiales en diferentes escenarios.
