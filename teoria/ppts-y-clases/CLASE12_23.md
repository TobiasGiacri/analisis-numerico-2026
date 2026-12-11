<!-- Source: CLASE12_23.pdf -->

<!-- Page 1 -->

Análisis Numérico
     para Ingeniería
                “Vuelve a la raíz y
                encontrarás el significado”
Clase Nro. 12
                               Sengcan

---

<!-- Page 2 -->

Solución de Ecuaciones No Lineales
       Temas a tratar:
                Método de Bisección.

                Método de Punto Fijo.

                Método de Punto Fijo Sistemático.

                Método de Newton-Raphson.

                Análisis de la Convergencia.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   2

---

<!-- Page 3 -->

Problema a resolver



                                                 Raíces




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   3

---

<!-- Page 4 -->

Ejemplos en problemas de Ingeniería
  Utilizando la ecuación de Chen, un Ingeniero Químico
  obtuvo un factor de fricción ( f ) de 0.01 para una tubería
  con rugosidad relativa ( ε ) 0.006.
  Si por la tubería circula agua con un caudal de 0.01 m 3/s.


  ¿Cuál es el diámetro de la tubería?                                         ρ⋅v s⋅D
                                                                           Re= μ



        1                    5.0452                5.8506
                                                                       [                ]
                                           1.1098
           =−4⋅log {    ε  −       ⋅log  ε        + 0.8981 }
        √f           3.7065 Re          2.8257 Re

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023                    4

---

<!-- Page 5 -->

Ejemplos en problemas de Ingeniería

       James M. Douglas desarrolló la siguiente
       función de transferencia de un sistema de
       control proporcional para un reactor
       isotérmico contínuo.
       El problema consiste en determinar las raíces de
       la función de transferencia para un rango de
       valores de Kc y calcular el valor crítico de Kc por
       encima del cual el sistema se vuelve inestable.


                              2.98⋅s2.25
                    Kc⋅                 2
                                                   = −1
                       s1.45⋅s2.85 ⋅s4.35
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   5

---

<!-- Page 6 -->

Bernard Placidus Johann Nepomuk Bolzano
   Nació el 5 de octubre de 1781 en la
   actual República Checa.
   En matemáticas, se le conoce por el
   teorema de Bolzano, así como por el
   teorema de Bolzano-Weierstrass, que
   esbozó como tema de otro trabajo en
   1817, y décadas más tarde, habría de
   desarrollar Karl Weierstrass.
   Criticó el idealismo de Hegel y Kant
   afirmando que los números, las ideas y
   las    verdades    existen de    modo
   independiente a las personas que los
   piensen.
   Falleció el 18 de diciembre de 1848 en la
   actual República Checa.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   6

---

<!-- Page 7 -->

Teorema de Bolzano
    El método de Bisección está basado en la aplicación del
    Teorema de Bolzano que establece que:



                   Dada una función f real y contínua en
                   un intervalo cerrado [a,b] con f(a) y f(b)
                   de signos contrarios. Entonces existe
                   al menos un punto c del intervalo
                   abierto (a, b) en el que se cumple que
                    f(c) = 0.


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   8

---

<!-- Page 8 -->

