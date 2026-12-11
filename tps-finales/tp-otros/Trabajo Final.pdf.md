<!-- Source: Trabajo Final.pdf -->

<!-- Page 1 -->

Trabajo Final – Análisis Numérico
 Métodos Multipaso para Resolución de EDO



Integrantes:
García, Luciano Andrés.
Lanzillotta, Franco.
Troncoso, Luciano Gabriel.




Fecha de entrega: 30/11/2016

---

<!-- Page 2 -->

García, Lanzillotta, Troncoso                      Métodos Multipaso para Resolución de EDO

Introducción:

Una ecuación diferencial ordinaria (EDO) es una ecuación que contiene derivadas de una
función con respecto a una sola variable independiente. Muchos problemas de Ingeniería se
modelan con EDO, por lo que es de gran importancia hallar su solución. Algunos métodos
generales de resolución de EDO permiten encontrar soluciones analíticas. Sin embargo,
muchas EDO son muy difíciles o casi imposibles de resolver analíticamente, por lo que
resulta necesario recurrir a métodos que, dados los valores iniciales para x e y, hallen valores
numéricos aproximados de la solución, lo que se conoce como solución numérica.

Analizaremos dos tipos de métodos numéricos para la resolución de EDO: los unipaso y los
multipaso. Estos difieren en que los primeros calculan el siguiente valor de la solución
utilizando únicamente el valor anterior. En cambio, los segundos guardan varios valores
previos, los cuales son utilizados para el cálculo del próximo valor. Estos poseen fórmulas
para aproximar los primeros valores, y luego, la que se utiliza para obtener todos los
posteriores.

Entre los métodos unipaso más conocidos, podemos mencionar: Euler Simple, Euler
Modificado, Euler Mejorado, Runge–Kutta de 4° orden, Runge–Kutta–Fehlberg (ver
Apéndice – Fórmulas 1 a 5).

Los métodos multipaso se dividen en dos grupos: los explícitos y los implícitos. La principal
diferencia entre ellos radica en que los últimos utilizan, además de los valores previos, una
aproximación del siguiente valor para luego hallar un valor más refinado. De los métodos
explícitos, veremos el de Adams–Bashforth, y de los implícitos veremos el de
Adams–Moulton (ver Apéndice – Fórmulas 6 y 7).

Las soluciones encontradas por estos métodos prometen tener una mayor exactitud que las
de los métodos unipaso. Es por esto que se propuso realizar la implementación de ambos
tipos de métodos, para así poder realizar un análisis en el que se ponga a prueba dicha
afirmación.




                                               2

---

<!-- Page 3 -->

García, Lanzillotta, Troncoso                       Métodos Multipaso para Resolución de EDO

Procedimiento:

En primera instancia, se realizó la implementación de cada uno de los métodos mencionados
en Fortran 90. Dicha implementación almacena tanto los valores obtenidos numéricamente,
así como los valores de la solución analítica, y también el error en cada valor, el cual resulta
ser la diferencia entre los valores numéricos y analíticos.

Luego, se seleccionó un lote de pruebas de ecuaciones diferenciales, cuyas soluciones
analíticas son conocidas (ver Apéndice – Tabla 1). Para todas ellas, se calcularon los valores
de y para x desde el valor inicial hasta 10, con pasos de h=0.1, h=0.05, h=0.025 y h=0.01,
con cada uno de los métodos implementados. En todos los casos se obtuvieron los errores
máximos, los cuales se graficaron en función del paso h, para cada uno de los métodos, y
para todas las ecuaciones diferenciales analizadas (ver Apéndice – Gráficos 1 a 17). No se
incluyeron los errores de Euler Simple, ya que son notoriamente mayores a los de todos los
otros métodos, por lo que su inclusión en los gráficos no permitía ver tan claramente el resto
de los errores.



Análisis de los datos:

Podemos observar que en la gran mayoría de los casos, Adams–Bashforth resulta ser el que
posee un error mayor. Incluso, en varios casos, se vuelve inestable mientras mayor sea el
paso h, llegando a valores de error inaceptables. Esto puede verse en varios ejemplos a lo
largo del análisis (ver Apéndice – Gráficos 18 a 22).

Por otro lado, Adams–Moulton tiene un comportamiento similar al de los métodos de Euler
Modificado y de Euler Mejorado, siendo cercanos los errores en la mayoría de los casos, sin
poder encontrar un método que se destaque notablemente entre estos tres. Sin embargo, en
uno de los casos, Adams–Moulton se volvió muy inestable, al contrario de los otros dos
métodos, que siguieron manteniendo un error máximo aceptable (ver Apéndice – Gráfico 23).




                                                3

