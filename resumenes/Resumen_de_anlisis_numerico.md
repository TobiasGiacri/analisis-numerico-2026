<!-- Source: Resumen_de_anlisis_numerico.pdf -->

<!-- Page 1 -->

Resumen de análisis numérico
           Errores, propagación y aritmética finita
           El análisis numérico permite la resolución de problemas cuyas soluciones analíticas son
           extremadamente difíciles, o imposibles. El principal objeto de estudio son los diferentes métodos de
           resolución. Para ello, es importante el estudio de los errores ya que cada algoritmo de resolución lleva
           consigo algún tipo de error, por la naturaleza numérica y la forma de representar números.


           Tipos de error
           Error de modelado                                        Error de truncamiento
           Resultado de una mala elección (método,                  Truncar un número decimal x en el dígito 10−d ﻿
           ecuación, aproximación, etc.) a la hora de               consiste en reemplazar todos los dígitos
           representar matemáticamente un problema de la            posteriores a ese dígito, con ceros:
           vida real.                                               π = 3.14159265358 …
                                                                    → πT 7 = 3.1415926﻿
                                                                           ​




           Error de redondeo                                        Error de representación
           Redondear un número x>0 en el dígito 10−d ﻿              Surge debido a que no es posible representar
           consiste en truncar el valor x + 0.5 ⋅ 10−d ﻿            infinitos decimales con memora finita, como
                                                                    constantes física o químicas.
                            π = 3.1415926535
                            → πR7 = 3.1415927
                                 ​




           Error absoluto
           Sea una aproximación X de un número exacto x. Por lo que X ≈ x﻿y se puede definir el error absoluto
           como:

                                                   Δ(X) = ∣x − X∣ ≤ ΔX             ​




           Siendo ΔX ﻿la cota de error absoluto
                        ​




           Y si X aproxima a x hasta el k-ésimo dígito, entonces:

                                            Δ(X) = ∣X − x∣ ≤ 0.5 ⋅ 10−k = ΔX           ​




           Entonces se dice que X posee k cifras exactas. El error absoluto máximo de un número determina la
           cantidad de k cifras exactas y viceversa.

           Error relativo
           \Se denomina error relativo de un número aproximado X con respecto a un valor exacto x como:

                                                                Δ(X)
                                                       δ(X) =        ≤ δX
                                                                 ∣x∣
                                                                      ​        ​




           Error al evaluar una función




Resumen de análisis numérico                                                                                          1

---

<!-- Page 2 -->

