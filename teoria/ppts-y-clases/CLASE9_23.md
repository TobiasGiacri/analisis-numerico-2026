<!-- Source: CLASE9_23.pdf -->

<!-- Page 1 -->

Análisis Numérico
     para Ingeniería
               “La Educación es el pasaporte hacia
               el futuro, el mañana pertenece a
Clase Nro. 9   aquellos que se preparan para él,
               en el día de hoy !!!”

                                   Malcom X

---

<!-- Page 2 -->

Aproximación de Funciones
    Temas a tratar:
             Funciones Aproximantes.
             Criterios de Aproximación.
             Aproximación por Interpolación.
             Error en la Interpolación.
             Polinomios de Lagrange.
             Polinomios de Newton.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   2

---

<!-- Page 3 -->

Problema a resolver
Dada una función discreta (puntos dato), se desea
obtener una función contínua que aproxime a la
primera, de acuerdo a un cierto criterio de
aproximación.



                                                        CRITERIO DE
                                                      INTERPOLACIÓN




 Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2023   3

---

<!-- Page 4 -->

Interrogantes

             CON QUÉ APROXIMO ?
                  Elección de la función aproximante.


             CÓMO APROXIMO ?
                  Elección del criterio de aproximación.


             DÓNDE APROXIMO ?
                  Elección del intervalo de aproximación.

Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2023   4

---

<!-- Page 5 -->

Funciones Aproximantes

             Funciones Polinómicas

             Funciones trigonométricas (Series de Fourier)

             Funciones exponenciales

             Funciones Racionales

             Funciones definidas por partes

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   5

---

<!-- Page 6 -->

Funciones Polinómicas
                       n
       p ( x) =∑ ai⋅x = a 0 + a1⋅x + a2⋅x + ⋯ + a n−1⋅x
                                   i                             2             n−1             n
                                                                                     + a n⋅x
                     i=0




Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2023                       6

---

<!-- Page 7 -->

Funciones Trigonométricas
                                      n
                             p( x) =∑ ai⋅cos(i⋅x) + bi⋅sin(i⋅x)
                                     i=0




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   7

---

<!-- Page 8 -->

Funciones Exponenciales
                                                    n
                                      p( x) =∑ ai⋅e
                                                             (bi⋅x)

                                                  i=0




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   8

---

<!-- Page 9 -->

Funciones Racionales
                                                      n

                                                     ∑ ai⋅x     i

                                                     i=0
                                       p( x) =        n

                                                     ∑ b j⋅x j
                                                     i=0




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   9

---

<!-- Page 10 -->

Funciones definidas por partes

                                    {                                      }
                                     f 1 ( x) = −1−x ∀ x<0
                            p ( x) = f 2 ( x) = 3 x−1 ∀ 0⩽x <1
                                     f 3 ( x) = −1−x ∀ x⩾1




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023       10

---

<!-- Page 11 -->

Criterios de Aproximación
      La base del problema de aproximación es el criterio
      utilizado para determinar las constantes de la función
      aproximante.

         Algunos de los criterios de
         aproximación son:
               Aproximación por Interpolación.
               Aproximación por Splines Cúbicos.
               Aproximación por Mínimos Cuadrados.
               Aproximación por Error Mínimo (MiniMax).
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   11

---

<!-- Page 12 -->

Aproximación por Taylor
    Esta aproximación encuentra un polinomio de grado
    n que ”aproxima bien” a f(x) alrededor del punto x0.

   ”Aproximar bien” significa que pn(x) coincide con f(x) en
   el punto x0 y esto también se cumple para sus k derivadas.



                     p x 0 =f  x 0 

                        k           k 
                     p  x 0 =f  x 0 
                        n                              para k=1, 2, 3,...

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023    12

---

<!-- Page 13 -->

Aproximación por Taylor
   Expresando el desarrollo de Taylor de f(x) alrededor del
   punto x0, tenemos :

                                                                           2    (n)          n
                                            f ' ' (x 0 )⋅( x−x 0 )     f ( x 0 )⋅( x−x 0 )
     p(x)=f ( x 0 )+ f ' ( x 0 )⋅( x−x 0 )+                        +⋯+
                                                        2!                      n!



   Cuyo término de error es :
                                                         n1                    n1
                                                     f            x⋅ x−x 0 
                   p x−f  x=R n  x=
                                                                   n1!
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023                     13

---

<!-- Page 14 -->