Esquema de Bisección

                                             Iteración 0

                                                       Iteración 1

                                                 Iteración 2

                                                    Iteración 3


                                   [               [    [    ]       ]




Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2023   9

---

<!-- Page 9 -->

Error en Bisección
   Error prospectivo

                                                      b−a
                                    ∣x−x n∣ ≤             n
                                                            = 
                                                        2

      Por lo tanto, si aplicamos el método de Bisección,
      podemos calcular la cantidad de iteraciones necesarias para
      calcular una raíz con una determinada exactitud.

                                           b−a
                                       log
                                              
                                   n ≥
                                          log 2

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   10

---

<!-- Page 10 -->

Algoritmo de Bisección

                                                Ingresar a, b, e
                                                          i=0



                                                                                  
                                                                 b− a
                                                            log
                                                                   e
                                         n = FLOOR                       0.5
                                                               log 2

           DO i = 1, n
                                                                       a b
                                                          f  a∗f          0
                 NO                                                     2                          SI


                                a b                                                        a b
                           a=                                                          b=
                                 2                                                           2
                                                                                                        SI


                                       Imprimir ”La solución es: ”, a


Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2023                                 11

---

<!-- Page 11 -->

Código de Bisección
              PROGRAM biseccion
              ! Metodo de Biseccion
              INTEGER n, i
              REAL(8) a, b, m, error

                WRITE (*,'(A20)', advance = 'no'), "Extremo Izquierdo: "
                READ *, a
                WRITE (*,'(A18)', advance = 'no'),"Extremo Derecho: "
                READ *, b
                WRITE (*,'(A8)', advance = 'no'), "Error: "
                READ *, error
              ! Calcula la cantidad máxima de iteraciones
              n = FLOOR((log(abs(b-a)/ error))/log( 2.0 ) + 0.5)

              ! Inicializa el contador de iteraciones
              i=0                                                            Sique en la
                                                                           próxima página

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023                    12

---

<!-- Page 12 -->

Código de Bisección
                      DO i = 1, n
                         WRITE(*, '(I5, 3F15.10)'), i, a, b, b-a
                      ! Calcula el punto medio del sub-intervalo
                         m = (a+b)/2.0
                      ! Determina el sub-intervalo que contiene a la raíz
                        IF (f(a)*f(m) < 0 ) THEN
                           b=m
                        ELSE
                           a=m
                        ENDIF
                      END DO

                      CONTAINS
                      ! Función no lineal
                      FUNCTION f( x )
                      REAL(8) f, x
                         f = cosh(x)*cos(x) + 1
                      END FUNCTION

                      END PROGRAM

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023    13

---

<!-- Page 13 -->

Ejemplo Numérico
Obtener el valor numérico de la
raíz de la ecuación, en el intervalo                           cos( x)⋅cosh ( x) = −1
[4, 5]




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023                14

---

<!-- Page 14 -->

Ejemplo Numérico
                                   cos x⋅cosh  x = −1

               Número de     Límite
               Iteración    Inferior Límite Superior                    Cota de Error
                    0           4            5                                  1
                    1          4,5           5                                 0,5
                    2          4,5         4,75                               0,25
                    3         4,625        4,75                              0,125
                    4        4,6875        4,75                              0,0625
                    5        4,6875     4.71875                             0,03125
                    6        4,6875     4.703125                           0,015625
                    7        4,6875    4.6953125                          0,0078125
                    8     4,69140625   4.6953125                          0,00390625
                    9    4,693359375   4.6953125                         0,001953125
                   10    4,693359375 4.694335937                       9,765625x10^-4
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023                15

---

<!-- Page 15 -->

Método de Punto Fijo
   El método de Punto Fijo consiste en llevar a una función
   f(x) = 0 a la forma x = g(x), despejando una de las x de la
   ecuación, para aplicar el siguiente esquema iterativo.


                                      x i1 = g xi 


    Este esquema iterativo convergerá hacia la solución
    deseada si la función g(x) hallada, cumple ciertas
    condiciones de convergencia, ya que en un caso práctico,
    puede existir más de un reordenamiento posible.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   16

---

<!-- Page 16 -->

Ejemplo
 Posibles reordenamientos :
                                                                g x  = sin 3x⋅x−1−1



           x1                                                             x1
   f x =     −sin 3x  = 0                                    g x  =          1
           x−1                                                            sin 3x



                                                                                    x1
No todos los reordenamientos                                               arcsin      
                                                                                    x−1
posibles son convergentes                                         g x  =
                                                                                 3
hacia la raíz buscada.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023                    17

---

<!-- Page 17 -->

Se pueden presentar 4 casos




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   18

---

<!-- Page 18 -->

Caso Nro. 1                                                 (Convergente)

                                    0 < g'(x) < 1




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023       19

---

<!-- Page 19 -->

Caso Nro. 2                                                      (Divergente)

                                        g'(x) > 1




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023        20

---

<!-- Page 20 -->

Caso Nro. 3                                                (Convergente)

                                       -1 < g'(x) < 0




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   21

---

<!-- Page 21 -->

Caso Nro. 4                                                      (Divergente)

                                       g'(x) < -1




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023        22

---

<!-- Page 22 -->

Teorema del Valor Medio
 Dada cualquier función f continua en el
 intervalo [a, b] y diferenciable en el
 intervalo abierto (a, b) entonces existe al
 menos algún punto c en el intervalo (a, b)
 tal que la tangente a la curva en c es
 paralela a la recta secante que une los
 puntos (a, f(a)) y (b, f(b)). Es decir:

           f a−f b =f ' c⋅b−a

 El teorema del valor medio de Lagrange de hecho es una generalización
 del teorema de Rolle que dice que si una función es definida y contínua
 [ a , b ], diferenciable en el intervalo abierto ( a , b ) , y toma valores
 iguales en los extremos del intervalo --en otras palabras, f ( a ) = f ( b )--
 entonces existe al menos algún punto c en el intervalo ( a , b ) tal que la
 tangente a la curva en c es horizontal, es decir, f '( c) = 0.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023     23

---

<!-- Page 23 -->

Convergencia de Punto Fijo
  Si expresamos la diferencia entre la estimación n-ésima
  y la solución exacta s, tenemos:

                                              g ( x n−1 )−g (s)
                  x n −s = g( x n−1 )−g (s) =                  ⋅( x n−1 −s)
                                                 ( x n−1−s)


  Si expresamos en como (xn – s) , por el Teorema del
  Valor Medio, nos queda :

                                    e n = g ' (ξ n−1)⋅e n−1

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023      24

---

<!-- Page 24 -->

Convergencia en Punto Fijo
   Aplicando valor absoluto a la expresión anterior, tenemos:


                                   ∣e n∣ = ∣g ' (ξn−1 )∣⋅∣e n−1∣


   Por lo tanto, para que exista convergencia se debe cumplir:



   ∣g ' ( x)∣≤L<1            ∀ x ∈ [ s−h , s+h] donde L es la constante de Lipshitz


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023          25

---

<!-- Page 25 -->

Código de Punto Fijo

            PROGRAM puntoFijo
            ! Método de Punto Fijo

            INTEGER max_iter, iter
            REAL(8) x, error, tol

              WRITE (*,'(A15)', advance = 'no'), "Valor Inicial: "
              READ *, x
              WRITE (*,'(A33)', advance = 'no'),"Cantidad máxima de iteraciones: "
              READ *, max_iter
              WRITE (*,'(A12)', advance = 'no'), "Tolerancia: "
              READ *, tol

              error = 2*tol
              iter = 0
                                                                             Sique en la
                                                                           próxima página
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023                    28

---

<!-- Page 26 -->

Código de Punto Fijo
               DO WHILE ((error >= tol) .AND. (iter <= max_iter))
                 x = g(x)
                 WRITE(*, '(I5, 2F15.10)'), iter, x, f(x)
                 error = abs(f(x))
                 iter = iter + 1
               END DO

               CONTAINS

               FUNCTION g( x )
               REAL(8) g, x
                  g = acos(-1.0 / cosh(x))
               END FUNCTION
               ! Función no lineal
               FUNCTION f( x )
               REAL(8) f, x
                  f = cosh(x)*cos(x) + 1
               END FUNCTION

               END PROGRAM
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   29

---

<!-- Page 27 -->

Resolución por Punto Fijo

          Utilizando una                           g x  = acos
                                                                            [     −1
                                                                                cosh  x   ]
       Número de Iteración                 xn               | xn- xn -1 |               | f( xn) |
                     0                     4                  -                       16,84985219
                     1               1,607423509         2,392576490                0,9049674609
                     2               1,966362937             0,36                          0,4
                     3               1,848919541        0,1174433963                0,1062857090
                     4               1,883048549        0,0341290077                      0,03
                     5               1,872732642             0,01                         0,01
                     6               1,875815430        0,0030827876                0,0029452463
                     7               1,874890993       9,244363063x10-4            8,815945671x10-4
                     8               1,875167919       2,769256114x10-4            2,642351878x10-4
                     9               1,875084937       8,298190451x10-5            7,916632768x10-5
                     10              1,875109801       2,486357384x10-5            2,372147241x10-5

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023                              30

---

<!-- Page 28 -->

Resolución por Punto Fijo
                                   g x  = acos
                                                   −1
                                                      [
                                                 cosh  x          ]
                        Intersección de x = g(x)

                                                               Recta y = x
                                                                             g(x)


                                                          f(x)



Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2023           31

---

<!-- Page 29 -->

Resolución por Punto Fijo
                                                                           Intersección de x = g(x)


            g(x)
                        Recta y = x

                                                                              Raíz de f(x)
                                                   f(x)




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023                         32

---

<!-- Page 30 -->

Convergencia hacia la raíz no buscada



                                                                        Raíz
                                                                      buscada




                                       Raíz
                                      hallada



Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023        33

---

<!-- Page 31 -->

Gráficamente
        Se puede observar que la pendiente g'(x) en la intersección x = g(x)
        tiene una pendiente menor que la de la recta y = x, que es unitaria.




                                                              g'(x)




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   34

---

<!-- Page 32 -->

Punto Fijo Sistemático
  Como no siempre es fácil obtener un reordenamiento
  adecuado que nos proporcione una g(x) con valores
  convergentes hacia la raíz buscada, se suele utilizar un
  método sistemático para calcular g(x), en lugar de despejar
  arbitrariamente una variable de la función f(x).

   El método de Punto Fijo Sistemático se basa en forzar el
   cumplimiento de la condición suficiente de convergencia
   para g(x), para ello proponemos la siguiente función g(x) .


                                    g  x = x−⋅f  x

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   35

---

<!-- Page 33 -->

Punto Fijo Sistemático
      Determinaremos el valor de λ de forma tal que se cumpla la
      condición de convergencia :

                                              ∣g'  x∣ ≤ L  1

    Por lo tanto, nos queda :

                                        0 ≤ 1−⋅f '  x ≤ L  1

    Ahora bien, dada f'(x) positiva en el intervalo [a, b], se tiene :


                                   0  f '  xmin  ∣f '  x∣  f '  xmáx

Mg. Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2023     36

---

<!-- Page 34 -->

Punto Fijo Sistemático
  Multiplicando miembro a miembro por λ, a la siguiente expresión

                                   0  f '  xmin  ∣f '  x∣  f '  xmáx


  Obtenemos :

                         0  ⋅f '  xmin  ⋅∣f '  x∣  ⋅f '  xmáx


   Por lo tanto :

        0  1−⋅f '  xmáx  1−⋅∣f '  x∣  1−⋅f '  xmin ≤ L  1

Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2023   37

---

<!-- Page 35 -->

Punto Fijo Sistemático
  Reemplazando por g'(x) en :

      0 < 1−λ⋅f ' ( x)máx < 1−λ⋅∣f ' ( x)∣ < 1−λ⋅f ' ( x)min ≤ L < 1



  Obtenemos :

        0 < 1−λ⋅f ' ( x)máx < g ' ( x ) < 1−λ⋅f ' ( x)min ≤ L < 1


  Por lo tanto para que resulte convergente, el valor de λ debe ser :

                                                         1
                                                λ=
                                                   f ' ( x)máx
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   38

---

<!-- Page 36 -->

Código de Punto Fijo Sistemático

            PROGRAM puntoFijoSistematico
            ! Método de Punto Fijo Sistematico

            INTEGER max_iter, iter
            REAL(8) x, error, tol, lambda

             WRITE (*,'(A15)', advance = 'no'), "Valor Inicial: "
             READ *, x
             WRITE (*,'(A33)', advance = 'no'),"Cantidad máxima de iteraciones: "
             READ *, max_iter
             WRITE (*,'(A12)', advance = 'no'), "Tolerancia: "
             READ *, tol

             error = 2*tol
             Iter = 0
             lambda = 1/maxDeriv(a,b)                                        Sique en la
                                                                           próxima página

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023                    39

---

<!-- Page 37 -->

Código de Punto Fijo Sistemático
               DO WHILE ((error >= tol) .AND. (iter <= max_iter))

                x = x - lambda*f(x)
                WRITE(*, '(I5, 2F15.10)'), iter, x, f(x)
                error = abs(f(x))
                iter = iter + 1
               END DO

               CONTAINS
               ! Función Derivada de f(x)
               FUNCTION df( x )
               REAL(8) df, x
                  df = (exp(x)*(cos(x)-sin(x)) - exp(-x)*(cos(x)+sin(x)))/2.0
               END FUNCTION

               ! Función no lineal
               FUNCTION f( x )
               REAL(8) f, x
                  f = cosh(x)*cos(x) + 1
               END FUNCTION
               ! Tarea para el hogar (implementar función maxDeriv)
               END PROGRAM


Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2023      40

---

<!-- Page 38 -->

Sir Isaac Newton
Nació el 4 de enero                        de     1643        en
Lincolnshire, Inglaterra.
Fue un físico, filósofo, teólogo, inventor,
alquimista y matemático inglés, autor de
los Philosophiae naturalis principia
mathematica, más conocidos como los
Principia, donde describió la ley de
gravitación universal y estableció las
bases de la mecánica clásica .
También contribuyó en otras áreas de la
matemática, desarrollando el teorema del
binomio y las fórmulas de Newton-Cotes.
Falleció el 31 de marzo de 1727 en
Kensington, Inglaterra.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   41

---

<!-- Page 39 -->

Método de Newton
     Partimos del desarrollo en Serie de Taylor de la función f(x) :

                         f  x = 0 = f  x 0 f '  x 0 ⋅ x−x 0 O h2 

     Si despejamos x, obtenemos una aproximación a la solución s

                                                   f  x0 
                                         x≈ x 0 −
                                                  f '  x0

     A esta aproximación, la podemos denominar x1

                                                    f  x0
                                         x 1 =x 0−
                                                   f '  x0 
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023        42

---

<!-- Page 40 -->

Método de Newton
     Esta aproximación, es la intersección con el eje x, de la recta
     tangente a f(x) en el punto x0.


                        f  x0                                 Gráficamente
            x 1 =x 0 −
                       f '  x0 


       Resultando el siguiente
       esquema iterativo

                         f ( x i)
           x i+1 =x i −
                        f ' ( xi)

Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2023      43

---

<!-- Page 41 -->

Condiciones de Convergencia (I)
1. Existencia de la Raíz
    Dado un cierto intervalo de trabajo [a,b], dentro del mismo
    debe cumplirse que f(a)*f(b) < 0.

2. Unicidad de la Raíz
    Dentro del intervalo de trabajo [a,b], la derivada de f(x) debe
    ser diferente de cero.

3. Concavidad.
    La gráfica de la función f(x) dentro del intervalo de trabajo
    [a,b], debe ser cóncava, hacia arriba o hacia abajo. Para ello
    debe verificarse que:
                             f ' '  x≤0 ó f ' '  x≥0 ∀ x ∈ [a, b]
Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2023   44

---

<!-- Page 42 -->

Condiciones de Convergencia (II)

4. Intersección de la Tangente a f(x), dentro de
  [a,b]
   Se debe asegurar que la tangente a la curva en el extremo del
   intervalo [a,b] en el cual f'(x) sea mínima, intersecte al eje x
   dentro del intervalo [a,b].
   De esta manera aseguramos que la sucesión de valores de xi
   se encuentren dentro del intervalo [a,b].


                                        ∣f c∣
                                                 ≤ b−a
                                       ∣f ' c∣


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   45

---

<!-- Page 43 -->

Código de Newton

            PROGRAM newton
            ! Método de Newton-Raphson

            INTEGER max_iter, iter
            REAL(8) x, error, tol

             WRITE (*,'(A15)', advance = 'no'), "Valor Inicial: "
             READ *, x
             WRITE (*,'(A33)', advance = 'no'),"Cantidad máxima de iteraciones: "
             READ *, max_iter
             WRITE (*,'(A12)', advance = 'no'), "Tolerancia: "
             READ *, tol

             error = 2*tol
             iter = 0                                                        Sique en la
                                                                           próxima página

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023                    46

---

<!-- Page 44 -->

Código de Newton
              DO WHILE ((error >= tol) .AND. (iter <= max_iter))

               x = x - f(x) / df(x)
               WRITE(*, '(I5, 2F15.10)'), iter, x, f(x)
               error = abs(f(x))
               iter = iter + 1
              END DO

              CONTAINS
              ! Función Derivada de f(x)
              FUNCTION df( x )
              REAL(8) df, x
                 df = (exp(x)*(cos(x)-sin(x)) - exp(-x)*(cos(x)+sin(x)))/2.0
              END FUNCTION

              ! Función no lineal
              FUNCTION f( x )
              REAL(8) f, x
                 f = cosh(x)*cos(x) + 1
              END FUNCTION

              END PROGRAM


Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2023     47

---

<!-- Page 45 -->

Newton - Análisis de Convergencia
 Sean x0, x1, x2, …, xn, las aproximaciones a la solución s, obtenidas en
 sucesivas iteraciones.

                                                   e n =x n −s
   Por lo tanto :
                            e n+1 = x n+1 −s
                                          f ( xn)
                                  = x n−              −s
                                          f ' ( x n)
                                                 f ( x n)
                                  = x n −s−
                                                f ' ( xn)
                                           f ( x n)       f ' ( x n )⋅e n −f ( x n )
                                  = e n−               =
                                          f ' ( xn)                f ' ( x n)
Mg. Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2023            48

---

<!-- Page 46 -->

Newton - Análisis de Convergencia
Si expandimos f(s), o sea, f(xn -en) en Serie de Taylor, obtenemos:

                                                                f ' ' (c) 2
                 f ( x n −e n ) = f ( x n ) − f ' ( x n )⋅e n +           ⋅e n
                                                                    2
                                                                f ' ' (c ) 2
                         f (s) = f ( x n ) − f ' ( x n )⋅e n +            ⋅e n
                                                                    2
                                                                f ' ' (c) 2
                             0 = f ( x n ) − f ' ( x n )⋅e n +            ⋅e n
                                                                    2

  Por lo tanto:

                                                           f ' ' (c) 2
                             f ' ( x n )⋅e n − f ( x n ) =          ⋅e n
                                                               2

Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2023       49

---

<!-- Page 47 -->

Newton - Análisis de Convergencia
  Combinando ambas expresiones:

           f ' ( x n )⋅e n −f ( x n )                                            f ' ' (c) 2
   e n+1 =                                         f ' ( x n )⋅e n − f ( x n ) =          ⋅e n
                    f ' ( xn)                                                        2




  Obtenemos:

                                            f ' ' (c ) 2
                                                      ⋅e n
                                                2
                                   e n+1 =
                                           f ' ( x n)

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023                         50

---

<!-- Page 48 -->

Newton - Análisis de Convergencia
   Si denominamos:

                                                    f ' ' (c )
                                         C =
                                                   2⋅f ' ( x n )


    Podemos afirmar que:



                                     ∣en+1∣ ≤ ∣C∣⋅∣e n ∣                   2



De donde se desprende que el método de Newton-Raphson
tiene convergencia cuadrática.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023       51

---

<!-- Page 49 -->

PREGUNTAS ...




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   52