---

<!-- Page 4 -->

García, Lanzillotta, Troncoso                   Métodos Multipaso para Resolución de EDO

Conclusión:
En vista de los resultados obtenidos, podemos concluir que Adams–Bashforth no resulta ser
ni siquiera un buena opción a la hora de resolver una EDO. Aunque en la mayoría de los
casos, el error se encuentra dentro de un margen aceptable, este es casi siempre mayor que
los obtenidos en Euler Modificado y Euler Mejorado, los cuales poseen un gasto
computacional menor, tanto en memoria como en procesamiento. Además, estos dos últimos
no presentan inestabilidad en ninguno de los casos analizados, como sí lo hace
Adams–Bashforth.
Por otro lado, Adams–Moulton posee errores comparables a los de Euler Modificado y Euler
Mejorado, siendo estable en casi todos los casos, salvo uno. Sin embargo, nos encontramos
con una conclusión similar a la de Adams–Bashforth en cuanto al gasto computacional, por lo
que este método tampoco resulta muy recomendable.
Finalmente, podemos decir que si lo que se busca es una solución mucho más exacta, la
mejor opción parece ser recurrir a Runge–Kutta de 4° orden y Runge–Kutta–Fehlberg, ya que
estos poseen errores muy bajos, los cuales casi no son apreciables en los gráficos, y
tampoco presentaron inestabilidad alguna en ninguno de los casos analizados.




                                            4

---

<!-- Page 5 -->

García, Lanzillotta, Troncoso                                 Métodos Multipaso para Resolución de EDO

Apéndice:


   •         Fórmula 1: Euler Simple:

 y n+1 = y n+h⋅f ' (x n , y n )



   •         Fórmula 2: Euler Modificado:

 ~
 y n+1= y n + h⋅f ' (x n , y n )

             h
 y n+1 = y n+ ⋅[f '( x n , y n)+ f ' (x n +h , ~
                                               y n+1 )]
             2



   •         Fórmula 3: Euler Mejorado:

 ~                 h
 y      1   = y n + ⋅f ' ( x n , y n )
   n+
        2
                   2

                          h
 y n+1 = y n+ h⋅f ' (x n + , ~
                             y )
                          2 n+ 12



   •         Fórmula 4: Runge-Kutta de 4° orden:

 k 1=h⋅f ' ( x n , y n )

                 h       k
 k 2=h⋅f ' ( x n+ , y n + 1 )
                 2       2

                  h       k2
 k 3=h⋅f ' ( x n + , y n + )
                  2       2

 k 4=h⋅f ' (x n +h , y n +k 3)

             1
 y n+1 = y n+ ⋅(k 1 +2 k 2 +2 k 3 + k 4 )
             6

                                                          5

---

<!-- Page 6 -->