Al evaluar una función con un valor aproximado X se genera un error inherente debido a la
           aproximación. Entonces el error relativo cometido al evaluar f(X) es de alguna forma proporcional al
           error relativo de X:

                                                       ∣δ(f(X))∣ ≈ C ⋅ ∣δ(X)∣

           Siendo C el número de condición de la función. Es posible demostrar que si una función f es
           diferenciable en x si x =
                                    0﻿y f(x) =
                                               0﻿para un X lo suficientemente cercano a x, entonces el error
           relativo satisface la relación anterior:

                                                                     x ⋅ f ′ (x)
                                                              C =∣              ​∣
                                                                       f(x)

           Representación de números en la computadora
           Para almacenar número reales, se utiliza el formato IEE-754. Usando 32 bits para precisión simple y 64
           bits para precisión doble:

                Se utiliza el bit mas significativo para el signo,

                los siguientes 8 bits (simple), o 11 bits (doble), para el exponente y

                los 23 bits (simple), o 52 bits (doble), restantes para la mantisa




           (Entonces, dada una representación de un número real binario en el formato IEEE-754, es posible
           calcular el valor decimal con la siguiente fórmula:

                                 (−1)S ⋅ (1, mantisa)2 ⋅ 2(exponente−127) , 0 < exponente < 255
                                                          ​




           La mantisa es el conjunto de bits que representan al número binario normalizado. Para normalizar este
           número, se corre la coma luego del primer 1 y se ajusta el exponente. Este primer 1 se denomina
           implícito ya que no se almacena. Entonces la mantisa serán los números binarios que vienen luego de la
           coma.

           De número real a formato IEEE:
           Tomando de ejemplo el valor -120.5

            1. Primero se delimita el signo, siendo 0 positivo y 1 negativo.

            2. Para calcular el valor del exponente, se pasa el valor real a binario: −120.50 = −1111000.10﻿
               Luego se mueve la coma las posiciones necesarias para que solo un dígito en la parte entera:
                −1.11100010﻿En este caso se movió la coma 6 veces, a este valor se le sumará 127, dando 133. Y
                por último este valor se pasa a base binaria, ese valor será el del exponente.

            3. Por último, la mantisa es tan simple como tomar la parte decimal del número del paso anterior
                pasado a binario, y con las comas corridas (o sea, se le quita el dígito entero)




Resumen de análisis numérico                                                                                        2

---

<!-- Page 3 -->

NOTA:

                Recordá que para calcular la parte decimal
                binaria de un entero, se multiplica por 2 hasta
                que el valor de uno y exactamente uno, si se
                pasa, se le resta uno y se sigue. La parte
                decimal del número serán las partes enteras
                de cada resultado de cada operación




           Solución numérica de ecuaciones diferenciales
           ordinarias
           Problema a resolver
           Se debe hallar los valores de una determinada función y(x) desconocida con los siguientes datos:

                El valor de la función desconocida y en un
                punto determinado.

                Se sabe que la derivada de dicha función
                está representada por una determinada
                expresión.




           Por ejemplo, se sabe la ecuación diferencial tal que:

                                                               dy      1
                                                                  = xy 3
                                                                  ​
                                                                           ​




                                                               dx
           Y los valores iniciales son: x0 = 1, y0 = y(x0 ) = 1﻿
                                          ​                ​




           Ecuación diferencial ordinaria
           Una ecuación diferencial ordinaria (EDO), es una ecuación que contiene derivadas respecto a una sola
           variable independiente. Una EDO de orden n explícita, donde n es el orden de la máxima derivada, con
           variable independiente x tiene la forma:

                                                 dn y           dx       dn−1 y
                                                      = f(x, y,    , … ,        )
                                                 dxn                     dxn−1
                                                     ​                ​        ​




                                                                dy

           Una EDO de orden n puede transformarse en un sistema de ecuaciones de primer orden


           Métodos numéricos de resolución de EDO - Métodos unipaso



Resumen de análisis numérico                                                                                      3

---

<!-- Page 4 -->

Método de Euler simple
           Se obtiene a partir de los dos primeros términos de la serie de Taylor

                                                                                                                                                            y′′ (α)h2
                                           y(x0 + h) = y(x0 ) + y′ (x0 )h +
                                                                                                                                                                 2!
                                                   ​                                           ​                    ​                                                    ​




           Siendo h = x − x0 ﻿y x0 < α < x0+h ﻿un valor desconocido, y el último término representa el error de
                               ​    ​                  ​




           la aproximación.

           El método tiene un error local de O(n2 )﻿y el error global aumenta a medida que se aleja de x0 ﻿                                                                      ​




           El esquema iterativo es el siguiente:


                                                       {
                                                        xn+1 = xn + h          ​                       ​




                                                        yn+1 = yn + h ⋅ y′ (xn , xy )
                                                                                                                                                                 ​




                                                                           ​                       ​                                                ​        ​




           Una implementación es la utilización de vectores de vectores paralelos, uno con las variables y otro
           siendo el vector de derivadas




           Y por el esquema iterativo, puede hacerse:




           Método de Euler modificado
           Ahora se toman los tres primeros términos de la serie de Taylor, quedando

                                                                                                                   yn′′       y′′′ (α)
                                           yn+1 = yn + h ⋅ yn′ + h2 ⋅                                                   + h3 ⋅ n
                                                                                                                        ​                                            ​




                                                                                                                   2!            3!
                                               ​               ​                           ​                                ​                                                ​




           Con términos iguales que el método de Euler simple, siendo el último término el error local. Sin
           embargo, en este caso sustituimos la derivada segunda por su aproximación en diferencias:

                                                                                                    ′
                                                                                                   yn+1 − yn′
                                                                       yn′′ ≈
                                                                                                           ​                        ​




                                                                                   ​                                                    ​




                                                                                                       h
           Entonces reemplazando y simplificando, queda el esquema iterativo:

                                                               ′
                                                              yn+1  + yn′
                                              yn+1 = yn + h ⋅                + O(h3 )
                                                                                                               ​                            ​




                                                                   2
                                                           ​           ​                                                                        ​




                                                    yn′ = yn + h ⋅ y′ (x0 , y0 )
                                                                   ​                   ​                                        ​                       ​




           Utilizando el método de Euler simple para calcular la derivada en n

           Método de Runge Kutta (cuarto orden)



Resumen de análisis numérico                                                                                                                                                         4

---

<!-- Page 5 -->

Debido a la complejidad matemática, es más fácil presentar el esquema iterativo:

                                                           k1 = h ⋅ f(xn , yn )                                      ​                                                                                   ​                               ​




                                                                      h         k1
                                                      k2 = h ⋅ f(xn + , yn + )
                                                                                                                                                                                                                                                                             ​




                                                                      2         2
                                                                                         ​                                                               ​                                           ​                               ​                                           ​




                                                                      h         k2
                                                      k3 = h ⋅ f(xn + , yn + )
                                                                                                                                                                                                                                                                             ​




                                                                      2         2
                                                                                         ​                                                               ​                                           ​                               ​                                           ​




                                                      k4 = h ⋅ f(xn + h, yn + k3 )                   ​                                                                   ​                                                           ​                               ​




                                                              1
                                                 yn+1 = yn + ⋅ (k1 + 2k2 + 2k3 + k4 )
                                                              6
                                                                     ​                                   ​                           ​                                       ​                                                   ​                                                   ​                                                   ​




           Este método tiene un error local de orden h5 ﻿y error global de orden h4 ﻿

           Se debe notar que es común que en este método, el error al tener diferentes ordenes en el error global
           y el local, puede tornarse inestable debido a la acumulación del error local mientras más se aleja del
           valor inicial.

           Método de Runge Kutta Fehlberg (sexto orden)
           Incorporando una fórmula para la estimación del error a cada paso, queda:

                                                        k1 = h ⋅ f(xn , yn )                                         ​                                                                                   ​                               ​




                                                                      h        k1
                                                  k2 = h ⋅ f(xn + , yn + )
                                                                                                                                                                                                                                                                             ​




                                                                      4         4
                                                                                         ​                                                               ​                                           ​                               ​                                           ​




                                                               3h          3k1     9k
                                             k3 = h ⋅ f(xn +       , yn +       + 2)
                                                                                                                                                                                                                                                             ​                                                               ​




                                                                8          32      32
                                                     ​                                                                       ​                                                   ​               ​                                                               ​                                                               ​




                                                    12h         1932k1       7200k2      7296k3
                                   k4 = h ⋅ f(xn +       ,    +           −           +          )
                                                                                                                                                                                                                 ​                                                                                           ​                                                           ​




                                                           yn
                                                     13           2197         2197       2197
                                         ​                   ​                                                   ​                       ​                                                                               ​                                                                                           ​                                                       ​




                                                             439k1             3680k3      845k4
                                  k5 = h ⋅ f(xn + h, yn +            − 8k2 +            −        )
                                                                                                                                                                                     ​                                                                                                                                               ​                                           ​




                                                              215                 513       4104
                                     ​                   ​                                                   ​                                                                           ​                                               ​                                                                                                   ​                                       ​




                                                h       8k1             3544k3       1859k4     11k5
                               k6 = h ⋅ f(xn + , yn −         + 2k2 −             −          −       )
                                                                                                                                         ​                                                                                                                           ​                                                                                           ​                       ​




                                                2        27               2565        4104       40
                                 ​           ​                       ​                           ​                                           ​                                               ​                                                                           ​                                                                                           ​                       ​




                                                       25k1     1408k3       2197k4      k5
                                         yn+1 = yn +          +           +           −
                                                                                                                                 ​                                                                                   ​                                                                                           ​                                       ​




                                                       216        2565         4104       5
                                                 ​                           ​                                                       ​                                                                                       ​                                                                                           ​                                   ​




                                                 k1     128k3      2197k4       k     2k
                                          E=         −          −            + 5 + 6
                                                                         ​                                                                       ​                                                                                           ​                                           ​                                                       ​




                                                360     4275        75240       50     55
                                                                                 ​                                                                   ​                                                                                           ​                                           ​                                                       ​




           Sistemas de EDOs de primer orden

           Sistemas de ecuaciones lineales - Métodos directos
           Métodos de resolución
           Método de Gauss
           Sea un sistema de ecuaciones representado en una matriz ampliada:

                                                                 a11                 ​                   a12             ​                       a13         ​                               … a1n                                                   ​                           b1              ​




                                                                 a21                 ​                   a22             ​                       a23         ​                               … a2n                                                   ​                           b2              ​




                                                                 a31
                                                                 ​
                                                                                     ​




                                                                                             ​
                                                                                                         a32             ​
                                                                                                                                                 a33         ​




                                                                                                                                                                     ​
                                                                                                                                                                                             … a3n           ​
                                                                                                                                                                                                                                                     ​




                                                                                                                                                                                                                                                             ​
                                                                                                                                                                                                                                                                                 b3              ​




                                                                                                                                                                                                                                                                                                         ​           ​




                                                                  ⋮                                       ⋮                                       ⋮                                          ⋮ ⋱                                                                              ⋮
                                                                 an1                     ​               an2                                     an3             ​                           … ann                                                       ​                   bn                      ​




           El método de Gauss usa operaciones elementales (multiplicación de fila de una constante, suma de fila
           multiplicada por una constante, y permutación de filas) sobre la matriz para transformarla en un




Resumen de análisis numérico                                                                                                                                                                                                                                                                                                                                                                     5

---

<!-- Page 6 -->

sistema triangular superior. Es decir, hacer ceros debajo de la diagonal de la matriz para facilitar el
           despeje.

           Método de Gauss-Jordan
           Análogamente al método de Gauss, se usan operaciones elementales, sin embargo ahora se busca
           transformar la matriz para que solo se mantenga la diagonal, dejando los demás valores en 0:

                                                                               a11              ​        0                0                            0                                       b1   ​




                                                                                0                       a22     ​         0                            0                                       b2   ​




                                                                               ​
                                                                                0                   ​
                                                                                                         0          ​
                                                                                                                         a33                  ​




                                                                                                                                                  ​
                                                                                                                                                       …                   ​
                                                                                                                                                                                               b3   ​




                                                                                                                                                                                                            ​   ​




                                                                                   ⋮                     ⋮               ⋮                             ⋱                                        ⋮
                                                                                   0                     0               …                             ann             ​                       bn       ​




           Resolución simultánea de sistemas
           Es posible utilizar los métodos para resolver n sistemas simultáneamente. lo único que hay que hacer
           es agregar a la matriz ampliada los n vectores de términos independientes.

                                      a11   ​           a12   ​               a13   ​                   …               a1n   ​                       b1   ​           c1          ​                d1              ​           …       w1   ​




                                      a21   ​           a22   ​               a23   ​                   …               a2n   ​                       b2   ​           c2          ​                d2              ​           …       w2   ​




                                      a31
                                      ​
                                            ​




                                                    ​
                                                        a32   ​




                                                                      ​
                                                                              a33   ​




                                                                                            ​
                                                                                                        …   ​
                                                                                                                        a3n   ​




                                                                                                                                      ​
                                                                                                                                                      b3   ​




                                                                                                                                                                   ​
                                                                                                                                                                       c3          ​




                                                                                                                                                                                           ​
                                                                                                                                                                                                    d3              ​




                                                                                                                                                                                                                            ​
                                                                                                                                                                                                                                …   ​
                                                                                                                                                                                                                                        w3   ​




                                                                                                                                                                                                                                                     ​   ​




                                       ⋮                 ⋮                     ⋮                        ⋱  ⋮                                           ⋮                ⋮                            ⋮                          ⋱ ⋮
                                      an1       ​       an2       ​           an3       ​               … ann                     ​                   bn       ​       cn              ​            dn                  ​       … wn             ​




           Tácticas de pivoteo
           Se utilizan para evitar la amplificación de errores producidos por trabajar con aritmética finita.
           Entonces, se busca que los elementos de mayor valor absoluto se encuentren en los pivotes. Para el
           pivoteo por filas:

                Se compara el valor absoluto del elemento pivote con los valores absolutos de los elementos de la
                columna por debajo del pivote.

                Si alguno de los elementos de esa columna es mayor en valor absoluto, se intercambia la fila de
                dicho elemento con la fila del pivote.

                Se realizan las operaciones necesarias para obtener ceros debajo del pivote.

                Se continua con el siguiente pivote y se repite el procedimiento hasta finalizar.

           Inversión de una matriz
           Es posible invertir una matriz usando el método de Gauss-Jordan. Simplemente se ingresan tantos
           versores como sea el orden de la matriz y se aplica el método a todos los sistemas simultáneamente.
           Como la solución de cada sistema corresponde a una de las columnas de la matriz inversa, al finalizar
           el proceso de diagonalización, se obtendrá la matriz inversa completa.


           Refinamiento iterativo
           La solución exacta de un sistema de ecuaciones lineales es A ⋅ x − b = 0﻿. Pero como solo podemos
           calcular una solución aproximada, nos queda un residuo: A ⋅ x∗ − b = r =
                                                                                   0﻿
           Si restamos ambas expresiones, se obtiene: A ⋅ (x − x∗ ) = r ⇒ A ⋅ Δx = r ﻿

           Por lo tanto, podemos hallar la solución del sistema A ⋅ Δx = r ﻿. Sin embargo, como no conocemos el
           valor exacto, tenemos: A ⋅ Δx0 = r0 ⇒ A ⋅ (x0 − x1 ) = r0 ﻿
                                                        ​                 ​                                     ​                         ​                                    ​




Resumen de análisis numérico                                                                                                                                                                                                                                 6

---

<!-- Page 7 -->

A partir de esa solución, se puede iterar un nuevo valor de x, quedando: xi+1 = xi − Δxi ﻿                                                                                                                                                       ​                 ​                     ​




           Ahora con este nuevo valor de x, podemos calcular un nuevo residuo y compararlo con una cota
           establecida. Si dicha cota no se ha alcanzado, se repite el proceso.




           Método de Thomas
           El método de Thomas es una optimización del método de Gauss para resolver sistemas cuyas matrices
           sean tri-diagonales:

                                                                                   d1              ​       u1      ​        0                        0                        …                               0
                                                                                   l1          ​           d2               u2               ​       0                        …                               0
                                                                                   0                       l2               d3           ​           u3       ​               …                               0
                                                                                   0   ​               ​
                                                                                                           0           ​
                                                                                                                            l3   ​




                                                                                                                                                 ​
                                                                                                                                                     d4   ​




                                                                                                                                                                  ​
                                                                                                                                                                              …                     ​
                                                                                                                                                                                                              0               ​           ​




                                                                                           ⋮                   ⋮            ⋮                        ⋮  ⋱                                                     ⋮
                                                                                           0                   0            0                        … dn−1                                     ​           un−1          ​




                                                                                           0                   0            0                        … ln−1                                 ​                dn       ​




           La única particularidad son las posiciones de los valores en la matriz, pero se puede proceder como se
           fuera el método de Gauss, haciendo ceros los valores debajo de la diagonal.


           Métodos de factorización
           La factorización de una matriz consiste en reescribirla como producto de dos matrices triangulares LU.
           Donde L es la triangular inferior y U es la superior. Donde las matrices específicas L1 ﻿y U1 ﻿son matrices                                                                                                                                                             ​                ​




           triangulares con sus diagonales con valores unitarios.

           Transformar una matriz en el producto de dos matrices triangulares por medio de la factorización LU
           facilita algunas operaciones aprovechando las propiedades:


                               A−1 = L−1 ⋅ U −1                                                                                                                                                                                               ∣A∣ = ∣L∣ ⋅ ∣U∣


           Factorización de Crout (LU1 ﻿)                                          ​




                               l11   ​
                                              0             0             0    1                                           u12       ​
                                                                                                                                                     u13              ​
                                                                                                                                                                              u14   ​
                                                                                                                                                                                                              a11                 ​
                                                                                                                                                                                                                                              a12   ​
                                                                                                                                                                                                                                                                a13   ​
                                                                                                                                                                                                                                                                                  a14   ​




                               l21           l22            0             0    0                                            1                        u23                      u24                             a                               a22               a23               a24
                                                                             ⋅                                                                                                                              = 21
                                     ​             ​                                                                                                                  ​             ​                                             ​                 ​                 ​                 ​




                               l31           l32           l33            0    0                                            0                         1                       u34                             a31                             a32               a33               a34
                               ​         ​             ​             ​         ​           ​               ​   ​                         ​                                ​             ​               ​         ​                   ​                 ​                 ​                 ​   ​




                                     ​             ​             ​                                                                                                                  ​                                             ​                 ​                 ​                 ​




                               l41   ​       l42   ​       l43   ​       l44
                                                                           ​   0                                            0                         0                        1                              a41                 ​           a42   ​           a43   ​           a44   ​




Resumen de análisis numérico                                                                                                                                                                                                                                                                            7

---

<!-- Page 8 -->

Multiplicando la filas de L por la primera columna de U se obtiene fácilmente que

                                                                          li1 = ai1 , i = 1, … , N
                                                                                   ​                           ​




           Ahora multiplicando la primera fila de L con las columnas de U

                                                                                                                                                                       a1j
                                                                         l11 u1j = a1j ⇒ u1j =
                                                                                                                                                                                 ​




                                                                               ​           ​                                   ​                       ​                             ​




                                                                                                                                                                       l11   ​




           Si multiplicamos las filas de 2 hasta N de L por la segunda columna de U queda:

                                               li1 u12 + li2 = ai2 ⇒ li2 = ai2 − li1 u12
                                                 ​                   ​                 ​                               ​                       ​                       ​                     ​   ​




           Se puede repetir los mismos procesos para el resto de filas y columnas, usando valores previamente
           calculados.

           Dada que la matriz A se ha transformado en el producto LU1 ﻿                                                                                            ​




                                          A ⋅ x = b → LU1 ⋅ x = b → L ⋅ (U1 ⋅ x) = b                   ​                                                                                 ​




           Si llamamos c a U1 ⋅ x﻿el sistema se transforma en:
                               ​




                                                                                                           L⋅c= b

           Pero como la matriz L es una matriz triangular inferior, podemos obtener los valores de c, aplicando
           sustitución progresiva:

                                                                                                                           i−1
                                              b1      b − ∑k=1 lik ck
                                         c1 =     ,c = i              , i = 2, 3, … , N
                                                                                               ​                                           ​       ​       ​
                                                         ​




                                           ​                     ​                                                                                             ​




                                              l11          lii
                                                             ​                                                                     ​




           Una vez obtenidos los valores de c queda el sistema:

                                                                                                       U1 ⋅ x = c  ​




           Y similar al paso anterior, la matriz U es una matriz triangular superior, y aplicando sustitución
           regresiva:

                                                                                                   N
                                   xn = cn , xi = ci − ∑ uik xk , i = N − 1, N − 1, … , 1
                                     ​               ​                     ​                               ​               ​           ​




                                                                                       ki + 1      ​




           Métodos iterativos
           Los métodos iterativos van calculando progresivamente aproximaciones a la solución de un problema.
           Cada aplicación del método se denomina iteración y se espera que la solución obtenida sea más
           aproximada que la solución anterior.

           Se suele utilizar cuando no se conoce un método para obtener la solución de forma exacta o su
           obtención requiere mucho esfuerzo de cálculo.

           Método de Jacobi
           Partiendo de A ⋅ x = b﻿se puede sustituir a A tal que




Resumen de análisis numérico                                                                                                                                                                         8

---

<!-- Page 9 -->

Donde D es una matriz que contiene
                                                                                                                                              A = C + D ⇒ (C + D) ⋅ x = b
           sólo los elementos de la diagonal de
                                                                                                                                                    C ⋅x+D⋅x = b
           A
                                                                                                                                             D ⋅ C ⋅ x + D−1 ⋅ D ⋅ x = D−1 ⋅ b
                                                                                                                                              −1




                                                                     D−1 ⋅ C ⋅ x + I ⋅ x = D−1 ⋅ b
                                                                     x = −D−1 ⋅ C ⋅ x + D−1 ⋅ b
                                                                     B = −D−1 ⋅ C y Z = D−1 ⋅ b
                                                                          ⇒x = B⋅x+Z

           Y finalmente, aplicando un esquema iterativo, queda:

                                                                                       x(k+1) = Z + B ⋅ x(k)

           Y utilizando los datos que ya conocemos, quedaría:

                                                                                               n                                                                                                       n
                                                             bi       a        1
                                          (k+1)
                                                         =       − ∑ ij x(k)
                                                                          j =     [bi − ∑ aij xk ]
                                                                                               (k)
                                                                 ​                                                       ​




                                        xi           ​                   ​                                  ​                ​                   ​                           ​    ​                            ​   ​           ​




                                                             aii      aii     aii
                                                                  j=1                  j=1
                                                                     ​                                               ​                                                   ​




                                                                   =i
                                                                  j                    =i
                                                                                       j
                                                                                                            ​                                                                                                  ​




           Convergencia de Jacobi
           Para que un sistema pueda ser resoluble mediante el método de Jacobi, debe ir convergiendo a la
           solución a través de cada iteración. En otras palabras, el error entre la solución calculada y la real
           deberá ser cada vez menor. Es comprobable que para que suceda esto, la matriz debe ser
           estrictamente diagonalmente dominante, es decir:

                                                                     n
                                                              ∑ ∣aij ∣ < ∣aii ∣, ∀i = 1, 2, … , n
                                                                               ​                       ​                             ​




                                                             j=1
                                                              =i
                                                             j
                                                                               ​




           Método de Gauss-Seidel
           Este método es una mejora del método de Jacobi. Reescribiendo el esquema general:

                                                                         n                                                                                                       i−1                                       n
                                           1                      1
                                              [bi − ∑ aij xk ] =     [bi − ∑ aij xj − ∑ aij xk ]
                                (k+1)                      (k)                    (k)        (k)
                               xi   ​ =          ​       ​                         ​               ​             ​                                       ​       ​                     ​       ​           ​                       ​   ​   ​




                                          aii                    a11
                                                   j=1
                                             ​                                                                                                       ​




                                                                           j=1        j=i+1
                                                   j=
                                                     i                            ​




           Pero, en la primer sumatoria, se estarían utilizando valores de x que cumplen que j < i. Por lo tanto, son
           valores conocidos, es por eso que se puede asegurar que:

                                                                                                                 i−1                                                                       n
                                                                              1
                                                                                 [bi − ∑ aij xj     − ∑ aij xk ]
                                              (k+1)                                           (k+1)          (k)
                                             xi     =        ​                             ​       ​                             ​           ​                       ​                             ​       ​           ​




                                                                             a11       ​




                                                                                       j=1           j=i+1


           Detención del proceso iterativo
           Es posible medir de diferentes maderas el acercamiento a una solución:




                                                                                                           ( )                           (                   )



Resumen de análisis numérico                                                                                                                                                                                                                   9

---

<!-- Page 10 -->

∣∣X (k) − X (k−1) ∣∣
                                                                                      <ϵ
                                                                       ∣∣X (k) ∣∣
                                                                                                                      ​




                                                           ∣∣r (k) ∣∣ = ∣∣A ⋅ X (k) − b∣∣ < ϵ

           Método de sobre relajación
           Los métodos SOR se crearon para acelerar la convergencia de Gauss-Seidel. A partir de la ecuación de
           Gauss-Seidel:

                                                                                                  i−1                                             n
                                                                      1
                                                                         [bi − ∑ aij xj     − ∑ aij xk ]
                                          (k+1)           (k)                         (k+1)          (k)
                                         xi       ​   = xi +    ​            ​               ​            ​       ​                         ​         ​   ​   ​   ​




                                                                     a11 ​




                                                                               j=1            j=i

                                                                                                   Residuo en la iteracioˊn k

           Y reescribiendo, queda:

                                                                                                                          (k)
                                                                     (k+1)                          (k)               ri
                                                                    xi                   ​       = xi +       ​




                                                                                                                      aii   ​




           Una de las estrategias para acelerar la convergencia consiste en hacer cero la componente de mayor
           valor absoluto del residuo. Sin embargo, es posible “relajar” el valor más allá de cero. Entonces
           afectando el residuo con un valor ω ﻿

                                                                                    (k)
                                                                     (k+1)    (k) ωri
                                                                           = xi +
                                                                                                                                    ​




                                                                    xi               ​                ​                                 ​




                                                                                   aii                                      ​




           Es demostrable que si ω > 2﻿el método diverge. Si 1 < ω < 2﻿el método es sobre-relajación, y si es
           ω < 1﻿es sub-relajación.


            Ecuaciones diferenciales de derivadas parciales
           (EDDP)
           Clasificación

                                   Ecuacion    Nombre                                               Tipo                                          Ejemplo
                                     2
                                   ∇ μ=0       Laplace                                            Elˊıptica                                 Distribucioˊn de calor
                               ∇2 μ = f(x, y)  Poisson                                            Elˊıptica
                               ∂2 μ     2   2
                               ∂t2 =
                                       c ⋅∇ μ   Onda                                             Hiperboˊlica                                    Cuerda, OEM
                                                      ​                          ​                                              ​                                     ​   ​




                                     ​




                                ∂μ         2
                                ∂t
                                 ​  = k⋅∇ μ    Difusioˊn                                         Paraboˊlica                                    Difusioˊn de calor
                                ∇2 μ = k ⋅ μ  Helmholtz                                           Elˊıptica

           Ecuaciones de Laplace (Elípticas igualadas a cero)
           Método de las diferencias finitas
           Consiste en reemplazar las derivadas por diferencias finitas, convirtiendo a la ecuación diferencial en
           una ecuación de diferencias.

           El procedimiento consiste en dividir la región de interés R en una grilla. Luego escribir las ecuaciones
           en diferencias a cada punto en las intersecciones (nodos) de la grilla en la que subdivide la región de
           interés R, en la cuál los valores de función solución son desconocidos.




Resumen de análisis numérico                                                                                                                                                  10

---

<!-- Page 11 -->

Por último se resuelve el sistema de ecuaciones lineales resultantes, para obtener valores de la función
           solución en cada nodo.

                                                                                                                            Para generar la grilla de cálculo en un dominio R
                                                                                                                            rectangular, se eligen dos valores m y n, y se
                                                                                                                            subdivide la región a pasos h y k
                                                                                                                            respectivamente. Las intersecciones de dichas
                                                                                                                            subdivisiones conformarán los nodos, de los
                                                                                                                            cuales se calculará la solución de la ED.

                                                                                                                                                                            b−a      d−c
                                                                                                                                                            h=                  , k=        ​                                   ​




                                                                                                                                                                             n        m


           Desarrollando la función f en Serie de Taylor alrededor de un punto xi ﻿para ±h﻿                                                                             ​




                                                                                                                    f ′′ (xi )      f ′′′ (xi )      f iv (α)
                                f(xi ± h) = f(xi ) ± hf ′ (xi ) + h2                                                           ± h3             + h4
                                                                                                                                    ​                                       ​




                                                                                                                        2!              3!              4!
                                         ​                          ​                           ​                                           ​                                   ​                                   ​




           Y si se suman ambas expresiones: f(xi + h) + f(xi − h)﻿queda     ​                                   ​




                                                                                                 iv
                                             f(xi + h) − 2f(xi ) + f(xi − h)      ′′          2 f (α)
                                                                             =       (x  ) +
                                                  ​                                     ​               ​




                                                                                f      i     h
                                                           h2                                     12
                                                                                                                                ​                       ​                                                       ​




                                                       fi+1 − 2fi + fi−1     ′′          2
                                                                         = fi + O(h )
                                                                                            ​                       ​




                                                              h2
                                                                                                                        ​               ​




           De esta manera, podemos discretizar por diferencias.

           Ecuación de Laplace

                                                                                            ∂ 2 u(x, y) ∂ 2 u(x, y)
                                                      ∇2 u(x, y) =                                     +            =0
                                                                                                ∂x2         ∂y2
                                                                                                                            ​                               ​




           Y reemplazando por la discretización y simplificando:

                                                  ui+1,j − 2ui,j + ui−1,j   ui,j+1 − 2ui,j + ui,j+1
                                   ∇2 u ≈                                 +                         =0
                                                                ​               ​                       ​                                           ​               ​                               ​




                                                             2                        k2
                                                                                                            ​                                                                                           ​




                                                            h
           Y por último, si hacemos que los la grilla R esté equiespaciada, es decir h=k, queda:

                                                       1
                                             ∇2 u ≈       [ui+1,j − 4ui,j + ui−1,j + ui,j+1 + ui,j−1 ]
                                                       h2
                                                                        ​           ​               ​                                           ​               ​                               ​




           Condiciones de contorno
           Condiciones de contorno de Dirichlet
           En los problemas con condiciones de contorno de Dirichlet, se conocen los valores en la frontera de
           u(x,y), es decir, en la frontera de la región R.


                                u(x1 , yj ) = u1,j
                                     ​        ​         ​                                                                                                        u(xi , y1 ) = ui,1     ​                   ​           ​




                                u(xn , yj ) = un,j
                                     ​        ​             ​
                                                                                                                                                                 u(xi , ym ) = ui,m ​                       ​               ​




                               ∀j = 2, … , n − 1                                                                                                                ∀i = 2, … , m − 1




Resumen de análisis numérico                                                                                                                                                                                                        11

---

<!-- Page 12 -->

Condiciones de contorno de Neumann
           Se utilizan cuando se especifican valores de la derivada direccional u(x,y) en la dirección perpendicular
           al contorno R.

           Por ejemplo:

                                                                                        ∂u(xn , yj )
                                                                                                     = ux (xn , yj ) = 0
                                                                                                        ​           ​




                                                                                           ∂x
                                                                                                                            ​                                           ​           ​                   ​




           La ecuación de diferencias de Laplace para (xn , yj )﻿queda                                                  ​                       ​




                                                                     un+1,j   ​ ​       + un−1,j − 4un,j + un,j+1 + un,j−1 = 0
                                                                                                                ​                                                   ​                                           ​                   ​




                                                             Desconocido

           Sin embargo, como no conocemos el valor de la derivada parcial en n+1 se puede hacer la
           aproximación por derivadas centrales:

                                                                          un+1,j − un − 1, j
                                                                                             ≈ ux (xn , yj ) = 0
                                                                                            ​




                                                                                  2h
                                                                                                                                                            ​                           ​                   ​       ​




           Por lo tanto es seguro confirmar que:

                                                                                  un+1,j ≈ un−1,j                                           ​                                                       ​




                                                                       ⇒ 2un−1,j − 4un,j + un,j+1 + un,j−1 = 0
                                                                                                    ​                               ​                                                       ​                           ​




           Ecuaciones de Poisson (Parabólicas igualadas a f(t)﻿)
           A diferencia de las EDDP elípticas, las parabólicas no están igualadas a cero, tienen la forma de
           k∇2 u = ∂μ
                   ∂t
                      ﻿. Es común usar métodos de resolución numéricos que también son utilizados en las
                             ​




           elípticas.

           Un ejemplo de una EDDP parabólica es el flujo de calor unidimensional a través de una barra de
           longitud L:

                                                                                                                    ∂2 u      ∂u
                                                                                                            k            = cρ
                                                                                                                    ∂x 2      ∂t
                                                                                                                                        ​                                                       ​




           La función solución (u), no solo obedece la resolución, sino que debe satisfacer una condición inicial y
           un conjunto de condiciones de borde.

           Similar a las elípticas, se reemplazan las derivadas por diferencias, de esta manera discretizando. La
           derivada parcial de segundo orden se expresa en forma de diferencia centrada de orden 2.

                                                                                                                                                                                                                            j                       j       j
              ∂ 2 u(xi , tj )   u(xi+1 , tj ) − 2u(xi , tj ) + u(xi−1 , tj )           u − 2ui + ui−1
                              =                                              − O(h2 ) = i+1           − O((Δx)2 )
                                                                                                                                                                                                                                        ​               ​       ​
                        ​        ​                   ​           ​                      ​       ​                                                   ​                       ​




                   ∂x2                              2                                       (Δx)2
                                     ​                                                                                                                                          ​                                                                                   ​




                                                   h

           Y reescribiendo a la derivada respecto del tiempo como una diferencia de avance de orden 1.

                                         ∂u(xi , tj )   u(xi , tj+1 ) − u(xi , tj )          uj+1 − uji
                                                      =                             − O(Δt) = i         − O(Δt)
                                                 ​       ​                          ​           ​                               ​                       ​                                                                       ​           ​




                                            ∂t                     Δt                           Δt
                                                             ​                                                                                                  ​                                                                               ​




           Para proceder a la resolución hay que considerar                                                                                                         Además de las condiciones iniciales, existen las
           las condiciones iniciales, es decir, cuando t = 0﻿                                                                                                       condiciones de borde, que dictaminan el valor de
                                                                                                                                                                    u cuando x = 0 ∨ x = L
                            u(x, t)t=0 = u(x, 0) = f(x)
                                             ​




Resumen de análisis numérico                                                                                                                                                                                                                                            12

---

<!-- Page 13 -->

Puede ser tanto una función como un valor                                                                                                                                                    u(0, t) = c1
                                                                                                                                                                                                                   ​




           constante.                                                                                                                                                                                   u(L, t) = c2   ​




           Método explícito
           El método explícito surge de reemplazar las discretizaciones de las derivadas parciales directamente en
           la ecuación, quedando:

                                                j                        j+1  jj                              j
                                            u − 2ui + ui−1              ui − ui
                                         k( i+1               )  =               )
                                                                        ​         ​                                   ​                                                             ​           ​




                                                                    cρ(
                                                 (Δx)2                     Δt
                                                                                                                          ​                                                                         ​




                                               kΔt                          2kΔt
                                      uj+1 =       2
                                                     (uji+1 + uji−1 )(1 −         )uj
                                       i
                                                                          cρ(Δx)2 i
                                                                              ​                               ​                                ​                                                        ​   ​




                                             cρ(Δx)

           Ahora, si denominamos:

                                                                                                                    kΔt
                                                                                      r=
                                                                                                                  cρ(Δx)2
                                                                                                                                                   ​




           Entonces queda:

                                            uj+1
                                             i   = r(uji+1 + uji−1 ) + (1 − 2r)uji
                                                                    ​                                     ​                            ​                                                    ​




                Si r < 1/2﻿habrá una mejora en la exactitud.

                Si r = 1/6﻿se minimiza el error de truncamiento.

                Si r > 1/2﻿el método puede tornarse inestable.

           Si hacemos r = 1/2﻿queda

                                                                                    j      j
                                                                             j+1   ui+1 + ui−1
                                                                                 =
                                                                                                                                   ​                                ​




                                                                            ui
                                                                                                                                       2
                                                                                                  ​                                                                     ​




           Si adoptamos un valor determinado de r, es necesario elegir un valor para Δx﻿o Δt﻿y despejar según
           sea necesario (usualmente se despeja la variación en el tiempo)

           Método de Crank-Nicolson
           Para este método se aproxima de una manera diferente, tomando a la derivada parcial temporal
           expresándola en forma de una diferencia centrada de orden 1.

                                      ∂u(xi , tj )   u(xi , tj+1 ) − u(xi , tj−1 )
                                                   =                               − O(Δt2 )
                                            ​           ​                                 ​                       ​                                    ​                    ​




                                         ∂t                      2Δt
                                                            ​                                                                                                                   ​




           Ahora bien, si tomamos el desplazamiento temporal igual a Δt/2 y escribimos la diferencia central de
           primer orden en t = j + 1/2﻿:

                                                                                                                                                                                    Δt 2
                                                                                                                  j+1
                                            ∂u                                                                ui                       − uji
                                                                 x = xi =                                                                                          − O(                  )
                                                                                                                               ​                           ​




                                            ∂t                                                                                2Δt                                                   2
                                                    ​           ​                                     ​                                                        ​                        ​




                                                                                      ​




                                                                t = tj+ 1                                                      2
                                                                                                                                           ​




                                                                                                      ​




                                                                                                  ​




                                                                                      2
                                                                                              ​




           Y para obtener las diferencias centrales de segundo orden en el tiempo t = Δt/2﻿hacemos un
           promedio entre las diferencias centrales en t = j ﻿y t = j + 1﻿




Resumen de análisis numérico                                                                                                                                                                                               13

---

<!-- Page 14 -->

(                                     ) − O(Δx2 )
                                                                                                                j                            j                 j                              j+1                                   j+1                    j+1
                           ∂2 u                             1 ui+1 − 2ui + ui−1   ui+1 − 2ui + ui−1
                                                          =                     +
                                                                                                                            ​                    ​                         ​                                   ​                           ​                     ​




                           ∂x2
                                           ​    ​




                                                 x = xi     2    ​




                                                                    (Δx)2
                                                                             ​




                                                                                         (Δx)2
                                                                                             ​                                                                                 ​                                                                                     ​




                                                t = tj+ 1                ​
                                                                             ​




                                                                 2
                                                                     ​




           Volviendo al ejemplo de la difusión de calor:

                                                                                                                                                     ∂2 u      ∂u
                                                                                                                                             k          2
                                                                                                                                                          = cρ
                                                                                                                                                     ∂x        ∂t
                                                                                                                                                               ​                               ​




                                                                                                                                                                                                                                                         uj+1 − ujj
                                                                                                                                                                                                                                                       (            )
                          k                uji+1 − 2uji + uji−1   uj+1     j+1
                                                                   i+1 − 2ui   + uj+1
                                                                                  i−1                                                                                                                                                                     i
                                                                +                                                                                                                                                          = cρ
                                                                                                                                                                                                                                                                             ​                   ​
                                                    ​                            ​                      ​                                ​                             ​                           ​




                          2                       (Δx)2                  (Δx)2                                                                                                                                                                              Δt
                               ​       ​                                                                    ​   ​                                                                                      ​   ​           ​                                                                             ​       ​             ​




                                       Diferencia central en t=j                                                                Diferencia central en t=j+1
                                                                                                                                                                                                                                      Diferencia central en t=j+1/2

                                            kΔt
           Y por último, reemplazando r = cρ(Δx)2﻿                                                                               ​




                                   −r ⋅ uj+1               j+1
                                         i−1 + (2 + 2r) ⋅ ui​  − r ⋅ uj+1        j              j        j
                                                                      i+1 = r ⋅ ui−1 + (2 − 2r)ui + r ⋅ ui+1                         ​                                             ​ ​                                     ​                                             ​                                           ​ ​




                                                                                 Valores proximos                                                                                                                                  Valores anteriores

           Si r = 1﻿, entonces Δt = (Δx)2 /k ﻿siendo k la constante que multiplica la derivada parcial doble
           espacial. Entonces queda:

                                                                                                        j+1                                          j+1                            j+1                            j                   j
                                                                                                 −ui−1 + 4 ⋅ ui         ​                                  ​   − ui−1 = ui−1 + ui+1       ​                                    ​                   ​




           Este método requiere la resolución de un sistema de ecuaciones lineales para cada paso, se trata de un
           sistema tri-diagonal.



           Aproximación a funciones
           Dada una serie de puntos dato, se desea obtener una función continua que aproxime a la primera, de
           acuerdo a un cierto criterio de aproximación.

           Funciones aproximantes (¿con qué aproximo?)
                Funciones polinómicas                                                                                                                                                         Funciones trigonométricas

                      n                                                                                                                                                                                                                        n
           p(x) = ∑ ai xi = a0 + a1 x + a2 x + ⋯ + an x
                           ​       ​                    ​                                ​              ​
                                                                                                                    2
                                                                                                                                                       ​
                                                                                                                                                                   n
                                                                                                                                                                                                                   p(x) = ∑ ai cos(ix) + bi sin(ix)    ​   ​                                             ​




                     i=0                                                                                                                                                                                                               i=0

                Funciones exponenciales                                                                                                                                                       Funciones racionales

                                                                n
                                                                                                                                                                                                                                           ∑ni=0 ai ⋅ xi
                                               p(x) = ∑ ai e                                     bi x                                                                                                                                p(x) = n
                                                                                                                                                                                                                                                                                     ​       ​




                                                                                                   ​




                                                                                                                                                                                                                                           ∑i=0 bj ⋅ xj
                                                                                                                                                                                                                                                                                                                 ​

                                                                                     ​




                                                                                                                                                                                                                                                                                 ​       ​




                                                                i=0



           Criterios de aproximación (¿cómo aproximo?)
           La base del problema de aproximación es el criterio utilizado para determinar las constantes de la
           función aproximante.


           Aproximación por Taylor




Resumen de análisis numérico                                                                                                                                                                                                                                                                                                   14

---

<!-- Page 15 -->

Esta aproximación encuentra un polinomio de grado n que aproxima a f(x) alrededor del punto x0 ﻿. El                                                                                                              ​




           polinomio aproximante pn (x)﻿coincide con f(x) en el punto x0 ﻿y esto también se cumple para sus k
                                         ​                                                                                                                 ​




           derivadas.

                                                                    p(x0 ) = f(x0 )                    ​                               ​




                                                         pn (x0 ) = f (k) (x0 ), ∀k = 1, 2, 3, …
                                                          (k)
                                                             ​        ​                                                ​




           Expresando el desarrollo de Taylor de f(x) alrededor del x0 ﻿tenemos                                                            ​




                                                                                                   f ′′ (x0 )(x − x0 )2     f (n) (x0 )(x − x0 )n
                        p(x) = f(x0 ) + f ′ (x0 )(x − x0 ) +                                                            +⋯+
                                                                                                                               ​                               ​                                             ​   ​




                                                                                                              2!
                                     ​                   ​                         ​                                                                                   ​                                             ​




                                                                                                                                       n!
           Con un término de error de:

                                                                                                                           f (n+1) (ϵ(x))(x − x0 )n+1
                                             p(x) − f(x) = Rn (x) =
                                                                                                                                                                                             ​




                                                                                                                                     (n + 1)!
                                                                                               ​                                                                                                     ​




           Polinomio interpolante
           El polinomio interpolante pasa por todos los puntos datos, intentando aproximar a la función f(x)
           desconocida. Para calcular los polinomios, se utiliza el siguiente criterio de aproximación:

                                                             f(xi ) = p(xi ) ∀i = 0, 1, … , n
                                                                          ​                                ​




           Es decir, dados n+1 puntos debemos hacer coincidir los valores del polinomio interpolante pn (x)﻿con la                                                                                                       ​




           función aproximada f(x)﻿, en cada punto xi ﻿.                               ​




           Por ejemplo, si se tienen 4 puntos pertenecientes a una función f(x)﻿desconocida:

            i                       x                                                              f(x)                                                                          p(x)

            0                       -4                                                             -7.38                                                                         -7.38

            1                       -2                                                             0.52                                                                          0.52

            2                       0                                                              2                                                                             2

            3                       2                                                              14.52                                                                         14.52

           Y se puede plantear el siguiente sistema de ecuaciones:

                                                 1           −4                   16               −64   a0                                    ​             −7.38
                                                 1           −2                    4               −8    a                                                    0.52
                                                                                                       ⋅ 1                                                 =
                                                                                                                                               ​




                                                 1            0                    0                0    a2                                                     2
                                                 ​   ​            ​                        ​                       ​       ​       ​               ​   ​                   ​             ​       ​




                                                                                                                                               ​




                                                 1            2                    4                8    a3                                    ​             14.52

           Resolviendo, se obtienen los coeficientes del polinomio interpolante.
           Es demostrable que el polinomio interpolante que pasa por n+1 puntos es único.


           Polinomio de Lagrange
           Sea el polinomio:

                                                                                                                                                                               n
                                         A(x) = (x − x0 )(x − x1 ) … (x − xn ) = ∏(x − xi )
                                                                              ​                                ​                                                   ​                 ​                   ​




                                                                                                                                                                               i=0




Resumen de análisis numérico                                                                                                                                                                                                     15

---

<!-- Page 16 -->

Por lo tanto todos los xi ﻿serán ceros de dicho polinomio. Además podemos definir otor polinomio Ak ﻿,
                                          ​                                                                                                                                                                                                    ​




           en el cuál todos los xi ﻿serán ceros de dicho polinomio, menos xk ﻿
                                     ​                                                                                                                                 ​




                                                                                                                                                                                                                           n
                      Ak (x) = (x − x0 )(x − x1 ) … (x − xk−1 )(x − xk+1 ) … (x − xn ) = ∏ (x − xi )
                         ​                            ​                            ​                                 ​                                         ​                                       ​                       ​           ​




                                                                                        i=0
                                                                                         =k
                                                                                        i
                                                                                                                                                                                                                               ​




           Por lo tanto, podemos definir los coeficientes Lk (x)﻿del polinomio de Lagrange como:         ​




                                                                                                                         Ak (x)
                                                                                             Lk (x) =
                                                                                                                                   ​




                                                                                                                         Ak (xk )
                                                                                                 ​                                                     ​




                                                                                                                               ​                   ​




           Donde estos coeficientes del polinomio sólo dependen de los nodos y toman los siguientes valores:


                                                                                           Lk (xi ) = {
                                                                                                       0                                    =k
                                                                                                                                           i
                                                                                                       1                                   i=k
                                                                                             ​       ​                    ​                                        ​




           Por lo tanto, el polinomio de Lagrange queda:


                                                                       n                                                  n                                n
                                                                                                                                                    (x − xi )
                                         pn (x) = ∑ Lk (x) ⋅ f(xk ) = ∑                                                                         ∏             ⋅ yk
                                                                                                                                                                                           ​




                                                                                                                                                   (xk − xi )
                                              ​                                ​       ​                     ​                         ​       ​                           ​                       ​               ​   ​




                                                                                                                                               i=0
                                                                                                                                                                                   ​           ​




                                                                      k=0                                                k=0
                                                                                                                                               i=
                                                                                                                                                k
                                                                                                                                                                           ​




           Para nodos equiespaciados, la expresión anterior puede simplificarse, reemplazando x = x0 + s ⋅ h﻿                                                                                                                          ​




                                                  n                                                                            n
                                                                                                                                               (−1)n+k n
                               pn (s) = ∑ Lk (x0 + s ⋅ h) ⋅ f(xk ) = ∑
                                 ​                        ​       ​        ​                                     ​                         ​          ( ) ∏(s − i) ⋅ yk        ​       ​                       ​                   ​




                                                                                                                                                 n!    k i=0
                                              k=0                                                                             k=0
                                                                                                                                                                                               i=k
                                                                                                                                                                                                
                                                                                                                                                                                                           ​




           Interpolación con diferencias finitas
           Para puntos equiespaciados únicamente y utilizando diferencias ascendentes, tenemos:

                                                 Δf(x) = f(x + h) − f(x)
                                                              2
                                        Δ f(x) = Δ(Δf(x)) = Δ(f(x + h) − f(x)) =
                               = Δf(x + h) − Δf(x) = f(x + 2h) − f(x + h) − f(x + h) + f(x) =
                                              = f(x + 2h) − 2f(x + h) + f(x)

                                                                                           Δn = Δ(Δn−1 f(x))

           Con las diferencias, es posible formar una tabla tal que:




Resumen de análisis numérico                                                                                                                                                                                                                       16

---

<!-- Page 17 -->

Newton con diferencias ascendentes
           Esta expresión nos permite obtener el polinomio interpolante de Newton, con diferencias ascendentes.
           La misma puede utilizarse únicamente si los puntos son equiespaciados:

                                                              x − x0
                                                                                  s=
                                                                                                               ​




                                                                                                                   ​




                                                                h
                                                  s(s − 1) 2         s(s − 1) … (s − n + 1) n
                             pn (s) = y0 + sΔy0 +         Δ y0 + ⋯ +                       Δ y0
                                                     2!
                                 ​           ​           ​                    ​        ​                                                       ​       ​




                                                                               n!
           Donde cada diferencia es la parte superior de la tabla. Quedándose con el valor más arriba.

           Newton con diferencias descendentes
           Similar a las diferencias ascendentes, sin embargo:

                                                          x − x0
                                                                                  s=
                                                                                                               ​




                                                                                                                   ​




                                                             h
                                              s(s + 1) 2          s(s + 1) … (s + n + 1) n
                        pn (s) = y0 + sΔy−1 +         Δ y−2 + ⋯ +                       Δ y−n
                                                 2!
                             ​       ​               ​                ​                    ​                                                       ​       ​




                                                                            n!
           Y las diferencias son los valores inferiores de la tabla.


           Interpolación con diferencias divididas
           Para puntos no equiespaciados se puede utilizar diferencias divididas:

                                                                      f(xi+1 ) − f(x)
                                                             Df(xi ) =
                                                                                                   ​




                                                                         xi+1 − xi
                                                                          ​




                                                                                                           ​           ​




                                                                          i+1 ) − D     f(xi )
                                                                   n−1              n−1
                                                                 D     f(x
                                                     Dn f(xi ) =
                                                                                                       ​                       ​




                                                                          xi+n − xi
                                                              ​                                                                    ​




                                                                                                               ​           ​




           Newton con diferencias divididas
           Ídem a las anteriores fórmulas:

            pn (x) = y0 + (x − x0 )Dy0 + (x − x0 )(x − x1 )D2 y0 + ⋯ + (x − x0 )(x − x1 ) … (x − xn−1 )Dn yo
               ​         ​               ​       ​                ​                ​           ​                                       ​   ​                   ​   ​




           Es posible formar una tabla como la anterior, tomando los valores superiores para usar en la fórmula.


           Interpolación por splines cúbicos




Resumen de análisis numérico                                                                                                                                           17

---

<!-- Page 18 -->

Dada una función f definida en [a,b] y un conjunto de números, llamados nodos tal que a = x0 <                                                                                                                                                                                                                                                                    ​




           x1 < ⋯ < xn = b﻿, un polinomio interpolante cúbico spline S, para f, es una función que satisface las
              ​                     ​




           siguientes condiciones:

            1. S es un polinomio cúbico denotado Sj ﻿en el subintervalo [xj , xj+1 ]∀j = 0, 1, … , n − 1﻿                                            ​                                                                                                                                                           ​                                   ​




            2. S(xj ) = f(xj ) ∀j = 0, 1, … , n﻿
                           ​            ​




            3. Sj+1 (xj+1 ) = Sj (xj+1 ) ∀j = 0, 1, … , n − 2﻿
                       ​        ​               ​                      ​




                ′
            4. Sj+1 (xj+1 ) = Sj′ (xj+1 ) ∀j = 0, 1, … , n − 2﻿
                       ​        ​               ​                      ​




                ′′
            5. Sj+1 (xj+1 ) = Sj′′ (xj+1 ) ∀j = 0, 1, … , n − 2﻿
                       ​        ​                   ​                      ​




           Además dicha función debe satisfacer alguna de las siguientes condiciones de frontera:

                  Frontera libre                                                                                                                                                                                                                                         Frontera sujeta

                               S ′′ (x0 ) = S ′′ (xn ) = 0
                                            ​                                      ​
                                                                                                                                                                                                                                                                                                     S ′ (x0 ) = f ′ (x0 ), S ′ (xn ) = f ′ (xn )
                                                                                                                                                                                                                                                                                                                                         ​                   ​           ​       ​




           La forma general de un polinomio de spline cúbico es:

                                                         Sj (x) = aj + bj (x − xj ) + cj (x − xj )2 + dj (x − xj )3
                                                               ​                                     ​                                   ​                                                           ​                                               ​                                                   ​                                           ​           ​




           Aplicando la condición S(xj ) = f(xj )﻿es evidente que:             ​                             ​




                                                                                                                                                 Sj (xj ) = aj = f(xj )
                                                                                                                                                             ​                           ​                                               ​                                                           ​




           Luego, aplicando la condición Sj (xj+1 ) = Sj+1 (xj+1 )﻿se tiene que:               ​                     ​                                                                       ​                                                   ​




                                                                    aj+1 = Sj (xj+1 ) = Sj+1 (xj+1 ) =                       ​                                               ​                                               ​                                                       ​                                       ​




                                                        = aj + bj (xj+1 − xj ) + cj (xj+1 − xj )2 + dj (xj+1 − xj )3
                                                                   ​                       ​                     ​                                           ​                                               ​                                               ​                                   ​                                           ​           ​           ​




           Para simplificar, tomamos h = xj+1 − xj ﻿                                                     ​                                       ​




                                                                                                    aj+1 = aj + bj hj + cj h2j + dj h3j
                                                                                                                                     ​                                           ​                                       ​           ​                                   ​                   ​                                   ​               ​




           Derivando el polinomio de splines, se tiene:

                                                                                                     Sj′ (x) = bj + 2cj hj + 3dj h2j
                                                                                                                                 ​                                                               ​                                                       ​           ​                                               ​               ​




                                                                                                   ⇒ Sj′ (xj ) = bj ∀j = 0, 1, … , n − 1
                                                                                                                             ​                           ​                                               ​




           Aplicando la condición Sj′ (xj+1 ) = Sj+1
                                                 ′
                                                     (xj+1 )﻿se tiene que:
                                                           ​                           ​                                                     ​                                       ​




                                                                                                    bj+1 = Sj′ (xj+1 ) = Sj+1
                                                                                                                         ​
                                                                                                                          ′
                                                                                                                              (xj+1 ) =                                  ​                                               ​                                                       ​                                       ​




                                                                                                          bj + 2cj hj + 3dj h2j                                      ​                                           ​               ​                                           ​




           Volviendo a derivar el polinomio, se tiene:

                                                                                                                                             Sj′′ (x) = 2cj + 6dj hj
                                                                                                                                                                 ​                                                                           ​                                           ​                   ​




                                                                                                                                                        S ′′ (xj )
                                                                                                                                                   ⇒ cj
                                                                                                                                                                                                                                                                 ​




                                                                                                                                                             2
                                                                                                                                                                                                                     ​                                                   ​




           Por lo tanto, si:




Resumen de análisis numérico                                                                                                                                                                                                                                                                                                                                                         18

---

<!-- Page 19 -->

Sj′′ (xj+1 ) = 2cj + 6dj hj              ​                                                                               ​                                                                                       ​                                                                   ​                   ​




                                                                                     Sj (xj+1 ) = 2cj+1 = Sj′′ (xj+1 )
                                                                                      ′′
                                                                                                 ​                                                                ​                                                                                                                           ​                                                                   ​                                                   ​




                                                                   ⇒ cj+1 = cj + 3dj hj ∀j = 0, 1, … , n − 1
                                                                                         ​                                                    ​                                                                                                   ​                   ​




           Despejando dj ﻿queda:   ​




                                                                                                             cj+1 − cj
                                                                         dj =                                          ∀j = 0, 1, … , n − 1
                                                                                                                                                      ​                                                                       ​




                                                                                                                3hj
                                                                                                                                                                                                                                      ​




                                                                                                                                                                                      ​




           Y reemplazando dj ﻿en aj+1 ﻿tenemos:
                                          ​                ​




                                                          aj+1 = Sj (xj+1 ) = Sj+1 (xj+1 ) =         ​                                                                            ​                                                                               ​                                                                               ​                                                               ​




                                                               aj + bj hj + cj h2j + dj h3j                           ​                                                                           ​                               ​                                                   ​                               ​                                                       ​                   ​




                                                                    (2cj + cj+1 )h2j
                                              ⇒ aj+1 = aj + bj hj +                   , ∀j = 0, 1, … , n − 1
                                                                                                                                                                                                                                          ​                                                                               ​                           ​




                                                                            3
                                                               ​         ​                               ​                ​                                                                                                                                                                                                                               ​




           Y reemplazando dj ﻿en bj+1 ﻿tenemos:
                                          ​            ​




                                                             bj+1 = Sj′ (xj+1 ) = Sj+1
                                                                                    ′
                                                                                       (xj+1 ) = ​                                                                        ​                                                                                   ​                                                                               ​                                                           ​




                                                                  = bj hj + 2cj hj + 3dj h2j                                                              ​                                   ​                                                                           ​                           ​                                                                   ​                   ​




                                                      ⇒ bj+1 = bj + hj (cj + cj+1 ), ∀j = 0, 1, … , n − 1
                                                                     ​                       ​                                                                ​                                           ​                                                                               ​




           Despejando bj ﻿de la ecuación aj+1 ﻿obtenemos:
                               ​                                             ​




                                                                                                             aj+1 − aj   (2cj + cj+1 )hj
                                                                             bj =                                      −
                                                                                                                                                                      ​                                                                               ​                                                                               ​                                                                       ​               ​




                                                                                                                               3
                                                                                     ​                                                                                                                                                                    ​                                                                                                                                                                       ​




                                                                                                                hj                                                                            ​




           Y disminuimos el índice en 1:

                                                                                                             aj − aj−1   (2cj−1 − cj )hj−1
                                                                    bj−1 =                                             −
                                                                                                                                      ​                                                                                                               ​                                                                                                       ​                                               ​                               ​




                                                                                                                                3
                                                                                     ​                                                                                                                                                                    ​                                                                                                                                                                                       ​




                                                                                                                hj−1                                                                                          ​




           Y también disminuimos el índice de la otra ecuación de bj+1 ﻿quedando:                                                                                                                                                                                                                                                         ​




                                                                                      bj+1 = bj + hj (cj + cj+1 )                         ​                                                                           ​                                                           ​                                       ​                                                               ​




                                                                                     ⇒ bj = bj−1 + hj−1 (cj−1 + cj )
                                                                                                                  ​                                                                                                       ​                                                                                       ​                                                   ​                                                   ​




           Y reemplazando en la anterior fórmula de bj−1 ﻿se llega al siguiente sistema de ecuaciones:                                                                                    ​




                                                                                                                                                                                                                                                                                                                                  3(aj+1 − aj ) 3(aj − aj−1 )
                                       hj−1 cj−1 + 2(hj−1 − hj )cj + hj cj+1 =                                                                                                                                                                                                                                                                 −
                                                                                                                                                                                                                                                                                                                                                                                      ​                                               ​               ​       ​




                                              ​   ​                              ​                            ​                                   ​                                                                                       ​                                   ​                                                                                                                                                           ​                       ​




                                                                                                                                                                                                                                                                                                                                       hj           hj−1                                              ​                                                   ​




           El sistema posee n ecuaciones y n+1 incógnitas, por lo tanto, es preciso usarlas condiciones de
           frontera. Por ejemplo para el caso de frontera libre o spline cúbico natural, tenemos:

                                                                                         S ′′ (x0 ) = S ′′ (xn ) = 0                                                                                  ​                                                                                                                           ​




                                                                                                    S ′′ (xn )
                                                                                            cn =               =0
                                                                                                                                                                                                                                                                                                  ​




                                                                                                         2
                                                                                                                                                                              ​                                                                                                                               ​




                                                                                      ′′
                                                                                     S (x0 ) = 2c0 + 6(x0 − x0 ) = 0          ​                                                                                                               ​                                                                               ​                                                   ​




           De esta forma, queda conformada una matriz tri-diagonal:




Resumen de análisis numérico                                                                                                                                                                                                                                                                                                                                                                                                                                          19

---

<!-- Page 20 -->

1                                0           0                                                                                                                              0                                                                        …                               0
                                         h0          ​               2(h0 + h1 )
                                                                               ​     h1            ​                                                 ​                                                               0                                                                        …                               0
                                         0                               h1      2(h1 + h2 )
                                                                                       ​                                                     ​                                       ​                               h2       ​                                                               …                               0
                               A=        ​                   ​                                             ​                                                                                         ​                                            ​                                                                       ​           ​   ​




                                             ⋮                                     ⋮                                                     ⋮                                                                        ⋱                                                      ⋮          ⋮
                                             0                                     0                                                     …                                                                       hn−2                     ​                       2(hn−2 + hn−1 ) hn−1        ​                   ​               ​




                                             0                                     0                                                     …                                                                        0                                                      0         1

           Y su correspondiente vector de términos independientes:

                                                                                                                                                                                                         0
                                                                                                                                         3(a2 −a1 )
                                                                                                                                            h1
                                                                                                                                                    − 3(a1h−a
                                                                                                                                                         ​




                                                                                                                                                           0
                                                                                                                                                             0)
                                                                                                                                                                 ​
                                                                                                                                                                                 ​




                                                                                                                                                                                         ​
                                                                                                                                                                                                                                      ​




                                                                                                                                                                                                                                                      ​
                                                                                                                                                                                                                                                              ​




                                                                                                                                                                                                                                                                  ​




                                                                                                                                                                                                         ⋮
                                                                                               b=                ​                                                                                                                                                                ​   ​




                                                                                                                                    ⋮
                                                                                                                     3(an − an−1 )
                                                                                                                        hn−1       − 3(an−1h−0 an−2 )
                                                                                                                                         ​




                                                                                                                                                             ​
                                                                                                                                                                         ​




                                                                                                                                                                             ​
                                                                                                                                                                                                                                              ​




                                                                                                                                                                                                                                                          ​
                                                                                                                                                                                                                                                                          ​




                                                                                                                                                                                                                                                                              ​




                                                                                                                                    0

                Los valores aj , hj ﻿se obtienen a partir de los datos y con ellos se arma el sistema.
                                ​    ​




                Resolviendo el sistema tri-diagonal planteado, se obtienen los valores de cj ﻿                                                                                                                                                                                                                            ​




                Con los valores de aj ﻿y cj ﻿se calculan los valores de bj ﻿
                                                                 ​     ​                                                                                                                                                  ​




                Con los valores de cj ﻿y hj ﻿se calculan los valores de dj ﻿
                                                         ​                 ​                                                                                                                                                      ​




           Aproximación por mínimos cuadrados
           Se utiliza un polinomio de grado n como función aproximante. Para determinar los coeficientes del
           polinomio, se establece un criterio de aproximación; que la diferencia entre los valores de la función los
           del polinomio evaluado en cada uno de los puntos dato sea mínima. El grado del polinomio se elige y
           no está determinado por la cantidad de puntos dato. La función aproximante es de la forma:

                                                                               p(x) = a0 + a1 x + a2 x2 + ⋯ + an xn  ​                           ​                                                           ​                                                                            ​




           Y la función a minimizar es:

                                                                                                                                                                 M                                                                                                                                M
                                                                     F (a0 , a1 , … , an ) = ∑(yk − p(xk )) = ∑ ϵ2k
                                                                                   ​           ​                                     ​                                                           ​               ​                                                    ​
                                                                                                                                                                                                                                                                              2
                                                                                                                                                                                                                                                                                                      ​       ​




                                                                                                                                                                 k=1                                                                                                                          k=1

           Para obtener el mínimo, se calculan las derivadas de F respecto a cada coeficiente y se igualan a cero.

                                                                                                               ∂F
                                                                                                                   = 0 ∀i = 0, 1, … , n
                                                                                                               ∂ai
                                                                                                                             ​




                                                                                                                         ​




                                                                               M
                                    ∂F
                                        = −2 ∑[yk − (a0 + a1 xk + a2 x2k + ⋯ + an xnk )xik ] = 0
                                    ∂ai
                                                 ​                                         ​           ​                         ​                                   ​                       ​                        ​                               ​                                           ​       ​           ​




                                             ​




                                                                               k=1

           Operando algebraicamente:




Resumen de análisis numérico                                                                                                                                                                                                                                                                                                                  20

---

<!-- Page 21 -->

M                                                                    n
                                                                                                      ∑(yk − ∑ aj xik )xik = 0
                                                                                                                          ​                           ​                                        ​                               ​                   ​                   ​




                                                                                                      k=1                                                                  j=0
                                                                                                      M                                                                      n
                                                                                                   ∑(yk xik − ∑ aj xjk xik ) = 0
                                                                                                                  ​                   ​                       ​                                        ​                               ​                       ​           ​




                                                                                                  k=1                                                                           j=0
                                                                                                  M                                                                            M    n
                                                                                                  ∑ yk xik − ∑ ∑ aj xj+1
                                                                                                              ​




                                                                                                                     k   =0                       ​                                        ​                                       ​                       ​                               ​




                                                                                                  k=1                                                                 k=1 j=0
                                                                                                  M                                                                   n      M
                                                                                              ∑ yk xik − ∑ aj (∑ xk ) = 0
                                                                                                                  i+j
                                                                                                          ​                               ​                                            ​                       ​                                       ​                               ​




                                                                                              k=1                                                                     j=0                                                      k=1


           Con lo que se obtiene un sistema de ecuaciones lineales:

                                                                                                      M       n     M
                                                                                                   ∑ yk xk = ∑ aj (∑ xi+j
                                                                                                         i
                                                                                                                      ​




                                                                                                                       k )        ​                       ​                                                ​                               ​                       ​                                   ​




                                                                                                   k=1       j=0   k=1


           El sistema resultante queda:

                                                          M                                                       M                                                                                                                                                M                                                                                           M
                            M                          ∑k=1 xk    ​       ​                           ∑k=1 x2k                                ​                   ​                        …                                                   ∑k=1 xnk                                            ​       ​

                                                                                                                                                                                                                                                                                                                               a0   ​
                                                                                                                                                                                                                                                                                                                                                      ∑k=1 yk                  ​               ​




                         M                              M                                              M                                                                                                                                        M                                                                                                      M
                        ∑k=1 xk        ​   ​           ∑k=1 x2k   ​       ​                           ∑k=1 x3k                                ​                   ​                        …                                                   ∑k=1 xn+1
                                                                                                                                                                                                                                                     k                             ​                               ​           a1   ​                 ∑k=1 yk xk       ​                   ​       ​




                         M                              M                                              M                                                                                                                                        M                                                                                                      M
                        ∑k=1 x2k
                        ​
                                       ​   ​

                                                   ​
                                                       ∑k=1 x3k   ​       ​

                                                                                  ​
                                                                                                      ∑k=1 x4k                                ​                   ​

                                                                                                                                                                           ​
                                                                                                                                                                                           …                               ​
                                                                                                                                                                                                                                               ∑k=1 xn+2
                                                                                                                                                                                                                                                     k                             ​                               ​

                                                                                                                                                                                                                                                                                                                       ​   ​
                                                                                                                                                                                                                                                                                                                               a2
                                                                                                                                                                                                                                                                                                                               ​
                                                                                                                                                                                                                                                                                                                                    ​




                                                                                                                                                                                                                                                                                                                                            ​   ​      ​
                                                                                                                                                                                                                                                                                                                                                               2
                                                                                                                                                                                                                                                                                                                                                    = ∑k=1 yk xk       ​                   ​       ​

                                                                                                                                                                                                                                                                                                                                                                                                           ​   ​




                               ⋮                           ⋮                                                                  ⋮                                                            ⋱                                                                                       ⋮                                            ⋮                         ⋮
                         M
                        ∑k=1 xnk
                                                        M
                                                       ∑k=1 xn+1
                                                                                                   M
                                                                                                  ∑k=1 xn+1                                                                                …
                                                                                                                                                                                                                                                        M
                                                                                                                                                                                                                                                       ∑k=1 x2n                                                                an       ​
                                                                                                                                                                                                                                                                                                                                                        M
                                                                                                                                                                                                                                                                                                                                                       ∑k=1 yk xnk
                                   ​           ​




                                                             k​               ​




                                                                                                        k                     ​                                        ​




                                                                                                                                                                                                                                                             k                                 ​               ​                                                   ​                   ​               ​




           Una vez calculados los coeficientes del polinomio, es posible calcular algunas métricas:

                Valor cuadrático medio (RMS)                                                                                                                                                                                                           Varianza al cuadrado

           Mide qué tanto se aproxima el polinomio a los                                                                                                                                                                   Además de medir la aproximación a los datos,
           datos.                                                                                                                                                                                                          mide el esfuerzo de cómputo.

                                                                                                                                                                                                                                                                                                                                                           M
                                                         ∑k=1 ϵ2k
                                                                  M                                                                                                                                                                                                                                                                                  ∑k=1 ϵ2k
                                                                                                                                                                                                                                                                                                                   σ 2 (n) =
                                                                                                                                                                                                                                                                                                                                                               ​           ​




                               RMS =
                                                                      ​               ​




                                                                                                                                                                                                                                                                                                                                                    M −n−1
                                                                                                                                                                                                                                                                                                                                                                                   ​




                                                                                          ​   ​




                                                          M



           Integración numérica
           Se desea calcular numéricamente una integral tal que:

                                                                                                                                                                                                       b
                                                                                                                              I(f) = ∫ f(x)dx                                                                      ​




                                                                                                                                                                                           a

           El método básico utilizado para obtener el valor de una integral definida, se denomina cuadrática
           numérica y está basado en la siguiente fórmula:

                                                                                                                                                                  n
                                                                                                                                                          ∑ Hi f (xi )         ​                   ​                                               ​




                                                                                                                                                          i=0
                                                                                                      b                                                                                    n
                                                                      ⇒ ∫ f(x)dx = ∑ Hi f (xi ) + Error   ​                                                                                                            ​                       ​                               ​




                                                                                                  a                                                                                i=0




Resumen de análisis numérico                                                                                                                                                                                                                                                                                                                                                                                       21

---

<!-- Page 22 -->

Si se conocen los valores de las abscisas xi ﻿siendo i = 0, 1, … , n﻿y estos valores son
                                                                                       ​




           equiespaciados, se utilizarán las fórmulas de Newton-Cotes para hallar los correspondientes valores
           de Hi ﻿​




           Otras formas de calcular los Hi ﻿se logran utilizando las fórmulas Gauss-Legendre, o de Cuadrática
                                          ​




           Gaussiana.


           Métodos de Newton-Cotes
           La estrategia consiste en aproximar los puntos de la función f(x)﻿y luego integrar el polinomio
           resultante:

                                                                                           b                                                                b
                                                  I(f) = ∫ f(x)dx ≈ ∫ pn (x)dx                 ​                                                                ​           ​




                                                                                       a                                                                a

           Y considerando el error de interpolación, tenemos:

                                                                   b                                                b                                                                   b
                                      I(f) = ∫ f(x)dx = ∫ pn (x)dx + ∫ E(x)dx
                                                                       ​                                                    ​               ​                                               ​




                                                           a                                                a                                                                       a

           Esta fórmula puede utilizarse de diferentes formas, ya que el rango de ajuste del polinomio no
           necesariamente tiene que coincidir con el intervalo de integración. En el caso que los extremos de
           integración coincidan con el intervalo de interpolación, se llaman fórmulas cerradas de Newton-Cotes,
           de lo contrario, se denominan fórmulas abiertas.
           Las fórmulas de Newton-Cotes más utilizadas son aquellas que poseen mejor ajuste y menor error de
           redondeo, es decir, aquellas que utilizan un polinomio de interpolación de grado bajo.

           Método de trapecios (polinomio grado 1)
           Dados dos puntos es posible aproximar un
           polinomio interpolante de Newton de grado 1.




           Aproximando con diferencias finitas ascendentes, tenemos:
                                                   x1                                                       x1
                                              ∫                    f(x)dx ≈ ∫
                                                           ​                                                            ​




                                                               ​                                                            (y0 + sΔy0 )dx =
                                                                                                                            ​                       ​                           ​




                                                  x0                                                       x0
                                                                                                            2
                                                       ​                                                        ​




                                                                                Δy0
                                                                  | ] = h [y0 +     ]=
                                                               s 1         1
                                       = h[y0 + s|0 + Δy0
                                                                                                                                                                                                    ​




                                                                2 0              2
                                                   ​                           ​                       ​        ​                       ​                           ​                                   ​




                                                            y1 − y0
                                                  = h [y0 +         ] = [y1 + y0 ]
                                                                         h                         ​                            ​




                                                               2         2
                                                                                   ​                                                ​                       ​           ​                       ​




           El erro es de la forma:

                                                                                                            −h3 ′′
                                                                                   Error =                     f (ϵ)
                                                                                                            12
                                                                                                                                                ​




Resumen de análisis numérico                                                                                                                                                                                22

---

<!-- Page 23 -->

Si subdividimos el intervalo en cuya área debajo de la curva queremos calcular en subintervalos
           equiespaciados o no, la integral aproximada será igual a la suma de las áreas de los trapecios
           correspondientes a cada uno de los subintervalos.

                                                                                                                                                      xi+1
                                                                                                                                                                                                                                                   h
                                                                                                                                                 ∫
                                                                                                                                                                              ​




                                                                                                                                                                                              f(x)dx ≈                                               [yi + yi+1 ]
                                                                                                                                                                                                                                                   2
                                                                                                                                                                                  ​                                                                        ​               ​                                           ​




                                                                                                                                                     xi   ​




           Y extendiendo la expresión a n puntos equiespaciados, se obtiene:

                                                       b                                           n−1
                                                           h                  h
                                               ∫ f(x)dx ≈ ∑ [yi + yi+1 ] = ⋯ = [y0 + 2y1 + 2y2 + ⋯ + 2yn−1 + yn ]
                                                           2                  2
                                                           ​                                                               ​   ​     ​                                    ​                                                                        ​               ​                                           ​                   ​                                   ​       ​




                                                a                                                  i=0

           El error global del método surge de sumar todos los errores locales de cada trapecio:

                                                                                                                                   −h3 ′′
                                                               Error global =                                                         [f (ϵ1 ) + f ′′ (ϵ2 ) + ⋯ + f ′′ (ϵn−1 ) + f ′′ (ϵn )+] =
                                                                                                                                   12
                                                                                                                                                                                                  ​                                            ​                                                                                       ​                           ​




                                                                                                                                       −h3 ′′              a − b 2 ′′
                                                                                                                                     =      nf (ϵ) =            h f (ϵ)
                                                                                                                                        12                  12
                                                                                                                                                                                              ​                                                                                    ​




           Método de 1/3 de Simpson
           Aproximando a un polinomio de grado 2.
                                                                                                   x2                                                                 x2
                                                                                                                                                    s(s − 1) 2
                                                                                       ∫                               f(x)dx ≈ ∫
                                                                                                               ​                                                                                      ​




                                                                                                                                                             Δ y0 )dx =                                   (y0 + sΔy0 +
                                                                                                                                                        2
                                                                                                                   ​                                                                                      ​               ​                            ​                                                                       ​                   ​




                                                                                           x0                                       x0
                                                                                                                                  2
                                                                                                       ​                                                                              ​




                                                                                                                                              s(s − 1) 2
                                                                                                                           = h ∫ (y0 + sΔy0 +          Δ y0 )ds =
                                                                                                                                                  2
                                                                                                                                                 ​            ​                                                                       ​                                                                ​                   ​




                                                                                                                                0
                                                                                                                                       h
                                                                                                                                    = (y0 + 4y1 + y2 )
                                                                                                                                       3
                                                                                                                                                                                                                  ​               ​                        ​                                   ​




           Extendiendo el método para hacerlo compuesto, obtenemos que:
                                       x1
                                                                                       h
                                  ∫
                                               ​




                                                       f(x)dx =                          (y0 + 4y1 + 2y2 + 4y3 + ⋯ + 2yn−2 + 4yn−1 + yn ) + Error global
                                                                                       3
                                                   ​                                       ​                           ​                 ​                            ​                                                       ​                                                                            ​                                   ​           ​




                                      x0   ​




           Siendo el error global:

                                                                                                                                                                                                                                          −(b − a) 4 (iv)
                                                                                                                                   Error global =                                                                                                 h f (ϵ)
                                                                                                                                                                                                                                            180
                                                                                                                                                                                                                                                                                       ​




           Método de 3/8 de Simpson
           Basándose en la aproximación polinómica de tercer grado a la función:
                                                                                        x3                                                                    x3
                                                                                                                                                                 3h
                                                                                  ∫                            f(x)dx ≈ ∫
                                                                                                   ​




                                                                                                                                                                    (y0 + 3y1 + 3y2 + y3 )    p3 (x)dx =
                                                                                                                                                                  8
                                                                                                           ​                                                                              ​                   ​                                                        ​                           ​                                                   ​       ​




                                                                                       x0                                                         x0
                                                                                                                                                               −3 5 (v)
                                                                                               ​                                                                  ​




                                                                                                                                                 Error local =    h f (ϵ)
                                                                                                                                                               80
                                                                                                                                                                                                                                                               ​




           Ídem a los casos anteriores, extendiendo a n cantidad de puntos:
                xn                                               xn
                                                                                                                                   3h
           ∫                    f(x)dx ≈ ∫
                        ​                                                ​




                                                                                 p3 (x)dx =                                           (y0 + 3y1 + 3y2 + 2y3 + 3y4 + 3y5 + ⋯ + 3yn−2 + 3yn−1 + yn )
                                                                                                                                    8
                            ​                                                ​     ​                                                         ​        ​                                                               ​                    ​                                   ​                                   ​                       ​                               ​       ​   ​




               x0   ​
                                                                x0   ​




                                                                                                                                                   −(b − a) 4 (v)
                                                                                                                                   Error global =           h f (ϵ)
                                                                                                                                                      80
                                                                                                                                                                                                                                                                                           ​




Resumen de análisis numérico                                                                                                                                                                                                                                                                                                                                                               23

---

<!-- Page 24 -->

Método de Romberg
           Este método utiliza los trapecios compuestos inicialmente y luego aplica un proceso conocido como
           extrapolación de Richardson para obtener correcciones a las aproximaciones anteriores.
           Sea n1 , n2 ﻿cantidades de trapecios distintas. Y sea I ∗ ﻿el verdadero valor de la integral y In ﻿el valor de la
                   ​     ​                                                                                                                                                                                                                                                                  ​




           integral aproximada por n trapecios.

                                                            I ∗ = In1 + En1 = In2 + En2     ​                                               ​                                                       ​                                                                   ​




           Entonces:

                                                                                (b−a)3 ′′
                                                         En1                     12n22
                                                                                         f (ϵ2 )        ​                                           ​




                                                             =                                    , ϵ1 , ϵ2 ∈ [a; b]
                                                                    ​
                                                                                                    ​




                                                                        ​



                                                                                       3
                                                                                (b−a) ′′
                                                                                                                                                                ​                               ​                                           ​




                                                         En1                         2   f (ϵ 1 )
                                                                                 12n1
                                                                    ​



                                                                                                        ​                                           ​




                                                                                                    ​




           Si asumimos que f ′′ (ϵ1 ) = f ′′ (ϵ2 )﻿queda:
                                         ​           ​




                                                                                                                                                                            2
                                                                En2 = [ ] En1
                                                                         n1                                                                             ​




                                                                                                ​                                                           ​                                                           ​




                                                                         n2                                                                             ​




                                                           ⇒ In1 + En1 − In2 − En2 = 0
                                                                                ​                                   ​                                                       ​                                                                           ​




                                                                               2
                                                         In1 + En1 − In2 − [ ] En1 = 0
                                                                            n1                                                                                                      ​




                                                            ​                           ​                                   ​                                                           ​                                                                           ​




                                                                            n2                                                                                                      ​




                                                                                                                                                                                                                                                                2
                                                         (In1 − In2 ) + En1 {1 − [                                                                ] }=0
                                                                                                                                              n1                                                                                ​




                                                                ​                   ​                                               ​                                                                                               ​




                                                                                                                                              n2                                                                                ​




                                                                                                                                        In2 − In1
                                                                            ⇒ En1 =
                                                                                                                                                                        ​                                                               ​




                                                                                                                                                                                                                            2
                                                                                                                                        1 − [ nn12 ]
                                                                                                            ​                                                                                                                                   ​




                                                                                                                                                                                                        ​




                                                                                                                                                                                                            ​




                                                                                                                                                                                                        ​




           Y reemplazando el error con n1 ﻿trapecios en la aproximación de una integral I ∗ ﻿queda:
                                                 ​




                                                                                                                                                In2 − In1
                                                                            I ∗ = In1 +
                                                                                                                                                                                ​                                                                   ​




                                                                                                                                                                                                                                            2
                                                                                                                                        1 − [ nn12 ]
                                                                                                                ​                                                                                                                                           ​




                                                                                                                                                                                                                ​




                                                                                                                                                                                                                    ​




                                                                                                                                                                                                                ​




           Por lo tanto, si relacionamos la cantidad de trapecios, de manera que n2 = 2n1 ﻿                                                                                                                                                                                     ​       ​




                                                                                                                4      1
                                                                                I∗ =                              In2 − In1
                                                                                                                3      3
                                                                                                                        ​                       ​                                           ​                               ​




           Sistematizando el proceso, denominado extrapolación de Richardson, obtenemos el método de
           integración de Romberg.

           Si tenemos 1 trapecio, h = b − a﻿, por lo tanto:

                                                                                            b−a1
                                                                T0,1 =                           [f(a) + f(b)]
                                                                                             1 2
                                                                            ​                                                   ​       ​




           Si tenemos 2 trapecios, h = (b − a)/2﻿entonces:

                                 b−a 1                      b−a     1                     b−a
                       T1,1 =       { [f(a) + f(b)] + f(a +     )} = {T0,1 + (b − a)f(a +     )}
                                  2  2                       2      2                      2
                             ​       ​       ​                                                                                                                      ​                                                                                       ​               ​                   ​




           Y con 2N ﻿trapecios h = (b − a)/2N ﻿por lo tanto:

                                                           ⎧                                                                                                                                                                                                                        ⎫

Resumen de análisis numérico                                                                                                                                                                                                                                                                        24

---

<!-- Page 25 -->

⎧              2N −1         ⎫
                                    TN ,1 = ⎨TN −1,1 + N −1 ∑ f(a + N ⋅ i)⎬
                                           1          b−a          b−a
                                           2⎩         2             2     ⎭
                                          ​       ​     ​                   ​          ​                ​                   ​       ​




                                                            i=1
                                                                                           Δi=2     ​




           Si tomamos dos valores consecutivos de estas aproximaciones, podemos aplicar la fórmula ya vista
           para encontrar una mejor aproximación.

                                                                                4TN +1,1 − TN ,1
                                                            TN ,2 =
                                                                                            ​               ​




                                                                                       3
                                                                        ​                                       ​




           Por ejemplo, si tomamos N=0, queda:

                                          4T1,1 − T0,1   b−a                b−a
                               T 0, 2 =                =     [f(a) + 4f(a +     + f(b)]
                                              ​                 ​




                                                3         6                  2
                                                                    ​              ​                                            ​




           Y generalizando el esquema, para j ≥ 2﻿

                                                                        4j−1 TN +1,j−1 − TN ,j−1
                                                      TN ,j =
                                                                                                ​                   ​




                                                                               4j−1 − 1
                                                            ​                                                           ​




           Donde j ﻿es el grado del polinomio aproximante y 2N ﻿es la cantidad de trapecios utilizados para obtener
           dicha aproximación.




           Solución de ecuaciones no lineales
           El problema a resolver es encontrar las raíces de una función.


           Método de Bisección
           Teorema de Bolzano
           Dada una función f real y continua en un intervalo cerrado [a,b] con f(a) y f(b) de signos contrarios.
           Entonces existe al menos un punto c del intervalo abierto (a,b) en el que se cumple f(c)=0




Resumen de análisis numérico                                                                                                            25

---

<!-- Page 26 -->

Utilizando el teorema de Bolzano, se designa el
                                                                       método de bisección, que consiste en la
                                                                       constante comprobación que f(a) y f(b) tengan
                                                                       signos distintos, y luego acortando el intervalo en
                                                                       caso positivo.




           Error prospectivo
                                                                      b−a
                                                    ∣x − xn ∣ ≤           =ϵ
                                                                       2n
                                                            ​                         ​




           Por lo tanto si aplicamos el método de bisección, podemos calcular la cantidad de iteraciones
           necesarias para calcular la raíz con una determinada exactitud.

                                                                    log b−a
                                                                         ϵ
                                                         n≥
                                                                              ​




                                                                     log2
                                                                                  ​




           Método de punto fijo
           El método del punto fijo consiste en llevar una función f(x)=0 a la forma g(x)=x, despejando una de las x
           de la ecuación, para aplicar el siguiente esquema iterativo:

                                                         xi+1 = g(xi )
                                                                ​             ​




           Este esquema iterativo convergerá hacia la solución deseada si la función g(x) hallada, cumple ciertas
           condiciones de convergencia, ya que en un caso práctico, puede existir más de un reordenamiento
           posible.

           Teorema del valor medio
           Dada cualquier función f continua en el intervalo [a,b] y diferenciable en el intervalo abierto (a,b)
           entonces existe al menso un punto c en el intervalo (a,b) tal que la tangente a la curva en c es paralela
           a la recta secante que une los puntos (a, f(a) y (b,f(b)), es decir:

                                                 f(a) − f(b) = f ′ (c)(b − a)

           El teorema del valor medio de Lagrange de hecho es una generalización del teorema de Rolle que dice
           que si una función es definida y continua en [a,b], diferenciable en el intervalo abierto (a,b) y toma
           valores iguales en los extremos del intervalo (f(a)=f(b)) entonces existe algún punto c cuya tangente a
           la curva es horizontal: f ′ (c) = 0﻿

           Si expresamos la diferencia entre la estimación n-ésima y la solución exacta s, tenemos:

                                                                      g(xn−1 ) − g(s)
                                   xn − s = g(xn−1 ) − g(s) =                         (xn−1 − s)
                                                                                          ​




                                                                        (xn−1 − s)
                                         ​           ​                                            ​   ​




                                                                                              ​




           Y si expresamos en = xn − s por el teorema del valor medio:
                               ​     ​




Resumen de análisis numérico                                                                                                 26

---

<!-- Page 27 -->

en = g′ (ϵn−1 )en−1
                                                            ​                                       ​                   ​




                                                   ⇒ ∣en ∣ = ∣g′ (ϵn−1 )∣∣en−1 ∣
                                                                ​                                           ​                           ​




           Y por lo tanto, para que exista convergencia se debe cumplir:

                                                ∣g′ (x)∣ < 1 ∀x ∈ [s − h, s + h]

           Punto fijo sistemático
           Como no siempre es fácil obtener un reordenamiento adecuado que nos proporcione un g(x) con
           valores convergentes hacia la raíz, se suele utilizar un método sistemático para calcular g(x), en lugar
           de despejar arbitrariamente una variable en función de f(x).
           El método de punto fijo sistemático se basa en forzar el cumplimiento de la condición suficiente de
           convergencia para g(x), para ello se propone que:

                                                           g(x) = x − λf(x)

           Determinamos el valor de λ﻿de forma tal que se cumpla la condición de convergencia

                                                          ∣g′ (x)∣ < 1
                                                      0 ≤ 1 − λf ′ (x) < 1

           Ahora bien, dada f ′ (x)﻿positiva en un intervalo [a,b]

                                            0 < f ′ (x)min < ∣f ′ (x)∣ < f ′ (x)max
                                                                                ​                                                               ​




                                          0 < λf ′ (x)min < λ∣f ′ (x)∣ < λf ′ (x)max
                                                                            ​                                                                       ​




                                  0 < 1 − λf ′ (x)max < 1 − λ∣f ′ (x)∣ < 1 − λf ′ (x)min < 1
                                                       ​                                                                                                    ​




                                     0 < 1 − λf ′ (x)max < g′ (x) < 1 − λf ′ (x)min < 1
                                                                    ​                                                                                   ​




                                                                    1
                                                      ⇒λ= ′
                                                              f (x)max
                                                                                                                    ​




                                                                                                                ​




           Método de Newton
           Partiendo del desarrollo en serie de Taylor de f(x):

                                         f(x) = 0 = f(x0 ) + f ′ (x0 )(x − x0 ) + O(h2 )
                                                                        ​                               ​                                   ​




                                                                      f(x0 )
                                                   x = x1 ≈ x0 − ′
                                                                      f (x0 )
                                                                                    ​       ​                                       ​




                                                                                                                                ​




                                                                       f(xi )
                                                   ⇒ xi+1 = xi − ′
                                                                                                                            ​




                                                                      f (xi )
                                                                                        ​       ​                                   ​




                                                                                                                                ​




           Este esquema iterativo aproxima a la raíz usando la recta tangente a f(x) en el punto x0 , intersecando
           con el eje x.




Resumen de análisis numérico                                                                                                                                    27

---

<!-- Page 28 -->

Condiciones de convergencia
            1. Existencia de la raíz: Dado un cierto intervalo de trabajo [a,b], dentro del mismo debe cumplirse
               que f(a)f(b) < 0﻿

            2. Unicidad de la raíz: Dentro del intervalo de trabajo [a,b], la derivada de f(x) debe ser diferente de
               cero.

            3. Concavidad: La gráfica de la función f(x) dentro del intervalo de trabajo [a,b], debe ser cóncava,
               hacia arriba o hacia abajo. Debiendo verificarse que f ′′ (x) ≤ 0 ∨ f ′′ (x) ≥ 0 ∀x ∈ [a, b]﻿

            4. Intersección de la tangente a f(x), dentro de [a,b]: Se debe asegurar que la tangente a la curva en
               el extremo del intervalo en el cuál f’(x) sea mínima, intersecte al eje x dentro del intervalo [a,b]. De
               esta manera aseguramos que la sucesión de valores de xi ﻿se encuentre dentro del intervalo de
                                                                            ​




                trabajo.

                                                         ∣f(c)∣
                                                                   ≤ b−a
                                                         ∣f ′ (c)∣
                                                                ​




Resumen de análisis numérico                                                                                              28