Problema a resolver
Se tiene un conjunto de 4 puntos pertenecientes a una
función f(x) desconocida.

                           i            x              f(x)                p(x)
                           0            -4,00           -7,38               -7,38
                           1            -2,00            0,52                0,52
                           2             0,00            2,00                2,00
                           3             2,00           14,52               14,52


Se desea obtener un polinomio p(x) que pase por todos
los puntos dato.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023            14

---

<!-- Page 15 -->

Polinomio Interpolante




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   15

---

<!-- Page 16 -->

Interpolación Polinómica



                         POLINOMIO DE
                         COLOCACIÓN




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   16

---

<!-- Page 17 -->

Problema a resolver
 Se tiene un conjunto de 5 puntos pertenecientes a una
 función f(x) desconocida.

                            i            x               f(x)              p(x)
                            0            -5,00            25,92             25,92
                            1            -3,00            -5,36             -5,36
                            2            -1,00             2,58              2,58
                            3             1,00             3,59              3,59
                            4             2,00            14,52             14,52

 Se desea obtener un polinomio p(x) que pase por todos
 los puntos dato.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023            17

---

<!-- Page 18 -->

Interpolación Polinómica




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   18

---

<!-- Page 19 -->

Polinomios Aproximantes
     Para calcular los polinomios interpolantes vistos
     anteriormente, se ha utilizado el siguiente criterio
     de aproximación:


                        f ( x i )= p n ( x i )      para i=0,1, 2,3, ... , n


    Es decir, dados n+1 puntos, debemos hacer
    coincidir los valores del polinomio aproximante pn(x)
    con la función aproximada f(x), en cada punto xi .
Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2023      19

---

<!-- Page 20 -->

Método de los coeficientes indeterminados

    Se tiene un conjunto de 4 puntos pertenecientes a una
    función f(x) desconocida.


                                   i            x               f(x)           p(x)
                                   0            -4,00            -7.38          -7.38
                                   1            -2,00             0.52           0.52
                                   2             0,00             2,00           2,00
                                   3             2,00            14,52          14,52

     Se desea calcular los coeficientes del polinomio p(x)
     que pase por todos los puntos dato.
Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2023            20

---

<!-- Page 21 -->

Método de los coeficientes indeterminados
 Para calcular los coeficientes del polinomio aproximante :

                                                                2          n
                   pn  x = a0a1⋅xa2⋅x ⋯a n⋅x

  Podemos plantear las siguientes ecuaciones:




    [                                                                  ][ ] [ ]
        1.00           −4.00          16.00             −64.00 a 0   −7.38
        1.00           −2.00           4.00              −8.00 a1     0.52
                                                              ⋅    =
        1.00            0.00           0.00               0.00 a2     2.00
        1.00            2.00           4.00               8.00 a3    14.52

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023       21

---

<!-- Page 22 -->

Polinomios Aproximantes
Resolviendo el sistema obtenemos los valores de
los coeficientes :

          a0=2; a1 =2.045 ; a2=1.38 ; a3=0.36375


Por lo que el polinomio aproximante queda de la
forma :

                                                3                 2
           p3  x = 0.36375⋅x 1.38⋅x 2.045⋅x2

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   22

---

<!-- Page 23 -->

Interpolación Polinómica




                      p3 x  = 0.36375⋅x 31.38⋅x 2 2.045⋅x2




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   23

---

<!-- Page 24 -->

Unicidad del Polinomio Interpolante
  Dados n+1 puntos de la función f(x), el polinomio
  interpolante que pasa por todos ellos es único:

     Demostración por el absurdo:

     1) Supongamos que existan dos polinomios interpolantes
     pn(x) y qn(x) que pasan por los n+1 puntos de f(x).

     2) Entonces creamos un polinomio dn(x) = pn(x) – qn(x)

     3) Dado que dn(x) proviene de la diferencia de dos
     polinomios de grado n, el grado del mismo será menor o
     igual a n.

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   24

---

<!-- Page 25 -->

Unicidad del Polinomio Interpolante
 Dados n+1 puntos de la función f(x), el polinomio
 interpolante que pasa por todos ellos es único:

   Continuación de la Demostración por el absurdo:

   4) Las raíces de dn(x) coinciden con las abscisas de los
   puntos dato, en cuyo caso, dn(x) debería tener n+1 raíces.

   Por lo tanto, es imposible que siendo dn(x) un polinomio
   de grado n, el mismo posea n+1 raíces.

   A menos que se trate del polinomio nulo, en cuyo caso se
   cumplirá que pn(x) = qn(x).

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   25