García, Lanzillotta, Troncoso                                              Métodos Multipaso para Resolución de EDO

   •     Fórmula 5: Runge-Kutta-Fehlberg:

 k 1=h⋅f ' ( x n , y n )

                 h      k1
 k 2=h⋅f ' ( x n+ , y n+ )
                 4      4

                  3          3    9
 k 3=h⋅f ' ( x n + h , y n + k 1 + k 2 )
                  8         32    32

                    12          1932    7200    7296
 k 4=h⋅f ' (x n +      h , yn +      k−      k+      k )
                    13          2197 1 2197 2 2197 3

                             439             3680       845
 k 5=h⋅f ' ( x n +h , y n+       k 1−8 k 2 +      k3 −      k )
                             216              513      4104 4

                   h       8           3544     1859    11
 k 6 =h⋅f ' ( x n + , y n− k 1 +2 k 2−      k +      k − k)
                   2      27           2565 3 4104 4 40 5

                25       1408      2197     k
 y n+1 = y n+       k1 +      k 3+      k 4− 5
                216      2565      4104     5



   •     Fórmula 6: Adams–Bashforth:

 y 1= y 0 +h⋅f ' ( x0 , y 0 )

              3                1
 y 2= y 1 +h⋅[ f ' (x 1 , y 1)− f '( x 0 , y 0)]
              2                2

                  23                  4                 5
 y 3= y 2 +h⋅[       f ' ( x 2 , y 2)− f ' (x 1 , y1 )+ f ' (x 0 , y 0)]
                  12                  3                12

                  55                59                 37               3
 y 4 = y 3+ h⋅[      f ' (x3 , y 3)− f ' ( x 2 , y 2 )+ f ' (x 1 , y 1)− f ' ( x 0 , y 0 )]
                  24                24                 24               8

                     1901                       1387                       109                       637                     251
 yn+5= y n+4 +h⋅[         f ' ( xn+4 , y n+4 )−      f ' (x n+3 , y n+3 )+     f ' ( xn+2 , y n+2 )−     f ' ( xn+1 , yn+1)+     f ' (x n , y n )]
                     720                        360                         30                       360                     720




                                                                       6

---

<!-- Page 7 -->

García, Lanzillotta, Troncoso                                                 Métodos Multipaso para Resolución de EDO

   •    Fórmula 7: Adams–Moulton:

 ~
 y n= y n−1 +h⋅f '( x n−1 , y n −1 )

           h
 y 1= y 0 + ⋅[ f ' (x 1 , ~
                          y 1)+ f ' ( x 0 , y 0 )]
           2

                  5                  2                 1
 y 2= y 1 +h⋅[      f ' ( x 2 ,~
                               y 2 )+ f '( x 1 , y 1)− f ' (x 0 , y 0 )]
                 12                  3                12

              3                 19               5                 1
 y 3= y 2 +h⋅[ f ' ( x 3 , ~
                           y 3)+ f ' ( x2 , y 2)− f ' (x 1 , y 1)+ f ' ( x 0 , y 0 )]
              8                 24               24               24

                      251                         646                       264                        106                        19
 y n+4 = y n+3 +h⋅[       f ' ( x n+4 , ~
                                        y n+ 4 )+     f ' (x n+3 , y n+3 )−     f ' ( x n+2 , y n+2 )+     f ' (x n+1 , y n+1 )−     f ' (x n , y n )]
                      720                         720                       720                        720                       720




   Tabla 1             Ecuación diferencial                               Solución analítica                        Condición inicial


                                                                                     √
        1                                   −
                                                1
                                                                                         9     2 2                           y (0)=1
                                   y '= y 2                                     y=
                                                                                     3
                                                                                           (x + )
                                                                                         4     3


                                                                                     √
        2                               1+ y 2                                            4 x2                               y (1)=1
                               y'=             2                                y=             −1
                                      xy (1+ x )                                         1+ x2
        3                           y +√ x − y                                 y=x sin( ln (x))                              y (1)=0
                                                2    2
                             y '=
                                         x
        4                                           2y                                     4
                                                                               (x +1) +(x+1)
                                                                                                       2
                                                                                                                             y (0)=1
                            y ' =(x+ 1)3 +                                  y=
                                                    x+1                               2
        5                        y + x 3+ 3 x 2−2 x                        x 3+ 6 x2−4 x ln ( x )+ x                         y (1)=4
                          y '=                                          y=
                                          x                                          2
        6                         1−4 x+ 2 y x 2                                   1                                         y (1)=2
                            y'=                                                  y= +2 x−1
                                    2
                                   x (2 x−1)                                       x

        7                                   3
                              y '=(x y ) −x y                                             1                                  y (0)=5
                                                                                 √ x +1+3 e
                                                                                                  2
                                                                                     2            x


        8                       (1−2 x ) y 4− y                                       1                                      y (0)=1
                           y '=                                               y= 3
                                      3                                           √−1−2 x +2 e x

                                                                          7

---

<!-- Page 8 -->

García, Lanzillotta, Troncoso                                   Métodos Multipaso para Resolución de EDO

       9                   cos(3 x )−4 sin(3 x)                          4 sin(3 x)           y (0)=0
                  y '=12                                         y=
                                    ex                                       ex
      10                                2     6 x2
                                                                             2
                                                         y=10 sin( x )+ln(2 x +1)
                                                                                          3
                                                                                              y (0)=0
                   y ' =20 x cos( x )+         3
                                            2 x +1
      11                     y 2 ln( x)−2 y                                  4                y (1)=1
                      y'=                                      y=
                                     x                              2 ln( x )+ 3 x 2 +1
      12            y '= y cos ( x)+sin (2 x )             y=e sin(x)−2sin ( x)−2             y (0)=−1


      13                           2                y                      1                  y (1)=1
                     y ' =−2 y ln( x)−                           y=
                                                    x                 x ln (x)+1 2



      14                                    −
                                                x
                                                                     −
                                                                         x
                                                                                              y (0)=5
                       y ' =−20 y +7 e 2                        14 e +181 e−20 x
                                                                         2

                                                                     39
                                   −x
      15                   y '=e −3 y                                e−x +e−3 x               y (0)=1
                                                                         2

                            y ' =x √3 y
                                                                         √
      16                                                                     ( x 2 +2)3       y (1)=1
                                                                  y=
                                                                                 27
      17                           *                        x
                                                            2
                                                                                     3x
                                                                                     10
                                                                                              y (0)=1
                                                        y=e cos(10 x )−e sin(7 x )


                               x                                      3x
              x                               3x
              2           e 2 cos(10 x )                    3 e 10 sin(7 x )
* y ' =−10 e sin( 10 x )+                −7 e 10 cos( 7 x)−
                                2                                  10




                                                           8

---

<!-- Page 9 -->

García, Lanzillotta, Troncoso                      Métodos Multipaso para Resolución de EDO




               Gráfico 1: Ecuación diferencial 1 – Errores máximos en función de h




               Gráfico 2: Ecuación diferencial 2 – Errores máximos en función de h

                                               9

---

<!-- Page 10 -->

García, Lanzillotta, Troncoso                       Métodos Multipaso para Resolución de EDO




               Gráfico 3: Ecuación diferencial 3 – Errores máximos en función de h




               Gráfico 4: Ecuación diferencial 4 – Errores máximos en función de h

                                               10

---

<!-- Page 11 -->

García, Lanzillotta, Troncoso                       Métodos Multipaso para Resolución de EDO




               Gráfico 5: Ecuación diferencial 5 – Errores máximos en función de h




               Gráfico 6: Ecuación diferencial 6 – Errores máximos en función de h

                                               11

---

<!-- Page 12 -->

García, Lanzillotta, Troncoso                       Métodos Multipaso para Resolución de EDO




               Gráfico 7: Ecuación diferencial 7 – Errores máximos en función de h




               Gráfico 8: Ecuación diferencial 8 – Errores máximos en función de h

                                               12

---

<!-- Page 13 -->

García, Lanzillotta, Troncoso                       Métodos Multipaso para Resolución de EDO




               Gráfico 9: Ecuación diferencial 9 – Errores máximos en función de h




              Gráfico 10: Ecuación diferencial 10 – Errores máximos en función de h

                                               13

---

<!-- Page 14 -->

García, Lanzillotta, Troncoso                       Métodos Multipaso para Resolución de EDO




              Gráfico 11: Ecuación diferencial 11 – Errores máximos en función de h




              Gráfico 12: Ecuación diferencial 12 – Errores máximos en función de h

                                               14

---

<!-- Page 15 -->

García, Lanzillotta, Troncoso                       Métodos Multipaso para Resolución de EDO




              Gráfico 13: Ecuación diferencial 13 – Errores máximos en función de h




              Gráfico 14: Ecuación diferencial 14 – Errores máximos en función de h

                                               15

---

<!-- Page 16 -->

García, Lanzillotta, Troncoso                       Métodos Multipaso para Resolución de EDO




              Gráfico 15: Ecuación diferencial 15 – Errores máximos en función de h




              Gráfico 16: Ecuación diferencial 16 – Errores máximos en función de h

                                               16

---

<!-- Page 17 -->

García, Lanzillotta, Troncoso                       Métodos Multipaso para Resolución de EDO




              Gráfico 17: Ecuación diferencial 17 – Errores máximos en función de h




                Gráfico 18: Ecuación diferencial 7 – Adams–Bashforth con h=0.05

                                               17

---

<!-- Page 18 -->

García, Lanzillotta, Troncoso                      Métodos Multipaso para Resolución de EDO




                Gráfico 19: Ecuación diferencial 7 – Adams–Bashforth con h=0.1




                Gráfico 20: Ecuación diferencial 10 – Adams–Bashforth con h=0.1

                                              18

---

<!-- Page 19 -->

García, Lanzillotta, Troncoso                      Métodos Multipaso para Resolución de EDO




               Gráfico 21: Ecuación diferencial 14 – Adams–Bashforth con h=0.01




                Gráfico 22: Ecuación diferencial 15 – Adams–Bashforth con h=0.1

                                              19

---

<!-- Page 20 -->

García, Lanzillotta, Troncoso                      Métodos Multipaso para Resolución de EDO




                 Gráfico 23: Ecuación diferencial 14 – Adams–Moulton con h=0.1




                                              20