---

<!-- Page 26 -->

Polinomio de Lagrange
 Sea el polinomio :
                                                                            n
       A  x =  x−x 0 ⋅ x−x 1 ⋯ x−x n  =∏  x−x i 
                                                                           i=0



  Por lo tanto todos los xi serán ceros de dicho polinomio.
  Además podemos definir otro polinomio Ak, en el cuál
  todos los xi serán ceros de dicho polinomio, menos xk :

                                                                                  n
 A k  x  =  x− x 0 ⋅x−x 1 ⋯ x−x k −1 ⋅ x− x k1 ⋯x−x n  =∏  x− xi 
                                                                                 i=0
                                                                                 i≠k

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023               26

---

<!-- Page 27 -->

Método de Lagrange
    Por lo tanto, definimos a los coeficientes Lk(x) del
    polinomio de LAGRANGE como:

                     A k ( x)      ( x−x 0 )⋅( x− x 1 )⋯( x−x k−1 )⋅( x− x k +1 )⋯( x−x n )
     Lk ( x) =                =
                     Ak ( xk)   ( x k − x 0 )⋅( x k −x 1 )⋯( x k − x k −1 )⋅( x k − x k +1 )⋯( x k −x n )



    Donde los coeficientes Lk(x) del polinomio de LAGRANGE
    sólo dependen de los nodos y toman los siguientes valores :



                                                       {
                                      L k  x i  = 0 i≠k
                                                    1 i=k

Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2023                                  27

---

<!-- Page 28 -->

Método de Lagrange
    Por lo tanto el polinomio de LAGRANGE nos
    queda como :


                                                                        [          ]
                                   n                                n          n
                                                           x−x i 
              p n  x  = ∑ L k  x⋅f  x k  = ∑ ∏                  ⋅y k
                          k=0                    k=0 i=0  x k −x i 
                                                                            i≠k




    Donde se cumple la condición :

                                       f  xi  = pn  xi  = yi

Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2023           28

---

<!-- Page 29 -->

Ejemplo de Aplicación

                                                                   i       x       f(x)     p(x)
   Dado este conjunto de puntos,                                   0       -4,00    -7,38    -7,38
   se desea calcular el polinomio                                  1       -2,00     0,52     0,52
   de interpolación de LAGRANGE                                    2        0,00     2,00     2,00
                                                                   3        2,00    14,52    14,52



                   ( x +2)( x−0)( x−2)              ( x +4)( x−0)( x−2)
     pn ( x)=                          ⋅(−7.38) +                       ⋅(0.52) +
                 (−4 +2)(−4−0)(−4−2)              (−2+4)(−2−0)(−2−2)

                  ( x+4 )( x+2)( x−2)          ( x+4)( x+2)( x−0)
             +                       ⋅(2.00) +                   ⋅(14.52) =
                  (0+4)(0+2)(0−2)              (2+4)(2+2)(2−0)

             = 0.36375 x 3 +1.38 x 2 +2.045 x +2


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023                       29

---

<!-- Page 30 -->

Método de Lagrange
    Para nodos equiespaciados, la expresión anterior
    puede simplificarse, reemplazando x = x0 + sh :


                       n                                  n            n+k         n
                                            (−1)
      pn (s)= ∑ Lk (x 0 +s⋅h)⋅f (x k )= ∑
              k=0                       k=0   n!                             ()
                                                                             n ⋅ (s−i)⋅y =
                                                                                ∏
                                                                             k i=0
                                                                                  i≠k
                                                                                        k




     =
       (−1)n
            ⋅s⋅(s−1)⋯(s−n) ∑
                            n  (−1) ⋅ n
                                      k
                                        ⋅y k
                                                              k
                                                                  ()
        n!                 k=0  (s−k )


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023                     30

---

<!-- Page 31 -->

Error en la Interpolación
           A continuación, vamos a demostrar que la
           expresión del error de interpolación en
           cualquier valor x es :

                                                                           n1
                                                    f  
           E  x  =  x−x 0 ⋅ x−x 1 ⋯ x−x n ⋅
                                                    n1!


       Pues, como se sabe, el error es nulo en cada uno
       de los nodos, pues pn(xi ) coincide con f(xi ).
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023           31

---

<!-- Page 32 -->

Error en la Interpolación
       TEOREMA

       Si x0, x1, …, xn, son distintos en el intervalo [a, b] y
       si f ∈ Cn+1 [a, b], entonces, para cada x en [a, b]
       existe un número ξ (x) en (a, b) tal que verifica :


                                           n1
                              f  
            f  x = P  x         ⋅ x−x 0 ⋅ x−x 1 ⋯ x−x n 
                              n1!

                                                        Error de Interpolación
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023         32

---

<!-- Page 33 -->

Error en la Interpolación
 DEMOSTRACIÓN

 Vemos que si x=xk, para k = 0, 1, …, n entonces f(xk)=P(xk)
 y eligiendo ξ (xk) arbitrariamente en (a, b), se satisface la
 ecuación anterior.
 Ahora bien, si x≠xk para cualquier k = 0, 1, …, n definiremos
 la función g( t ) en [a, b] de la siguiente forma :

                                      (t −x 0 )⋅(t−x 1 )⋯(t−x n )
    g(t )=f (t )−P(t)−[ f (x)−P( x)]⋅
                                     ( x−x 0 )⋅(x−x 1 )⋯( x−x n )

 Utilizaremos esta función para demostrar la expresión del error
 de interpolación.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   33

---

<!-- Page 34 -->

Error en la Interpolación
                                                                           n
                                                         t−x i 
           g t  = f t −P t −[ f  x −P  x ]⋅∏
                                                     i=0  x−x i 



Como f ∈ Cn+1 [a, b], P ∈ C∞ [a, b], y x≠xk , para cualquier k
se establece que g ∈ Cn+1. Por lo tanto, para t=xk se verifica
que :

                                                                               n
                                                            x k −x i 
       g  x k  = f  x k −P  x k −[f  x−P  x]⋅∏                =
                                                       i=0  x−x i 
       = 0−[ f  x −P  x ]⋅0 = 0

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023           34

---

<!-- Page 35 -->

Error en la Interpolación
                                                                               n
                                                         t−x i 
           g t  = f t −P t −[ f  x −P  x ]⋅∏
                                                     i=0  x−x i 



        Además, también se verifica que :
                                                                           n
                                                    x−x i 
       g  x  = f  x−P x−[f  x −P x ]⋅∏             =
                                               i=0  x−x i 


      = f  x −P  x −[ f  x −P  x ] = 0

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023           35

---

<!-- Page 36 -->

Teorema de ROLLE
    Establece que si se cumple que :
     f es una función contínua en un intervalo [a, b]
     f es derivable en un intervalo (a, b)
     f(a) = f(b)


    Entonces:
    Existe al menos un valor c perteneciente al
  intervalo (a, b) tal que f ' (c) = 0.

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   36

---

<!-- Page 37 -->

Error en la Interpolación
 Por lo tanto g ∈ Cn+1 [a, b], y g se anula en los
 n+2 números distintos x, x0, x1, …, xn. Por el
 teorema de ROLLE generalizado existe ξ ≡ ξ (x) en
 (a, b) tal que g(n+1)(ξ )=0. Evaluando g(n+1)(ξ ) da :


                  (n+1)
    0 = g                 (ξ) =

                                                                                    (       )
                                                                                        n
                                                               d          (t −x i )
                                                                              n+1
                                           (ξ)−[ f ( x )−P(x)]⋅ n+1 ⋅ ∏
            (n+1)                  (n+1)
    = f             (ξ)−P
                                                               dt     i=0 (x−x i ) t =ξ



Mg. Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2023                37

---

<!-- Page 38 -->

Error en la Interpolación
  Como P es un polinomio de grado n o menor , la
  derivada (n+1), es decir, P(n+1) será igual a cero.

  Además :

                                           n
                                             t − x i 
                                         ∏  x− x 
                                         i=0         i



  Esta productoria es un polinomio de grado (n+1),
  entonces :
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   38

---

<!-- Page 39 -->

Error en la Interpolación
      n
        (t−x i )   t
                     n+1

    ∏ (x−x ) = n           + (términos de menor grado en t)
                 ∏ (x−xi )
    i=0       i

                                   i=0



  Por lo que la derivada de los términos de grado
  n o menor, son iguales a cero.
                                             n
                               d   n1
                                          t−x i      n1!
                                  n1 ∏
                                     ⋅              = n
                               dt     i=0  x−x i 
                                                     ∏  x−x i        i=0

Mg. Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2023   39

---

<!-- Page 40 -->

Error en la Interpolación
                  (n+1)
    0 = g                 (ξ) =

                                                                                     (          )
                                                                                         n
                                                               d          (t −x i )
                                                                              n+1
                                           (ξ)−[ f ( x )−P(x)]⋅ n+1 ⋅ ∏
            (n+1)                  (n+1)
    = f             (ξ)−P
                                                               dt     i=0 (x−x i ) t =ξ



 Reemplazando las expresiones obtenidas anteriormente en la
 ecuación anterior, la misma se transforma en:


                           n1                                                    n1!
                0=[f                −0]−[ f  x −P  x ]⋅ n
                                                                                   ∏  x−xi 
                                                                                   i=0


Mg. Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2023                    40

---

<!-- Page 41 -->

Error en la Interpolación
 Y reordenando y despejando f(x), obtenemos finalmente la
 siguiente expresión, que representa la aproximación P(x) y
 el error de interpolación :

                                                    n1              n
                                      f  
                     f  x = P  x       ⋅∏  x−xi 
                                      n1! i=0
                                                   Error de Interpolación

La fórmula anterior es un resultado teórico muy importante,
ya que los polinomios de LAGRANGE son extensamente
utilizados para desarrollar métodos numéricos de derivación
e integración.
  Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   41

---

<!-- Page 42 -->

Comparación con el polinomio de TAYLOR
 Nótese que la forma del error para el polinomio
 de LAGRANGE es muy similar a la del polinomio
 de TAYLOR. El polinomio de TAYLOR de grado
 n alrededor de x0 concentra toda la información
 conocida en x0 y tiene un término de error de la
 forma :

                                       n1
                                   f       x          n1
                                                 ⋅ x−x 0 
                                        n1!
     Error de Interpolación del polinomio de TAYLOR
Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2023   42

---

<!-- Page 43 -->

Error en la Interpolación
   El polinomio de LAGRANGE de grado n utiliza la
   información de los diferentes valores x0, x1,..., xn,
   en vez de (x - x0 )n su fórmula de error contiene un
   producto de n+1 términos :


                                   (n+1)
                             f        (ξ( x))
    Error =                                  ⋅( x−x 0 )⋅( x−x 1 )⋯( x−x n )
                                    (n+1)!

 Error de Interpolación del polinomio de LAGRANGE
Mg. Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2023   43

---

<!-- Page 44 -->

Error en la Interpolación
  A pesar de que la fórmula del error en los polinomios de
  LAGRANGE constituye un resultado teórico importante,
  su uso práctico está restringido a aquellas funciones
  cuyas derivadas tengan cotas conocidas, como las
  funciones trigonométricas ó logarítmicas.
  Por último, para el caso de puntos equiespaciados,
  nos queda:

               s⋅(s−1)⋅(s−2)⋯(s−n) n+1 (n+1)
       Error =                    ⋅h f       (ξ)
                       (n+1)!

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   44

---

<!-- Page 45 -->

Interpolación y Extrapolación




                                   ZONA DE INTERPOLACIÓN



    ZONA DE                                                                   ZONA DE
 EXTRAPOLACIÓN                                                             EXTRAPOLACIÓN




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023             45

---

<!-- Page 46 -->

Interpolación con Diferencias Finitas
    Para puntos equiespaciados únicamente y
    utilizando diferencias ascendentes, tenemos :


      Δ f ( x)=f ( x +h)−f (x )

          2
      Δ f ( x )=Δ(Δ f ( x ))=Δ( f (x +h)−f (x )) =
      = Δ f ( x +h)−Δ f (x )=f ( x +2h)−f ( x +h)−f ( x +h)+f (x )=
      = f ( x +2h)−2⋅f ( x +h)+f (x )

          n             (n−1)
      Δ =Δ( Δ                       f ( x))

 Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2023   46

---

<!-- Page 47 -->

Tabla de Diferencias

iASC iDESC            xi           f(xi)            Δ             Δ2               Δ3    Δ4        Δ5
  0         -5       5,1      0,37798
                                                0,09054
  1         -4       5,2      0,46852                         -0,00469
                                                0,08585                      -0,00084
  2         -3       5,3      0,55437                         -0,00553                  0,00003
                                                0,08032                      -0,00081             0,00004
  3         -2       5,4      0,63469                         -0,00634                  0,00007
                                                0,07398                      -0,00074
  4         -1       5,5      0,70867                         -0,00708
                                                 0,0669
  5         0        5,6      0,77557


Mg. Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2023                        47

---

<!-- Page 48 -->

Newton con Diferencias Ascendentes
Esta expresión nos permite obtener el polinomio
interpolante    de    Newton,    con   diferencias
ascendentes. La misma puede utilizarse únicamente
si los puntos dato son equiespaciados.
                                                      x− x 0
                                   Siendo:         s=
                                                       h



                                 s⋅( s−1) 2         s⋅(s−1)⋯(s−n+1) n
       p n ( s)= y 0 + s⋅Δ y 0 +         ⋅Δ y 0 +⋯+                ⋅Δ y 0
                                     2!                    n!


Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2023   48

---

<!-- Page 49 -->

Diferencias Ascendentes

iASC iDESC            xi           f(xi)            Δ             Δ2               Δ3    Δ4        Δ5
  0         -5       5,1      0,37798
                                                0,09054
  1         -4       5,2      0,46852                         -0,00469
                                                0,08585                      -0,00084
  2         -3       5,3      0,55437                         -0,00553                  0,00003
                                                0,08032                      -0,00081             0,00004
  3         -2       5,4      0,63469                         -0,00634                  0,00007
                                                0,07398                      -0,00074
  4         -1       5,5      0,70867                         -0,00708
                                                0,0669
  5         0        5,6      0,77557



Mg. Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2023                        49

---

<!-- Page 50 -->

Newton con Diferencias Descendentes
Esta expresión nos permite obtener el polinomio
interpolante   de    Newton,     con   diferencias
descendentes. La misma puede utilizarse
únicamente si los puntos dato son equiespaciados.
                                                    x−x 0
                                   Siendo:       s=
                                                     h


                                     s⋅(s+1) 2          s⋅( s+1)⋯(s+n+1) n
  p n ( s)= y 0 + s⋅Δ y−1 +                 ⋅Δ y −2 +⋯+                 ⋅Δ y −n
                                        2!                      n!


Mg. Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2023       50

---

<!-- Page 51 -->

Diferencias Descendentes

iASC iDESC            xi           f(xi)            Δ             Δ2               Δ3    Δ4        Δ5
  0         -5       5,1      0,37798
                                                0,09054
  1         -4       5,2      0,46852                         -0,00469
                                                0,08585                      -0,00084
  2         -3       5,3      0,55437                         -0,00553                  0,00003
                                                0,08032                      -0,00081             0,00004
  3         -2       5,4      0,63469                         -0,00634                  0,00007
                                                0,07398                      -0,00074
  4         -1       5,5      0,70867                         -0,00708
                                                0,0669
  5         0        5,6      0,77557


Mg. Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2023                        51

---

<!-- Page 52 -->

Interpolación con Diferencias Divididas
Para puntos no equiespaciados se puede utilizar
diferencias divididas.

                                    f  x i1 −f  x i 
                        Df  x i =
                                         x i1−x i

                                            n−1                         n−1
                            n           D         f  x i1 −D               f  xi 
                        D f  x i =
                                                       x in−xi


 Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023                52

---

<!-- Page 53 -->

Newton con Diferencias Divididas
 Esta expresión nos permite obtener el
 polinomio     interpolante  de    Newton,    con
 diferencias divididas. La       misma    puede
 utilizarse con puntos dato equi-espaciados o no.


                                                                           2
      pn ( x)= y 0 +( x−x 0 )⋅D y 0 +( x−x 0 )⋅( x−x 1)⋅D y 0 +⋯+
                                           n
      +( x−x 0 )⋅( x−x 1)⋯( x−x n−1 )⋅D y 0



Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023       53

---

<!-- Page 54 -->

Tabla de Diferencias Divididas

              xi        f(xi)        D            D2             D3          D4        D5
             5,1      0,37798
                                   0,9054
             5,2      0,46852                  -0,2345
                                   0,8585                          -0,14
             5,3      0,55437                  -0,2765                       0,0125
                                   0,8032                        -0,135               0,03333
             5,4      0,63469                   -0,317                     0,029167
                                   0,7398                     -0,12333
             5,5      0,70867                   -0,354
                                   0,669
             5,6      0,77557



Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023                        54

---

<!-- Page 55 -->

PREGUNTAS ...




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   59
