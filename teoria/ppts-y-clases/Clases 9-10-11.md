<!-- Source: Clases 9-10-11.pdf -->

<!-- Page 1 -->

Análisis Numérico
     para Ingeniería

Clase Nro. 9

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
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   2

---

<!-- Page 3 -->

Problema a resolver
 Dada una función discreta (puntos dato), se
 desea obtener una función contínua que
 aproxime a la primera, de acuerdo a un cierto
 criterio de aproximación.



                                         CRITERIO DE
                                       INTERPOLACIÓN




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   3

---

<!-- Page 4 -->

Interrogantes

      CON QUÉ APROXIMO ?
            Elección de la función aproximante.


      CÓMO APROXIMO ?
            Elección del criterio de aproximación.


      DÓNDE APROXIMO ?
            Elección del intervalo de aproximación.


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   4

---

<!-- Page 5 -->

Funciones Aproximantes


      Funciones Polinómicas

      Funciones trigonométricas (Series de Fourier)

      Funciones exponenciales

      Funciones Racionales

      Funciones definidas por partes


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   5

---

<!-- Page 6 -->

Funciones Polinómicas

                    n
                               i                     2                     n−1             n
     p ( x) =∑ ai⋅x = a 0 + a1⋅x + a2⋅x + ⋯ + a n−1⋅x                            + a n⋅x
                   i=0




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020                       6

---

<!-- Page 7 -->

Funciones Trigonométricas

                                    n
                       p (x) =∑ ai⋅cos(i⋅x) + bi⋅sin(i⋅x)
                                   i=0




Mg. Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2020   7

---

<!-- Page 8 -->

Funciones Exponenciales

                                            n
                                                     (bi⋅x)
                                   p( x) =∑ ai⋅e
                                           i=0




Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020   8

---

<!-- Page 9 -->

Funciones Racionales
                                               n
                                                        i
                                             ∑ ai⋅x
                                   p( x) = i=0
                                            n

                                             ∑ b j⋅x j
                                              i=0




Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020   9

---

<!-- Page 10 -->

Funciones definidas por partes

                              f 1 ( x) = −1−x ∀ x<0

                                   {
                      p( x) = f 2 ( x) = 3 x−1 ∀ 0⩽x <1
                              f 3 ( x) = −1−x ∀ x⩾1                            }


Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020       10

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
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   11

---

<!-- Page 12 -->

Aproximación por Taylor

Esta aproximación encuentra un polinomio de grado
n que ”aproxima bien” a f(x) alrededor del punto x0.


”Aproximar bien” significa que pn(x) coincide con f(x) en
el punto x0 y esto también se cumple para sus k derivadas.


                 p x 0 =f  x 0 

                   k             k 
                 p  x 0 =f  x 0 
                   n                                 para k=1, 2, 3,...


Mg. Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2020   12

---

<!-- Page 13 -->

Aproximación por Taylor
Expresando el desarrollo de Taylor de f(x) alrededor del
punto x0, tenemos :

                                                               2           (n)            n
                                         f ' ' (x 0 )⋅( x−x 0 )     f ( x 0 )⋅( x−x 0 )
 p( x)=f ( x 0 )+ f ' ( x 0 )⋅( x−x 0 )+                        +⋯+
                                                     2!                      n!



Cuyo término de error es :

                                       f n1  x⋅ x−x 0 n1
                p x−f  x=R n  x=
                                                 n1!

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020                  13

---

<!-- Page 14 -->

Problema a resolver
Se tiene un conjunto de 4 puntos pertenecientes a una
función f(x) desconocida.


                      i            x            f(x)             p(x)
                      0            -4,00         -7,38            -7,38
                      1            -2,00          0,52             0,52
                      2             0,00          2,00             2,00
                      3             2,00         14,52            14,52

Se desea obtener un polinomio p(x) que pase por todos
los puntos dato.

Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2020   14

---

<!-- Page 15 -->

Polinomio Interpolante




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   15

---

<!-- Page 16 -->

Interpolación Polinómica




                      POLINOMIO DE
                      COLOCACIÓN




Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2020   16

---

<!-- Page 17 -->

Problema a resolver
 Se tiene un conjunto de 5 puntos pertenecientes a una
 función f(x) desconocida.


                          i        x              f(x)             p(x)
                          0        -5,00           25,92            25,92
                          1        -3,00           -5,36            -5,36
                          2        -1,00            2,58             2,58
                          3         1,00            3,59             3,59
                          4         2,00           14,52            14,52

Se desea obtener un polinomio p(x) que pase por todos
los puntos dato.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020    17

---

<!-- Page 18 -->

Interpolación Polinómica




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   18

---

<!-- Page 19 -->

Polinomios Aproximantes

 Para calcular los polinomios interpolantes vistos
 anteriormente, se ha utilizado el siguiente criterio:



                 f ( x i )= p n ( x i )        para i=0,1, 2,3, ... , n


 Es decir, dados n+1 puntos, debemos hacer
 coincidir los valores del polinomio aproximante pn(x)
 con la función aproximada f(x), en cada punto xi .

Mg. Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2020   19

---

<!-- Page 20 -->

Determinación de los coeficientes
 Se tiene un conjunto de 4 puntos pertenecientes a una
 función f(x) desconocida.


                         i         x            f(x)             p(x)
                         0         -4,00         -7.38            -7.38
                         1         -2,00          0.52             0.52
                         2          0,00          2,00             2,00
                         3          2,00         14,52            14,52


  Se desea calcular los coeficientes del polinomio p(x)
  que pase por todos los puntos dato.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   20

---

<!-- Page 21 -->

Polinomios Aproximantes
Para calcular los coeficientes del polinomio aproximante :

                                                           2                n
                  pn  x = a0a1⋅xa2⋅x ⋯a n⋅x


Podemos plantear las siguientes ecuaciones:

      1.00           −4.00         16.00          −64.00 a 0

  [                                                              ][ ] [ ]
                                                               −7.38
      1.00           −2.00          4.00           −8.00 a1     0.52
                                                        ⋅    =
      1.00            0.00          0.00            0.00 a2     2.00
      1.00            2.00          4.00            8.00 a3    14.52

Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2020       21

---

<!-- Page 22 -->

Polinomios Aproximantes
Resolviendo el sistema obtenemos los valores de
los coeficientes :

          a0=2; a1=2.045 ; a2 =1.38 ; a3=0.36375


Por lo que el polinomio aproximante queda de la
forma :

          p3  x = 0.36375⋅x 3 1.38⋅x 22.045⋅x2

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   22

---

<!-- Page 23 -->

Interpolación Polinómica




                     p3 x  = 0.36375⋅x 31.38⋅x 2 2.045⋅x2




Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2020   23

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
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   24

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
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   25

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


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020               26

---

<!-- Page 27 -->

Método de Lagrange
  Por lo tanto, definimos a los coeficientes Lk(x) del
  polinomio de LAGRANGE como:

              A k ( x)      ( x−x 0 )⋅( x−x 1 )⋯( x− x k−1 )⋅( x− x k +1 )⋯( x− x n )
    Lk ( x) =          =
              Ak ( xk)   ( x k −x 0 )⋅( x k −x 1 )⋯( x k −x k −1 )⋅( x k − x k +1 )⋯( x k −x n )




Donde los coeficientes Lk(x) del polinomio de LAGRANGE
sólo dependen de los nodos y toman los siguientes valores :


                                   L k  x i  = 0 i≠k
                                                {1 i=k

Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020                   27

---

<!-- Page 28 -->

Método de Lagrange

 Por lo tanto el polinomio de LAGRANGE nos
 queda como :
                                   n                            n        n
                                                        x−x i 
           p n  x  = ∑ L k  x⋅f  x k  = ∑ ∏
                       k=0                    k=0 i=0  x k −x i   [
                                                                   ⋅y k
                                                                        i≠k
                                                                                   ]
 Donde se cumple la condición :

                                       f  xi  = pn  xi  = yi

Mg. Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2020       28

---

<!-- Page 29 -->

Ejemplo de Aplicación


                                                           i           x       f(x)     p(x)
Dado este conjunto de puntos,                              0           -4,00    -7,38    -7,38
se desea calcular el polinomio                             1           -2,00     0,52     0,52
de interpolación de LAGRANGE                               2            0,00     2,00     2,00
                                                           3            2,00    14,52    14,52




                 ( x +2)( x−0)( x−2)              ( x + 4)( x−0)( x−2)
  p n ( x)=                          ⋅(−7.38) +                        ⋅(0.52) +
               (−4 +2)(−4−0)(−4−2)              (−2+4)(−2−0)(−2−2)

                ( x+4 )( x+ 2)( x−2)          ( x+4)( x+2)( x−0)
           +                        ⋅(2.00) +                   ⋅(14.52) =
                (0+4)(0+2)(0−2)               (2+4)(2+ 2)(2−0)

           = 0.36375 x 3 +1.38 x 2 +2.045 x +2

Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2020                  29

---

<!-- Page 30 -->

Método de Lagrange

 Para nodos equiespaciados, la expresión anterior
 puede simplificarse, reemplazando x = x0 + sh :


                      n                             n           n+ k         n
                                           (−1)                        n ⋅ (s−i)⋅y =
     pn (s)= ∑ Lk (x 0 +s⋅h)⋅f (x k )= ∑
             k=0                       k=0   n!                        () ∏
                                                                       k i=0
                                                                            i≠k
                                                                                  k




                                  k n


    =
      (−1)n
           ⋅s⋅(s−1)⋯(s−n) ∑
                           n  (−1) ⋅
                                     k
                                       ⋅y k
                                                         ()
       n!                 k=0  (s−k )


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020           30

---

<!-- Page 31 -->

Error en la Interpolación

La expresión del error de Interpolación es :


                                                                           n1
                                              f  
     E  x  =  x−x 0 ⋅ x−x 1 ⋯ x−x n ⋅
                                              n1!



Como se puede apreciar, el error es nulo en cada
uno de los nodos, pues pn(xi ) coincide con f(xi ).

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020           31

---

<!-- Page 32 -->

Error en la Interpolación

TEOREMA

Si x0, x1, …, xn, son distintos en el intervalo [a, b] y
si f ∈ Cn+1 [a, b], entonces, para cada x en [a, b]
existe un número ξ (x) en (a, b) tal que:



                                   n1
                       f  
     f  x = P  x         ⋅ x−x 0 ⋅ x−x 1 ⋯ x−x n 
                       n1!


Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2020   32

---

<!-- Page 33 -->

Error en la Interpolación
DEMOSTRACIÓN

Vemos que si x=xk, para k = 0, 1, …, n entonces f(xk)=P(xk)
y eligiendo ξ (xk) arbitrariamente en (a, b), se satisface la
ecuación anterior.
Si x≠xk para cualquier k = 0, 1, …, n definimos la función
g( t ) en [a, b] mediante:



                                     (t−x 0 )⋅(t−x 1 )⋯(t −x n )
   g(t )=f (t )−P(t)−[ f (x)−P( x)]⋅
                                    ( x−x 0 )⋅(x−x 1 )⋯( x−x n )


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   33

---

<!-- Page 34 -->

Error en la Interpolación

                                                                      n
                                                       t−x i 
         g t  = f t −P t −[ f  x −P  x ]⋅∏
                                                   i=0  x−x i 




Como f ∈ Cn+1 [a, b], P ∈ C∞ [a, b], y x≠xk , para
cualquier k se sigue que g ∈ Cn+1 . Para t=xk
                                                                           n
                                                         x k −x i 
    g  x k  = f  x k −P  x k −[f  x−P  x]⋅∏                =
                                                    i=0  x−x i 
    = 0−[ f  x −P  x ]⋅0 = 0

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020       34

---

<!-- Page 35 -->

Error en la Interpolación


 Además


                                                                    n
                                                  x−x i 
     g  x  = f  x−P x−[f  x −P x ]⋅∏             =
                                             i=0  x−x i 


     = f  x −P  x −[ f  x −P  x ] = 0




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   35

---

<!-- Page 36 -->

Teorema de ROLLE

 Establece que si :
   f es una función contínua en un intervalo [a, b]
   f es derivable en un intervalo (a, b)
   f(a) = f(b)


 Entonces:
  Existe al menos un valor c perteneciente al
intervalo (a, b) tal que f ' (c) = 0.

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   36

---

<!-- Page 37 -->

Error en la Interpolación

Por lo tanto g ∈ Cn+1 [a, b], y g se anula en los
n+2 números distintos x, x0, x1, …, xn. Por el
teorema de ROLLE generalizado existe ξ ≡ ξ (x) en
                (n+1)                (n+1)
(a, b) tal que g (ξ )=0. Evaluando g (ξ ) da :


                (n+1)
  0 = g                 (ξ) =
                                                                                       n
                                                            d          (t − x i )
                                                                        n+1
  = f
          (n+1)
                  (ξ)−P
                               (n+1)
                                       (ξ)−[ f ( x )− P(x)]⋅ n+1 ⋅ ∏
                                                            dt                     (
                                                                   i=0 (x−x i ) t =ξ
                                                                                           )
Mg. Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2020               37

---

<!-- Page 38 -->

Error en Interpolación

Como P es un polinomio de grado, como máximo
n, la derivada (n+1), es decir, P(n+1) debe ser igual a
cero.

Además :
                                    n
                                       t− x i 
                                   ∏  x− x 
                                   i=0        i



Esta productoria es un polinomio de grado (n+1),
entonces :
Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2020   38

---

<!-- Page 39 -->

Error en Interpolación

     n               n+1
      (t−x i )     t
  ∏ (x−x ) n   =           + (términos de menor grado en t)
  i=0       i
                 ∏ (x−xi )         i=0




 y
                             n1         n
                          d          t−x i      n1!
                             n1 ∏
                                ⋅              = n
                          dt     i=0  x−x i 
                                                ∏  x−x i       i=0



Mg. Ing. Francisco A. Lizarralde             Facultad de Ingeniería - UNMDP - 2020   39

---

<!-- Page 40 -->

Error en Interpolación
                (n+1)
  0 = g                 (ξ) =
                                                                                       n
                                                            d          (t − x i )
                                                                        n+1
  = f
          (n+1)
                  (ξ)−P
                               (n+1)
                                       (ξ)−[ f ( x )− P(x)]⋅ n+1 ⋅ ∏
                                                            dt                     (
                                                                   i=0 (x−x i ) t =ξ
                                                                                           )
La ecuación anterior se transforma en:

                        n1                                                 n1!
             0=[f                  −0]−[ f  x −P  x ]⋅ n
                                                                          ∏  x−xi 
                                                                           i=0



Mg. Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2020               40

---

<!-- Page 41 -->

Error en Interpolación

Y resolviendo para f(x) obtenemos finalmente :


                                           n1             n
                                  f  
                 f  x = P  x       ⋅∏  x− xi 
                                  n1! i=0


La fórmula anterior es un resultado teórico muy
importante, ya que los polinomios de LAGRANGE
son extensamente utilizados para desarrollar
métodos numéricos de derivación e integración.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   41

---

<!-- Page 42 -->

Error en Interpolación
Nótese que la forma del error para el polinomio
de LAGRANGE es muy similar a la del polinomio
de TAYLOR. El polinomio de TAYLOR de grado
n alrededor de x0 concentra toda la información
conocida en x0 y tiene un término de error de la
forma :

                                       n1
                                   f        x          n1
                                                  ⋅ x−x 0 
                                        n1!


Mg. Ing. Francisco A. Lizarralde               Facultad de Ingeniería - UNMDP - 2020   42

---

<!-- Page 43 -->

Error en Interpolación

El polinomio de LAGRANGE de grado n utiliza la
información de los diferentes valores x0, x1,..., xn,
en vez de (x - x0 )n su fórmula de error contiene un
producto de n+1 términos :



                                (n+1)
                            f        (ξ( x))
   Error =                                  ⋅( x−x 0 )⋅( x−x 1 )⋯( x−x n )
                                   (n+1)!


Mg. Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2020   43

---

<!-- Page 44 -->

Error en Interpolación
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

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   44

---

<!-- Page 45 -->

Interpolación y Extrapolación




                                     ZONA DE INTERPOLACIÓN



   ZONA DE                                                                           ZONA DE
EXTRAPOLACIÓN                                                                     EXTRAPOLACIÓN




  Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2020              45

---

<!-- Page 46 -->

Interpolación con Diferencias Finitas

Para puntos equiespaciados únicamente y
utilizando diferencias ascendentes, tenemos :


   Δ f ( x)=f (x +h)−f (x )

       2
   Δ f (x )=Δ(Δ f (x ))=Δ(f (x +h)−f (x ))=
   = Δ f ( x +h)−Δ f (x )=f ( x +2h)−f ( x +h)−f ( x +h)+f (x )=
   = f ( x +2h)−2⋅f ( x +h)+f (x )

       n             (n−1)
   Δ =Δ(Δ                     f ( x))

Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2020   46

---

<!-- Page 47 -->

Tabla de Diferencias


iASC iDESC          xi         f(xi)     Δ             Δ2             Δ3         Δ4        Δ5
 0        -5       5,1      0,37798
                                       0,09054
 1        -4       5,2      0,46852                -0,00469
                                       0,08585                    -0,00084
 2        -3       5,3      0,55437                -0,00553                     0,00003
                                       0,08032                    -0,00081                0,00004
 3        -2       5,4      0,63469                -0,00634                     0,00007
                                       0,07398                    -0,00074
 4        -1       5,5      0,70867                -0,00708
                                       0,0669
 5        0        5,6      0,77557



 Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020                47

---

<!-- Page 48 -->

Newton con Diferencias Ascendentes

Esta expresión nos permite obtener el polinomio
interpolante    de    Newton,    con   diferencias
ascendentes. La misma puede utilizarse únicamente
si los puntos dato son equiespaciados.

                                                   x− x 0
                                   Siendo:      s=
                                                    h



                               s⋅( s−1) 2         s⋅(s−1)⋯(s−n+1) n
     p n ( s)= y 0 + s⋅Δ y 0 +         ⋅Δ y 0 +⋯+                ⋅Δ y 0
                                   2!                    n!


Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2020   48

---

<!-- Page 49 -->

Diferencias Ascendentes


iASC iDESC          xi         f(xi)     Δ             Δ2             Δ3         Δ4        Δ5
 0        -5       5,1       0,37798
                                       0,09054
 1        -4       5,2       0,46852               -0,00469
                                       0,08585                    -0,00084
 2        -3       5,3       0,55437               -0,00553                     0,00003
                                       0,08032                    -0,00081                0,00004
 3        -2       5,4       0,63469               -0,00634                     0,00007
                                       0,07398                    -0,00074
 4        -1       5,5       0,70867               -0,00708
                                       0,0669
 5         0       5,6       0,77557



 Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020                49

---

<!-- Page 50 -->

Newton con Diferencias Descendentes

Esta expresión nos permite obtener el polinomio
interpolante   de    Newton,     con   diferencias
descendentes. La misma puede utilizarse
únicamente si los puntos dato son equiespaciados.

                                                  x− x 0
                                   Siendo:     s=
                                                   h


                            s⋅(s+1) 2         s⋅( s+1)⋯(s+n+1) n
  p n ( s)= y 0 + s⋅Δ y−1 +        ⋅Δ y−2 +⋯+                 ⋅Δ y −n
                               2!                     n!



Mg. Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2020   50

---

<!-- Page 51 -->

Diferencias Descendentes


iASC iDESC          xi         f(xi)      Δ             Δ2            Δ3         Δ4        Δ5
 0        -5       5,1      0,37798
                                       0,09054
 1        -4       5,2      0,46852                -0,00469
                                       0,08585                     -0,00084
 2        -3       5,3      0,55437                -0,00553                     0,00003
                                       0,08032                     -0,00081               0,00004
 3        -2       5,4      0,63469                -0,00634                     0,00007
                                       0,07398                     -0,00074
 4        -1       5,5      0,70867                -0,00708
                                       0,0669
 5        0        5,6      0,77557



Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2020                51

---

<!-- Page 52 -->

Interpolación con Diferencias Divididas

  Para puntos no equiespaciados se puede
  utilizar diferencias divididas.


                                f  x i1 −f  x i 
                    Df  x i =
                                     x i1−x i

                                       n−1                      n−1
                        n          D         f  x i1 −D            f  xi 
                    D f  x i =
                                                  x in− xi


Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2020       52

---

<!-- Page 53 -->

Newton con Diferencias Finitas

     Esta expresión nos permite obtener el
     polinomio interpolante de Newton, con
     diferencias divididas. La misma puede
     utilizarse con puntos dato equi-espaciados
     o no.


                                                                           2
     pn ( x)= y 0 +( x−x 0 )⋅D y 0 +( x−x 0 )⋅( x−x 1)⋅D y 0 +⋯+
                                          n
     +( x−x 0 )⋅( x−x 1)⋯( x−x n−1 )⋅D y 0


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020       53

---

<!-- Page 54 -->

Tabla de Diferencias Divididas


         xi         f(xi)            D            D2             D3            D4        D5
        5,1      0,37798
                                   0,9054
        5,2      0,46852                       -0,2345
                                   0,8585                          -0,14
        5,3      0,55437                       -0,2765                         0,0125
                                   0,8032                        -0,135                 0,03333
        5,4      0,63469                        -0,317                     0,029167
                                   0,7398                    -0,12333
        5,5      0,70867                        -0,354
                                   0,669
        5,6      0,77557




Mg. Ing. Francisco A. Lizarralde            Facultad de Ingeniería - UNMDP - 2020                 54

---

<!-- Page 55 -->

PREGUNTAS ...




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   59

---

<!-- Page 56 -->

Análisis Numérico
     para Ingeniería

Clase Nro. 10

---

<!-- Page 57 -->

Aproximación de Funciones

Temas a tratar:

    Interpolación por Splines Cúbicos.
    Aproximación por Mínimos Cuadrados.
    Criterios de elección:
      Tipo de Aproximación
      Polinomio resultante
    Ventajas y desventajas de los métodos.

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   2

---

<!-- Page 58 -->

Aproximación por Splines Cúbicos




                                                            SPLINES

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   3

---

<!-- Page 59 -->

Interpolación por Splines Cúbicos
Dada una función f definida en [a, b] y un conjunto de números, llamados
nodos, a = x0 < x1 < x2 < … < xn = b , un polinomio interpolante cúbico
spline S, para f, es una función que satisface las siguientes condiciones:


   a) S es un polinomio cúbico denotado Sj en el sub-
     intervalo [xj , xj+1 ], para cada j=0, 1,..., n-1.
   b) S(xj) = f(xj), para cada j=0, 1,..., n.
   c) Sj+1(xj+1) = Sj(xj+1), para cada j=0, 1,..., n-2.
   d) S'j+1(xj+1) = S'j(xj+1), para cada j=0, 1,..., n-2.
   e) S''j+1(xj+1) = S''j(xj+1), para cada j=0, 1,..., n-2.

 Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   4

---

<!-- Page 60 -->

Interpolación por Splines Cúbicos
 Además dicha función debe satisfacer alguna de las
 siguientes condiciones de frontera:



        i. FRONTERA LIBRE
                  S''(x0) = S''(xn) = 0

        ii. FRONTERA SUJETA
                    S'(x0) = f '(x0) y S'(xn) = f '(xn)


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   5

---

<!-- Page 61 -->

Polinomio de Spline Cúbico
La forma general de un polinomio de Spline Cúbico es:

                                                                       2        3
       S j  x=a jb j⋅ x−x j c j⋅ x−x j  d j⋅ x−x j 



Aplicando la condición S(xj) = f(xj), es evidente que:


                                   S j  x j = a j = f  x j


Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2020       6

---

<!-- Page 62 -->

Interpolación por Splines Cúbicos

                                   S j  x j = f  x j = a j
                                                                      Sj+1



                                        Sj



aj = f(xj)
                                   xj                     xj+1
Mg. Ing. Francisco A. Lizarralde             Facultad de Ingeniería - UNMDP - 2020   7

---

<!-- Page 63 -->

Polinomio de Spline Cúbico
Luego, aplicando la condición Sj(xj+1) = Sj+1(xj+1), se
tiene que:

  a j+1 =S j (x j+1 )=S j+1 ( x j +1) =
                                                    2                   3
        = a j +b j⋅( x j +1−x j )+c j⋅( x j +1−x j ) +d j⋅( x j+1− x j )


Como utilizaremos frecuentemente (xj+1 - xj ), adoptaremos la
siguiente notación para simplificar:

                                    h j = x j1−x j 

 Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2020   8

---

<!-- Page 64 -->

Polinomio de Spline Cúbico

                                         h j= x j1−x j 
                                                                        Sj+1

        aj+1

                                    Sj


                                           hj

                               xj                     xj+1
Mg. Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2020   9

---

<!-- Page 65 -->

Polinomio de Spline Cúbico
Siendo an = f(xn), entonces para j=0, 1, 2,…, n-1:

  a j+1 =S j (x j+1 )=S j+1 ( x j +1) =
                                                    2                   3
        = a j +b j⋅( x j +1−x j )+c j⋅( x j +1−x j ) +d j⋅( x j+1− x j )


  Y reemplazando, nos queda de la siguiente forma:

                           a j1 =S j  x j1 =S j1  x j1  =
                                 = a j b j⋅h j c j⋅h2j d j⋅h3j

Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2020   10

---

<!-- Page 66 -->

Polinomio de Spline Cúbico
Derivando el polinomio de Splines, obtenemos:

                                                                                2
             S ' j ( x) =b j +2⋅c j⋅( x−x j )+3⋅d j⋅( x−x j )



Lo cual implica :


                                   S ' j ( x j ) =b j              para j = 0, 1, 2, …, n-1


Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020           11

---

<!-- Page 67 -->

Polinomio de Spline Cúbico

                                   S ' j  x j1 =S ' j1  x j1 


                                                                            Sj+1
        aj+1


                                           Sj

                                            hj

                               xj                      xj+1
Mg. Ing. Francisco A. Lizarralde            Facultad de Ingeniería - UNMDP - 2020   12

---

<!-- Page 68 -->

Polinomio de Spline Cúbico
Luego, aplicando la condición S'j+1(xj+1) = S'j(xj+1), se
tiene que:

          b j1 =S ' j  x j1 =S ' j1  x j1  =
                                                              2
                = b j 2⋅c j⋅ x j1−x j 3⋅d j⋅ x j1−x j 

 Es decir:

                           b j+ 1 =S ' j ( x j+ 1 )=S ' j+ 1 ( x j+ 1) =
                                                                  2
                                  = b j + 2⋅c j⋅h j + 3⋅d j⋅h j

Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020   13

---

<!-- Page 69 -->

Polinomio de Spline Cúbico
Derivando nuevamente la expresión S'j(x), obtenemos:


                         S ' ' j ( x) =2⋅c j +6⋅d j⋅( x−x j )



Por lo tanto:

                                        S ' ' j ( x j)
                                   cj =
                                              2


Mg. Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2020   14

---

<!-- Page 70 -->

Polinomio de Spline Cúbico
Por lo tanto, si:


                  S j ' ' ( x j +1 ) =2⋅c j +6⋅d j⋅( x j+1−x j )



Y como S''j+1(xj+1) = 2.cj+1 = S''j(xj+1) , nos queda:


                        c j+ 1 =c j + 3⋅d j⋅h j               para j = 0, 1, 2, …, n-1


Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2020          15

---

<!-- Page 71 -->

Polinomio de Spline Cúbico
Ahora despejando dj de la ecuación anterior,

                                   c j1 =c j 3⋅d j⋅h j


Nos queda:

                                         c j+ 1−c j
                                    dj =
                                            3⋅h j

                                                                    para j = 0, 1, 2, …, n-1
Mg. Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2020           16

---

<!-- Page 72 -->

Polinomio de Spline Cúbico
Y reemplazando dj en aj+1 tenemos:


                     a j1 =S j  x j1 =S j1  x j1  =
                                                 2         3
                           = a j b j⋅h j c j⋅h j d j⋅h j


Por lo tanto :
                                                                            2
                                           2⋅c jc j1 ⋅h                 j
                      a j1=a j b j⋅h j 
                                                  3

                                                            para j = 0, 1, 2, …, n-1
Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2020         17

---

<!-- Page 73 -->

Polinomio de Spline Cúbico
Y reemplazando dj en bj+1 tenemos:


                   b j1 =S ' j  x j1 =S ' j1  x j1  =
                                                           2
                         = b j⋅h j 2⋅c j⋅h j 3⋅d j⋅h j


Por lo tanto :

                              b j1=b j h j⋅c j c j1

                                                              para j = 0, 1, 2, …, n-1
Mg. Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2020         18

---

<!-- Page 74 -->

Polinomio de Spline Cúbico
Por último, a partir de la ecuación de aj+1 obtenemos :


                                                                            2
                                             2⋅c jc j1 ⋅h               j
                        a j1=a j b j⋅h j 
                                                    3


Y despejando bj , obtenemos:

                       (a j+ 1−a j )   (2⋅c j + c j+ 1 )⋅h j
                  bj =               −
                            hj                 3

Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2020       19

---

<!-- Page 75 -->

Polinomio de Spline Cúbico
Y a partir de la ecuación de bj anteriormente obtenida:


                       a j1−a j    2⋅c j c j1 ⋅h j
                  bj =              −
                            hj                3


Si disminuimos en 1, el índice de bj, nos queda:

                      a j−a j−1    2⋅c j−1c j ⋅h j−1
              b j−1 =              −
                          h j−1              3

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   20

---

<!-- Page 76 -->

Polinomio de Spline Cúbico
 Realizamos la misma disminución en la siguiente
 expresión:

                                    b j1=b j h j⋅c j c j1




  Con lo que obtenemos:


                                   b j =b j−1h j−1⋅c j−1 c j 

Mg. Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2020   21

---

<!-- Page 77 -->

Polinomio de Spline Cúbico
Y reemplazando en :


                    a j−a j−1    2⋅c j−1c j ⋅h j−1
            b j−1 =              −
                        h j−1              3


Arribamos al siguiente sistema de ecuaciones lineales:

                                               3⋅(a j +1−a j ) 3⋅(a j −a j−1 )
h j−1⋅c j−1 +2⋅(h j−1 +h j )⋅c j +h j⋅c j +1 =                −
                                                     hj            h j−1


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020    22

---

<!-- Page 78 -->

Polinomio de Spline Cúbico
El sistema planteado posee       n ecuaciones        y    n+1
incógnitas, por lo tanto, es preciso utilizar las condiciones
de frontera. Por ejemplo, para el caso de frontera libre o
SPLINE CÚBICO NATURAL, tenemos :

                                    S ' '  x 0 = S ' '  x n = 0


          S ' '  xn
     cn =             = 0                    porque S ' '  x n =0
               2

     S ' '  x 0  = 2⋅c 0 6⋅ x 0 −x 0  = 0                       por lo tanto c 0 =0

 Mg. Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2020           23

---

<!-- Page 79 -->

Coeficientes de Spline Cúbico

De esta forma, queda conformada una matriz tri-diagonal :



      1      0          0      0                  0


  A =
      0
      ⋮
      0
      0
            ⋮
             [
      h0 2h0 h1 
            h1

             0
             0
                       h1

                       ⋮
                       
                       
                               0
                    2h1h2  h2
                               ⋱
                                        
                                        
                                        ⋮
                                                   0
                                                   0
                                                   ⋮
                              hn−2 2hn−2hn−1  h n−1
                               0        0          1
                                                                           ]
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   24

---

<!-- Page 80 -->

Coeficientes de Spline Cúbico
 Y su correspondiente vector de términos independientes :


                                                      0




                                   [                                           ]
                                   3 a2−a1  3 a1−a0 
                                              −
                                       h1          h0
                           b =                ⋮
                                              ⋮
                               3 a n−a n−1  3 an−1−an−2 
                                             −
                                    hn−1            h0
                                              0


Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020       25

---

<!-- Page 81 -->

Procedimiento de Cálculo
1.Los valores de aj y hj se obtienen a partir de los
  datos y con ellos se arma el sistema.

2.Resolviendo el sistema tri-diagonal planteado,
  se obtienen los valores de cj.

3.Con los valores de aj y cj se calculan los valores
  de bj.

4.Con los valores de cj y hj se calculan los valores
  de dj.

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   26

---

<!-- Page 82 -->

Subrutina DGTSV

 SUBROUTINE DGTSV( N, NRHS, DL, D, DU, B, LDB, INFO )
 *
 *
 *     .. Argumentos Escalares ..
       INTEGER         INFO, LDB, N, NRHS
 *     ..
 *     .. Argumentos Matriciales ..
       DOUBLE PRECISION B( LDB, * ), D( * ), DL( * ), DU( * )
 *
 *
 * Propósito
 * =======
 *
 * DGTSV resuelve el sistema de ecuaciones lineales A*X = B,
 * donde A es una matriz tri-diagonal de NxN, por eliminación
 * Gaussiana con pivoteo parcial.


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   27

---

<!-- Page 83 -->

Código de Splines Cúbicos

       SUBROUTINE splineCubico(a, b, c, d, h)
       REAL(8) a(0:), h(0:)
       REAL(8), ALLOCATABLE :: b(:), c(:), d(:), uD(:), dD(:), lD(:)
       INTEGER n, i

          n = SIZE(a)-1
          print *, n
          ALLOCATE(b(0:n), c(0:n), d(0:n))
          ALLOCATE(uD(0:n-1), dD(0:n), lD(0:n-1))

          uD(0) = 0
          dD(0) = 1
          lD(0) = h(0)
          c(0) = 0
                                                                        Sique en la
                                                                      próxima página

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020               28

---

<!-- Page 84 -->

Código de Splines Cúbicos
                DO i=1, n-1
                  uD(i) = h(i)
                  dD(i) = 2*(h(i-1)+h(i))
                  lD(i) = h(i)
                  c(i) = 3*((a(i+1)-a(i))/h(i) - (a(i)-a(i-1))/h(i-1))
                END DO

                dD(n) = 1
                lD(n-1) = 0
                c(n) = 0

                CALL DGTSV( n, 1, lD, dD, uD, c, n, INFO )

                DO i=0, n-1
                  b(i) = (a(i+1)-a(i))/h(i) - h(i)*(2*c(i)+c(i+1))/3
                  d(i) = (c(i+1)-c(i))/(3*h(i))
                ENDDO

                DEALLOCATE(uD, dD, lD)

             END SUBROUTINE

Mg. Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2020   29

---

<!-- Page 85 -->

Ejemplo: Perfil de Snoopy

El perfil de la figura se divide en tres trazadores
independientes, para evitar aquellos puntos en los que
la derivada cambia abruptamente.




 Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   30

---

<!-- Page 86 -->

Ejemplo: Trazador 1



   xi        f(x i )
  1,00         3,00
  2,00         3,70
  5,00         3,90
  6,00         4,20
  7,00         5,70
  8,00         6,60
 10,00         7,10
 13,00         6,70
 17,00         4,50




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   31

---

<!-- Page 87 -->

Ejemplo: Trazador 2



   xi        f(xi )
 17,00         4,50
 20,00         7,00
 23,00         6,10
 24,00         5,60
 25,00         5,80
 27,00         5,20
 27,70         4,10




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   32

---

<!-- Page 88 -->

Ejemplo: Trazador 3




   xi        f(xi )
 27,70         4,10
 28,00         4,30
 29,00         4,10
 30,00         3,00




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   33

---

<!-- Page 89 -->

Ejemplo: Perfil de Snoopy




                                      TRAZADORES

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   34

---

<!-- Page 90 -->

Aplicaciones de Splines

  Se utilizan cuando es necesario que la/las
  funciones de interpolación pasen no solamente
  por    los puntos dato, sino que además, copien
  fielmente la forma enmarcada por los mismos.

  Por esta razón son ampliamente utilizados en
  programas de dibujo y sistemas de Diseño Asistido
  por Computadora (CAD).

  Su principal ventaja es que los polinomios
  resultantes son de grado bajo. La desventaja es que
  se trata de un tipo de interpolación segmentada.

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   35

---

<!-- Page 91 -->

Aproximación Mínimo-Cuadrática

  Se utiliza un polinomio de grado n como función
  aproximante.

  Para determinar los coeficientes del polinomio,
  se establece como criterio de aproximación,
  que la diferencia entre los valores de la función y
  los del polinomio evaluado en cada uno de los
  puntos dato debe ser mínima.

  El grado del polinomio se elige y no está
  determinado por la cantidad de puntos dato.

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   36

---

<!-- Page 92 -->

Polinomio de Mínimos Cuadrados

Función aproximante :

                                                        2                   n
                  p x = a 0a1⋅xa2⋅x ⋯an⋅x



Criterio de aproximación: Minimizar la siguiente función

                                          M                                     M
                                                                      2               2
          F a0, a1, ⋯, an  = ∑  y k − p  x k  = ∑                              k
                                        k=1                                     k=1



 Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020                 37

---

<!-- Page 93 -->

Polinomio de Mínimos Cuadrados
Dada la función F :

                                         M                                  M
                                                                      2           2
         F a0, a1, ⋯, an  = ∑  y k − p  x k  = ∑                           k
                                        k=1                                 k=1




Para obtener el mínimo, calculamos las derivadas de F,
con respecto a cada coeficiente y las igualamos a cero.

                                   ∂F
                                        = 0                    para i = 0, 1, 2, …, n
                                   ∂ ai

Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2020             38

---

<!-- Page 94 -->

Polinomio de Mínimos Cuadrados

Para i = 0 :
                     M             n
         ∂ [  y − a ⋅x i 2 ] =
             ∑
        ∂ a0 k=1 k ∑ i  k
                   i=0

                      M
  =  ∂                               2          n 2
        [ ∑ ( y k −(a0 +a1⋅x k +a2⋅x k +⋯+a n⋅x k )) ] =
    ∂ a0 k =1
          M
                                                              2                n
  = ∑ −2⋅[ y k −(a0 +a1⋅x k +a2⋅x +⋯+a n⋅x )] = 0             k                k
        k =1



Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020       39

---

<!-- Page 95 -->

Polinomio de Mínimos Cuadrados

Para i = 1 :
                M                   n
    ∂ [  y − a ⋅x i 2 ] =
        ∑
   ∂ a1 k =1 k ∑ i k
               i=0

                 M
=  ∂                               2         n 2
      [ ∑ ( y k −(a0 +a1⋅x k +a2⋅x k +⋯+an⋅x k )) ] =
  ∂ a1 k=1
     M
= ∑ −2⋅[ y k −(a0 +a1⋅x k + a2⋅x 2k +⋯+a n⋅x nk )⋅x k ] = 0
   k =1



 Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020   40

---

<!-- Page 96 -->

Polinomio de Mínimos Cuadrados

Para i = n :
                 M                   n
     ∂ [  y − a ⋅x i 2 ] =
          ∑
    ∂ a n k =1 k ∑ i k
                 i=0

                  M
=  ∂                               2          n 2
      [ ∑ ( y k −(a0 +a1⋅x k +a2⋅x k +⋯+a n⋅x k )) ] =
  ∂ an k =1
      M
                                                           2                     n   n
= ∑ −2⋅[ y k −(a0 +a1⋅x k + a2⋅x +⋯+a n⋅x )⋅x ] = 0        k                     k   k
    k =1




  Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020           41

---

<!-- Page 97 -->

Polinomio de Mínimos Cuadrados

Generalizando para cualquier valor de i, nos queda:



                        M
  ∂F                                  2         n     i
       =−2⋅∑ [ y k −(a0 +a1⋅x k +a2⋅x k +⋯+an⋅x k )⋅x k ]=0
  ∂ ai     k =1




                                                          Para i = 0, 1, 2, …, n


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020      42

---

<!-- Page 98 -->

Polinomio de Mínimos Cuadrados
Operando algebraicamente, obtenemos:
                         M                 n
                                                             j        i
                       ∑  y k −∑ a j⋅x ⋅x = 0              k        k
                       k =1            j=0
                         M                           n
                                       i                          j       i
                       ∑  y k⋅x −∑ a j⋅x ⋅x  = 0
                                       k                          k       k
                       k =1                      j=0
                         M                       M       n
                                   i                                      j+i
                       ∑ y k⋅x −∑ ∑ a j⋅x
                                   k                                      k      = 0
                       k =1                    k=1 j=0
                         M                       n                M
                                   i                                       j+i
                       ∑ y k⋅x −∑ a j⋅(∑ x ) = 0
                                   k                                       k
                       k =1                     j=0              k =1

Mg. Ing. Francisco A. Lizarralde               Facultad de Ingeniería - UNMDP - 2020   43

---

<!-- Page 99 -->

Polinomio de Mínimos Cuadrados

Con lo que finalmente obtenemos el siguiente sistema
de ecuaciones lineales :



                          n         M                        M
                                            j+i                            i
                       ∑ a j⋅(∑ x ) = ∑ y k⋅x
                                            k                              k
                        j=0        k =1                    k =1




                                                                 Para i = 0, 1, 2, …, n

Mg. Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2020       44

---

<!-- Page 100 -->

Sistema resultante


                          M               M                        M
                                                    2                       n                  M




       [                                                                         ][ ] [ ]
            M            ∑ xk             ∑x             ⋯        ∑x              a0
                         k=1              k=1
                                                    k
                                                                 k=1
                                                                            k
                                                                                            ∑ yk
                                                                                            k=1
           M              M                M                     M
                                                                                           M
                            2                3                     n1            a1
           ∑ xk           x
                         ∑ k               x
                                          ∑ k            ⋯       x
                                                                ∑ k                       ∑ y k⋅x k
           k=1           k=1              k=1                   k=1
                                                                                          k =1
            M             M                M                     M               ⋅ a2 =    M
                   2                3               4                      n2
           ∑x      k     ∑x         k     ∑x        k    ⋯      ∑x         k               y
                                                                                          ∑ k k
                                                                                             ⋅x 2
           k=1           k=1              k=1                   k=1
                                                                                          k =1
               ⋮              ⋮                ⋮         ⋱             ⋮           ⋮
                                                                                                   ⋮
           M            M                M                        M                        M
                   n               n1             n2                     2n
           ∑x ∑x   k               k     ∑x        k     ⋯       ∑x        k      an       y
                                                                                          ∑ k k
                                                                                             ⋅x n
           k=1         k=1               k=1                     k=1                      k =1




Mg. Ing. Francisco A. Lizarralde               Facultad de Ingeniería - UNMDP - 2020                   45

---

<!-- Page 101 -->

Subrutina DPPSV

  SUBROUTINE DPPSV( UPLO, N, NRHS, AP, B, LDB, INFO )
  *
  * Propósito
  * =======
  *
  * DPPSV calcula la solución de un sistema lineal de ecuaciones real
  * A * X = B, donde A es una matriz definida simétrica positiva de NxN
  * almacenada en formato empaquetado siendo X y B matrices de
  * NxNRHS.
  *
  * La descomposición de Cholesky se utiliza para factorizar A como
  * A = U**T* U, if UPLO = 'U', o
  * A = L * L**T, if UPLO = 'L',
  * donde U es una triangular superior y L es una triangular inferior.
  *
  * La forma factorizada de A es posteriormente utilizada para resolver
  * el sistema de ecuaciones A * X = B.


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   46

---

<!-- Page 102 -->

Código de Mínimos Cuadrados

            SUBROUTINE min_cuad(x, y, grado, coef)
            ! Calculo de coef
            REAL(8) x(:), y(:)
            REAL(8), ALLOCATABLE :: aux(:), diag(:), b(:), ap(:), coef(:)
            INTEGER n, i, j, grado, l, m, c, INFO

              m = SIZE(x)
              n = grado+1
            ! Calcula la longitud de ap (La matriz A comprimida)
              l=0
              DO i=1, n
                l=l+i
              ENDDO
              ALLOCATE(aux(m), diag(2*n-1), b(n), coef(n), ap(l))

              diag(1) = m

              aux = 1
                                                                          Sique en la
                                                                        próxima página

Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2020               47

---

<!-- Page 103 -->

Código de Mínimos Cuadrados
               DO i=1, n
                 diag(i+1) = DOT_PRODUCT(aux, x)
                 b(i) = DOT_PRODUCT(aux,y)
                 aux = aux*x
               ENDDO
               DO i=n+1, 2*n-2
                 diag(i+1) = DOT_PRODUCT(aux, x)
                 aux = aux*x
               ENDDO
            ! Arma la matriz A comprimida
               c=1
               DO i=1, n
                 DO j=0, i-1
                   ap(c) = diag(j+i)
                   c=c+1
                 ENDDO
               ENDDO
               CALL DPPSV( 'U', n, 1, ap, b, n, INFO )
               coef = b
               DEALLOCATE(aux, diag, b, ap)
            END SUBROUTINE

Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2020   48

---

<!-- Page 104 -->

Aproximación de Grado 1
                            p1  x=−61.882678⋅x80.06244




Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2020   49

---

<!-- Page 105 -->

Aproximación de Grado 2
                   p 2  x =126.91394⋅x 2−188.79661⋅x98.57073




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   50

---

<!-- Page 106 -->

Aproximación de Grado 3
     p 3 x =−35.30559⋅x 3179.87232⋅x 2 −208.76633⋅x99.72919




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   51

---

<!-- Page 107 -->

Aproximación de Grado 4
p 4 x =−3.00755⋅x 4 −29.29048⋅x 3 176.03302⋅x 2−208.03458⋅x99.71157




     Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   52

---

<!-- Page 108 -->

Datos Infectados COVID-19
                                   DIA   INFEC       DIA    INFEC       DIA      INFEC   DIA   INFEC
                                   1          0       21      301       41        2208   61     4681
                                   2          1       22      387       42        2277   62     4783
Datos oficiales                    3          6       23      502       43        2443   63     4887

correspondientes                   4          8       24      589       44        2571   64     5020
                                                      25      690       45        2669   65     5208
al período desde                   5
                                   6
                                             12
                                             19       26      745       46        2758   66     5371
el 03/03/2020                      7         23       27      820       47        2839   67     5611

hasta el                           8         34       28      966       48        2941   68     5776

19/05/2020.                        9         55       29
                                                      30
                                                             1054
                                                             1133
                                                                        49
                                                                        50
                                                                                  3031
                                                                                  3144
                                                                                         69
                                                                                         70
                                                                                                6034
                                                                                                6278
                                   10        57
Estos datos                        11        62       31     1265       51        3288   71     6563
fueron recopilados                 12        68       32     1353       52        3435   72     6879

y gentilmente                      13        78       33     1452       53        3607   73     7134
                                                      34     1554       54        3780   74     7479
compartidos por el                 14
                                   15
                                             83
                                             98       35     1628       55        3892   75     7805
Prof. Roberto Tait                 16       110       36     1715       56        4003   76     8068
                                   17       119       37     1795       57        4127   77     8371
                                   18       128       38     1894       58        4285
                                   19       158       39     1975       59        4428
                                   20       266       40     2142       60        4532


Mg. Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2020                     53

---

<!-- Page 109 -->

Aproximación de Grado 10
             −13   10     −11   9       −9   8     −6    7       −4   6      −2   5      −1   4    3      3
p10 (x )=−4.1⋅10 ⋅x +7.2⋅10 ⋅x +3.56⋅10 ⋅x −1.86⋅10 ⋅x +1.95⋅10 ⋅x −1.01⋅10 ⋅x +2.84⋅10 ⋅x −4.26⋅x +31.9⋅x −96.6⋅x+ 84.5




         Mg. Ing. Francisco A. Lizarralde               Facultad de Ingeniería - UNMDP - 2020                      54

---

<!-- Page 110 -->

Valor Medio Cuadrático                                          (RMS)
Una vez calculados los coeficientes del polinomio de
aproximación de orden n, podemos calcular su Valor
Medio Cuadrático.

                                                     M




                                                
                                                            2
                                                    ∑      k
                                                    k =1
                                    RMS =
                                                      M


El Valor Medio Cuadrático, o Error Medio Cuadrático,
mide el ”ajuste” del polinomio con referencia a los datos
únicamente.
 Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2020   55

---

<!-- Page 111 -->

Varianza al cuadrado
Una vez calculados los coeficientes del polinomio de
aproximación de orden n, podemos calcular su varianza
al cuadrado.

                                                           M
                                                                  2
                                                         ∑       k
                                    2                    k=1
                                    n =
                                                      M −n−1


Este valor no sólo mide cuánto se aproxima el polinomio
a los datos, sino que tiene en cuenta el esfuerzo
computacional involucrado.
Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2020   56

---

<!-- Page 112 -->

Aplicaciones de Mínimos Cuadrados

Sirven para aproximar grandes conjuntos de puntos,
pudiendo elegir el grado del polinomio aproximante.


Esto permite obtener un modelo matemático
simplificado del fenómeno representado por los datos.


Como el criterio de aproximación del método se basa
en minimizar el error entre los datos y el aproximante,
es posible que dicho polinomio, no           coincida
exactamente con ninguno de los puntos dato.

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   57

---

<!-- Page 113 -->

PREGUNTAS ...




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   58

---

<!-- Page 114 -->

Análisis Numérico
     para Ingeniería

Clase Nro. 11

---

<!-- Page 115 -->

Integración Numérica

Temas a tratar:
    Métodos de Newton-Cotes.
    Método de los Trapecios.
    Método de 1/3 de Simpson.
    Método de 3/8 de Simpson.
    Método de Romberg.


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   2

---

<!-- Page 116 -->

Problema a resolver

Se desea calcular numéricamente:
                                             b

                                   I f  =∫ f  x⋅dx
                                             a



      Cuando la función a integrar no tiene anti-
      derivada explícita.
      La función antiderivada es muy complicada de
      calcular.
      La función está expresada en forma discreta.
Mg. Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2020   3

---

<!-- Page 117 -->

Método de Resolución
El método básico utilizado para obtener el valor de una
Integral definida, se denomina cuadratura numérica y
está basado en la siguiente fórmula:

                                    n

                                   ∑ H i⋅f  x i 
                                   i=0



 Entonces tendremos:
                               b                   n
             I f  =∫ f  x⋅dx =∑ H i⋅f  x i Error
                               a                 i=0


Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2020   4

---

<!-- Page 118 -->

Formas de Resolución

      Si se conocen los valores de las abscisas x i con
      i=0,1,...,n  y    éstos son  equiespaciados,    se
      utilizarán las fórmulas de Newton Cotes para hallar
      los valores de H i
      Otras forma de calcular los H i se logran utilizando las
      fórmulas Gauss-Legendre, o de Cuadratura
      Gaussiana.

      Otra forma consiste en hallar la Serie de Taylor e
      integrar el polinomio resultante al truncar la misma.



Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   5

---

<!-- Page 119 -->

Métodos de Newton-Cotes
La estrategia consiste en aproximar los puntos de la
función f(x) y luego integrar el polinomio resultante:

                                   b                  b

                   I f  =∫ f  x⋅dx ≈∫ pn  x⋅dx
                                   a                  a



Y considerando el error de interpolación, tendremos:
                             b                 b                         b

           I f  =∫ f  x⋅dx =∫ p n  x⋅dx∫ E  x⋅dx
                             a                 a                         a


Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020   6

---

<!-- Page 120 -->

Métodos de Newton-Cotes

   Teniendo en cuenta el error de interpolación
   para puntos equiespaciados, obtenemos la
   siguiente expresión para el Error de
   Integración:



                     a             a
                                     s⋅(s−1)⋅(s−2)⋯( s−n) n+1 (n+1)
     Error =∫ E (x)⋅dx= ∫                                ⋅h ⋅f      (ξ)⋅dx
                     b             b         (n+1)!




Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020   7

---

<!-- Page 121 -->

Métodos de Newton-Cotes
Esta fórmula puede utilizarse de diferentes formas, ya
que el rango de ajuste del polinomio no
necesariamente tiene que coincidir con el intervalo de
integración.
                            b             b                         b

          I f  =∫ f  x⋅dx =∫ p n  x⋅dx∫ E  x⋅dx
                            a             a                         a




   En el caso que los extremos de integración
   coincidan con el intervalo de interpolación se
   llaman fórmulas cerradas de Newton-Cotes, de
   lo contrario se denominan fórmulas abiertas.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   8

---

<!-- Page 122 -->

Métodos de Newton-Cotes
Las fórmulas de Newton-Cotes más utilizadas son
aquellas que poseen mejor ajuste y menor error de
redondeo, es decir, aquellas que utilizan un polinomio
de interpolación de grado bajo.


                                              n=1             Trapecios
        NEWTON −COTES
        CERRADAS
                                             {n=2

                                              n=3
                                                              1
                                                              3
                                                              3
                                                              8
                                                                de Simpson

                                                                de Simpson


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020     9

---

<!-- Page 123 -->

Método de Trapecios
      Dados dos puntos es posible aproximar por un
      polinomio interpolante de Newton de grado 1.


            y
                                          p1(x)


                                   f(x)


                           x0                                             x1      x


Mg. Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2020       10

---

<!-- Page 124 -->

Método de Trapecios
   Aproximando con un polinomio de 1er. Grado,
   obtenemos:

         x1                            x1

        ∫ f  x⋅dx ≈∫  y 0s⋅ y 0 ⋅dx =
         x0                            x0
                                                2 1
                                s                y0
                                2 0
                                   1
         = h⋅[ y 0⋅s∣0 y 0⋅ ] = h⋅[ y 0
                                                 2∣  ] =
                     y 1− y 0       h
         = h⋅[ y 0           ] = ⋅[ y 1 y 0 ]
                        2           2


Mg. Ing. Francisco A. Lizarralde            Facultad de Ingeniería - UNMDP - 2020   11

---

<!-- Page 125 -->

Teorema del Valor Medio para Integrales
 Si f es una función contínua en el
 intervalo [a, b] , entonces existe un
 número z en [a, b] tal que:

       b

     ∫ f  x⋅dx = f  z⋅b−a
       a


Veamos una interpretación geométrica del teorema:

Supongamos que f(x) ≥ 0 para todo x que pertenece a [a, b] ,
en este caso, la integral de f(x) se toma como el área de la
región encerrada bajo la curva f(x) y las rectas x=a y x=b,
entonces se demuestra que existe al menos un valor z que
pertenece a [a, b] , que verifica que f(z)*(b-a) es igual al área
antes mencionada.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   12

---

<!-- Page 126 -->

Error en el Método de Trapecios
Por lo tanto, el error cometido en la integración es:

                          b                     x1
                          s⋅s−1 2
  Error = ∫ E  x⋅dx = ∫        ⋅h f ' ' ⋅dx =
          a             x     2                  0
                                                 1
                              s⋅s−1
                                   3
  (por TVM) = h ⋅f ' ' 1 ∫        ⋅ds =
                            0     2
                                   3    2   1                3
                       s s
              3
     = h ⋅f ' ' 1 ⋅ −  =
                       6 4 0
                              −h
                              12            ∣
                                 ⋅f ' ' 1 

                               Donde x0 ≤ ξ1 ≤ xx1

Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020   13

---

<!-- Page 127 -->

Método de Trapecios Compuestos
Si subdividimos el intervalo [a, b] en sub-intervalos,
equiespaciados o no, la integral aproximada, será
igual a la suma de las áreas de los trapecios
correspondientes a cada uno de los sub-intervalos.

Por ejemplo, para dos puntos cualesquiera dentro
del intervalo [a, b] , tenemos:


                         x i1
                                       h
                         ∫ f  x⋅dx ≈ 2⋅[ y i  y i1 ]
                         x  i




Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2020   14

---

<!-- Page 128 -->

Método de Trapecios Compuestos
Por lo tanto, si extendemos esta expresión para calcular
la integral aproximada dentro del intervalo [a, b] y
considerando n puntos equiespaciados, tenemos :


        b                          n−1
                            h
      ∫ f ( x)⋅dx ≈ ∑ 2⋅[ yi + y i +1 ] =
      a                i=0
         h
      = ⋅[ y 0 + y 1 + y 1 + y 2 + y 2 +⋯+ y n−1 + y n−1 + y n ] =
         2
         h
      = ⋅[ y 0 +2⋅y 1 +2⋅y 2 +⋯+2⋅y n−1 + y n ]
         2

Mg. Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2020   15

---

<!-- Page 129 -->

Error en Trapecios Compuestos

 El error local correspondiente a un trapecio es :

                                        −h3
                          Error local =    ⋅f ' ' 1 
                                        12


  Por lo tanto, podemos calcular el error global del
  método, sumando todos los errores locales :

                                   3
                 −h
  Error global =    ⋅[ f ' ' (ξ 1 )+ f ' ' (ξ2 )+⋯+f ' ' (ξ n−1 )+ f ' ' (ξ n )]
                 12

Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020   16

---

<!-- Page 130 -->

Error en Trapecios Compuestos
 Los ξi x corresponden a cada uno de los subintervalos. Si
 asumimos que f ''(x) es contínua en (a, b), entonces habrá
 algún valor ξ perteneciente al intervalo (a, b), para el cual:
                                   3
                   −h
Error global =         ⋅[ f ' ' (ξ1 )+ f ' ' (ξ2 )+⋯+f ' ' (ξ n−1 )+ f ' ' (ξn )]=
                    12
  −h3                  −h3 (b−a)
=      ⋅n⋅f ' ' (ξ) =         ⋅          ⋅f ' ' ( ξ)
   12                   12          h


Por lo tanto, nos queda:

                                         (a−b) 2
                          Error global =      ⋅h ⋅f ' ' (ξ)
                                           12
Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020   17

---

<!-- Page 131 -->

Ejemplo de Trapecios Compuestos




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   18

---

<!-- Page 132 -->

Método de los Trapecios Compuestos


           FUNCTION trapecios(n, h, v)
           ! Función que calcula la integral numérica
           ! por el método de los Trapecios
           INTEGER n
           REAL(8) v(n)
           REAL(8) trapecios, h
              trapecios = h*(v(1)+2*SUM(v(2:n-1))+v(n))/2.0
           END FUNCTION




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   19

---

<!-- Page 133 -->

Método de 1/3 de Simpson

 Aproximando con un polinomio de 2do. Grado,
 obtenemos:

    x2                             x2
                                s⋅s−1 2
   ∫ f  x⋅dx ≈∫  y 0s⋅ y 0 2 ⋅ y 0 ⋅dx =
   x  0         x                   0
               2
                         s⋅s−1 2
   = h⋅∫  y 0s⋅ y 0         ⋅ y 0 ⋅ds =
       0                     2
     h
   = ⋅ y 04⋅y 1 y 2 
     3

Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2020   20

---

<!-- Page 134 -->

Error en 1/3 de Simpson
Si denominamos :
                                             x2

   f ( x) = F ' ( x)               ⇒        ∫ f ( x)⋅dx = F ( x 2)−F ( x 0 )
                                             x0


 Desarrollando la integral de f(x) en Serie de Taylor,
 obtenemos:

    x2                                            2                        3
                                (2h )            (2h)
   ∫ f (x )⋅dx =F ' (x 0 )⋅(2h)+ 2 ⋅F ' ' (x 0 )+ 6 ⋅F ' ' ' ( x 0 ) +
   x  0


      (2h)4 iv        (2h )5 v
    +      ⋅F (x 0 )+       ⋅F ( x 0 )+⋯
       24              120

Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020   21

---

<!-- Page 135 -->

Error en 1/3 de Simpson

  Reemplazando F'(x0) = f(x0) = y0 , finalmente
  nos queda :


            x2
                                                8 32
           ∫ f  x⋅dx =2h⋅y 02h ⋅y ' 0 6⋅h ⋅y 0 ' ' +
           x 0

              16 4                32 5 iv
           +      ⋅h ⋅y 0 ' ' '     ⋅h ⋅y 0 ⋯
              24                 120


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   22

---

<!-- Page 136 -->

Error en 1/3 de Simpson
  Para estimar el error de truncamiento del método,
  utilizaremos el desarrollo en Serie de Taylor del valor
  aproximado de la integral, obtenida por 1/3 de Simpson.



   h
     ⋅( y 0 +4⋅y 1 + y 2 ) =
   3
                                  2             3                4
   h                            h             h                h    iv
  = ⋅[ y 0 +4⋅( y 0 +h⋅y 0 ' + ⋅y 0 ' ' + ⋅y 0 ' ' ' + ⋅y 0 +⋯)+
   3                            2!            3!               4!
                        (2 h)2            (2 h)3              (2 h)4 iv
  +( y 0 +(2 h)⋅y 0 ' +        ⋅y 0 ' ' +        ⋅y 0 ' ' ' +       ⋅y 0 +⋯)=
                        2!                3!                  4!


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   23

---

<!-- Page 137 -->

Error en 1/3 de Simpson

 Realizando las simplificaciones correspondientes en la
 expresión anterior, tenemos:



    h                      4 4 2
   = ⋅[ 6⋅y 0 +6⋅h⋅y 0 ' +( + )⋅h ⋅y 0 ' ' +
    3                      2 2
     4 8 3                4 16 4 iv
   +( + )⋅h ⋅y 0 ' ' ' +( + )⋅h ⋅y 0 +⋯] =
     6 6                  24 24
    h                        2             3            5 4 iv
   = ⋅[ 6⋅y 0 +6⋅h⋅y 0 ' +4⋅h ⋅y 0 ' ' +2⋅h ⋅y 0 ' ' ' + ⋅h ⋅y 0 +⋯]
    3                                                   6



Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   24

---

<!-- Page 138 -->

Error en 1/3 de Simpson

Ahora, para obtener una expresión del error hacemos la
diferencia entre la integral exacta y la integral aproximada.


       x2
                    h
      ∫ f ( x)⋅dx− 3⋅( y 0 +4⋅y 1 + y2 ) =
      x  0

                  6                2         6 2
      =(2⋅h⋅y 0− ⋅h⋅y 0 )+(2⋅h ⋅y 0 ' − ⋅h ⋅y 0 ' )+
                  3                          3
         16             2                   32            5
      +( ⋅h 4⋅y 0 ' ' '− ⋅h 4⋅y 0 ' ' ' )+(     ⋅h5⋅y 0vi− ⋅h5⋅y iv0 )=
         24             3                   120           18
        −1 5 iv
      = ⋅h ⋅y 0 +⋯
        90

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   25

---

<!-- Page 139 -->

Error en 1/3 de Simpson
 Este es el error de truncamiento de la serie.

                                      −1 5 iv
                Error de Truncamiento= ⋅h ⋅y 0 +⋯
                                      90

 Para estimar el error local, recordemos el término del
 error de interpolación para puntos equiespaciados.
 Al integrarlo, nos queda:

                 b                 n                                       (n+1)
                     n+2                      f   (ξ)
  Error=∫ E (x )⋅dx=h ⋅∫ s⋅(s−1)⋅(s−2)⋯(s−n)⋅         ⋅ds
        a                0                     (n+1)!


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020           26

---

<!-- Page 140 -->

Error en 1/3 de Simpson
Uno esperaría que la integración de 1/3 de Simpson
sea exacta si f(x) es un polinomio de grado menor o
igual a 2, sin embargo, resulta exacta, también para un
polinomio de grado 3, ya que :


                                             ERROR DE INTERPOLACIÓN
                                           PARA UN POLINOMIO DE GRADO 3



                                       2
               f ' ' '     4
    Error = h ⋅           ⋅∫ s⋅s−1⋅s−2⋅ds = 0
                   3!      0


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   27

---

<!-- Page 141 -->

Error en 1/3 de Simpson
  Por lo tanto, si calculamos el error de interpolación
  para un polinomio de grado 4, obtenemos :


                                       (iv )      2
                  f                5      (ξ)
       Error = h ⋅                           ⋅∫ s⋅(s−1)⋅(s−2)⋅(s−3)⋅ds =
                                         4! 0
                              (iv )
                  (ξ) 5   f
          = −h ⋅
                 90


                               Donde x0 ≤ ξ ≤ xx2
Mg. Ing. Francisco A. Lizarralde               Facultad de Ingeniería - UNMDP - 2020   28

---

<!-- Page 142 -->

Método de 1/3 de Simpson Compuesto
Si tenemos un número impar de puntos
equiespaciados dentro de nuestro intervalo de
integración, podemos aplicar la regla de 1/3 de Simpson
en forma repetida, y si luego sumamos las áreas,
obtenemos :

   b

  ∫ f ( x)⋅dx =
   a
   h
  = ⋅( y 0 + 4⋅y 1 +2⋅y 2 + 4⋅y 3 +⋯+2⋅y n−2 +4⋅y n−1 + y n )+
   3
  + Error Global


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   29

---

<!-- Page 143 -->

Error en 1/3 de Simpson Compuesto
Sumando los errores locales de cada uno de los arcos
de parábola, obtenemos una expresión para el error
global.
                                   5
                −h    (iv)         (iv )     (iv)
 Error Global=     ⋅[f (ξ1 )+f (ξ 2)+⋯+f (ξn )]=
                90                                2
                       b−a
     5              5
   −h n (iv)     −h      h
 =    ⋅ ⋅f (ξ)=      ⋅       ⋅f (iv ) (ξ)=
   90 2          90      2
     5
   −h b−a (iv )        −(b−a) 4 (iv )
 =    ⋅     ⋅f (ξ) =               ⋅h ⋅f (ξ)
   90 2⋅h                  180


Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020   30

---

<!-- Page 144 -->

Ejemplo de 1/3 de Simpson Compuesto




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   31

---

<!-- Page 145 -->

Método de 1/3 de Simpson Compuesto



  FUNCTION simpson(n, h, v)
  ! Función que calcula la integral numérica
  ! por el método de 1/3 de Simpson
  INTEGER n
  REAL(8) v(n)
  REAL(8) simpson, h

    simpson = h*(v(1)+4*SUM(v(2:n-1:2))+2*SUM(v(3:n-2:2))+v(n))/3.0

  END FUNCTION




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   32

---

<!-- Page 146 -->

Método de 3/8 de Simpson

 Está basado en la integral de una aproximación
 polinomica de 3er. Grado:

  x3                               x3
                           3⋅h
 ∫ f ( x)⋅dx ≈∫ p3 ( x)⋅dx= 8 ⋅( y 0+ 3⋅y 1+ 3⋅y 2+ y 3 )
 x  0         x                     0




               −3 5 (v )
  Error Local=    ⋅h ⋅f (ξ)
               80


Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2020   33

---

<!-- Page 147 -->

Método de 3/8 de Simpson Compuesto

  Sumando los errores locales de cada una de las
  aproximaciones, obtenemos una expresión para el
  error global.
      x3                           x3
                               3⋅h
     ∫ f  x⋅dx ≈∫ p3  x⋅dx= 8 ⋅( y 03⋅y 13⋅y 2 +
     x 0            x               0

     + 2⋅y 3 3⋅y 4 3⋅y 5⋯2⋅y n−23⋅y n−1 y n ]

                   −b−a 4  v 
     Error Global=       ⋅h ⋅f 
                     80

Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2020   34

---

<!-- Page 148 -->

Comparación de Errores

   Si comparamos los errores globales de los diferentes
   métodos, tenemos :
                                (a−b) 2
         Trapecios Compuestos =      ⋅h ⋅f ' ' (ξ)
                                  12

         1                     −(b−a) 4 (iv )
           Simpson Compuestos=       ⋅h ⋅f (ξ)
         3                       180

         3                     −(b−a) 4 (v )
           Simpson Compuestos=       ⋅h ⋅f (ξ)
         8                       80

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   35

---

<!-- Page 149 -->

Método de Romberg
Aunque el método de los trapecios es muy sencillo de aplicar,
carece de la exactitud requerida habitualmente. La integración de
Romberg es un método que utiliza inicialmente los valores
obtenidos por el método de los trapecios y posteriormente
aplica el proceso conocido como ”extrapolación de
Richardson” para obtener correcciones a las aproximaciones
anteriores.


 Sabemos que el error de Trapecios Compuestos es:

                                                                           3
                       a−b 2              a−b
        Error global =      ⋅h ⋅f ' '  =         ⋅f ' ' 
                         12                  12⋅n 2



Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020       36

---

<!-- Page 150 -->

Método de Romberg

   Sean n1 y n2 dos cantidades de trapecios distintas.
   Y sea I* el verdadero valor de la integral y In el valor
   de la integral aproximada por n trapecios.



   Entonces:


                                   *
                             I = I n1E n1 = I n2 E n2


Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020   37

---

<!-- Page 151 -->

Método de Romberg

     Entonces:

                                                         3
                                            b−a
                                                   2
                                                     ⋅f ' ' 2 
                                   En2
                                             12⋅n2
                                      =
                                   En   b−a   3
                                     1
                                               2
                                                 ⋅f ' ' 1 
                                         12⋅n1


                 Donde ξ1 y ξ2 se encuentran en (a, b)

Mg. Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2020   38

---

<!-- Page 152 -->

Método de Romberg
 Asumiendo que f ''(ξ1) = f ''(ξ2) nos queda :

                                                          2
                                              n1
                                   En   2
                                            =
                                              n2  [ ]
                                                 ⋅E n             1




                          I n1E n1 −I n2 −E n2 = 0
                                                              2
                                            n1
                          I n1E n1 −I n2 −
                                            n2      [ ]
                                               ⋅E n = 0               1




Mg. Ing. Francisco A. Lizarralde            Facultad de Ingeniería - UNMDP - 2020   39

---

<!-- Page 153 -->

Método de Romberg

                                                                          2
                                                   n1
                              I n −I n E n ⋅ 1−
                                   1   2
                                                   n2
                                                   1
                                                       { [ ]}                 = 0


       Por lo tanto :

                                                       I n −I n
                                           En =          2        1

                                                                      2
                                                          n1
                                               1


                                                       1−
                                                          n2 [ ]
Mg. Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2020    40

---

<!-- Page 154 -->

Método de Romberg

                                    *
                                                 I n −I n
                                   I =I n           2        1

                                                                  2
                                                    n1
                                            1


                                                 1−
                                                    n2    [ ]
   Por lo tanto, si hacemos n2 = 2*n1 :

                                   *  4      1
                                   I = ⋅I n − ⋅I n
                                      3      3        2               1




    Es de esperar que I* sea mejor que In1 e In2
Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2020   41

---

<!-- Page 155 -->

Método de Romberg

 Sistematizando este proceso denominado
 Extrapolación de Richardson, obtenemos el
 método de integración de Romberg.



 Si tenemos 1 Trapecio h = (b - a), por lo tanto:


                                b−a 1
                       T 0, 1 =      ⋅ ⋅[ f af b]
                                  1   2


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   42

---

<!-- Page 156 -->

Método de Romberg


  Si tenemos 2 Trapecios h = (b - a)/2, por lo tanto:




              b−a 1                        b−a
    T 1, 1 =
                  2   2            {
                     ⋅ ⋅[ f af b]f a
                                              2
                                                  =                           }
          1                     b−a
    =
          2        {
           ⋅ T 0,1b−a⋅f a
                                  2
                                                             }
Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020       43

---

<!-- Page 157 -->

Método de Romberg


 Si tenemos 2N Trapecios h = (b - a)/(2N), por lo tanto:




                                                            N
                                                           2 −1
                   1
                                   {
                               b−a          b−a
         T N , 1 = ⋅ T N −1, 1 N −1 ⋅ ∑ f a N ⋅i
                   2            2      i=1     2
                                                            i=2
                                                                               }
Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020       44

---

<!-- Page 158 -->

Método de Romberg
  Si tomamos dos valores consecutivos de estas
  aproximaciones, podemos aplicar la fórmula ya vista
  para encontrar una mejor aproximación.

                                       4⋅T N 1,1−T N , 1
                              T N ,2 =
                                              3

 Por ejemplo, si tomamos N=0, nos queda:

         4⋅T 1,1−T 0, 1                 b−a                b−a
T 0, 2 =
               3
                        =
                                          6         [
                                             ⋅ f a4⋅f a
                                                              2
                                                                 f b            ]
Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020   45

---

<!-- Page 159 -->

Método de Romberg

Ahora podemos generalizar el esquema visto, para j ≥ 2.



                                    j−1
                                   4 ⋅T N 1, j−1 −T N , j−1
                    TN,j =                         j−1
                                               4         −1


Donde j es el grado del polinomio aproximante y 2N es
la cantidad de Trapecios utilizados para obtener dicha
aproximación.
Mg. Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2020   46

---

<!-- Page 160 -->

Método de Romberg paso 1
           Cálculo del área de 1 trapecio, es decir, T 0,1




       a                                                                   b


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020       47

---

<!-- Page 161 -->

Método de Romberg paso 2
           Cálculo del área de 2 trapecios, es decir, T1,1




       a                                                                   b


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020       48

---

<!-- Page 162 -->

Método de Romberg paso 3
           Cálculo del área de 4 trapecios, es decir, T2,1




       a                                                                   b


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020       49

---

<!-- Page 163 -->

Método de Romberg paso 4
           Cálculo del área de 8 trapecios, es decir, T3,1




       a                                                                   b


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020       50

---

<!-- Page 164 -->

Método de Romberg

VALORES CALCULADOS                                     VALORES CALCULADOS
   POR TRAPECIOS                                          POR ROMBERG


                    T0,1
                                   T0,2
                    T1,1                       T0,3
                                   T1,2                       T0,4
                    T2,1                       T1,3
                                   T2,2
                                                                                   VALOR FINAL
                    T3,1                                                          DE LA INTEGRAL


Mg. Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2020             51

---

<!-- Page 165 -->

Método de Romberg
Los valores de la segunda columna en adelante se
calculan por medio de esta fórmula:


                                                                 Fórmula de
T0,1
                                                                   cálculo
               T0,2
T1,1                           T0,3                                   j−1
                                                                    4 ⋅T N 1, j−1 −T N , j−1
               T1,2                   T0,4             TN,j =
                                                                               4 j−1 −1
T2,1                           T1,3
               T2,2
T3,1                                                    VALOR FINAL
                                                       DE LA INTEGRAL

Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020                52

---

<!-- Page 166 -->

Ejemplo de Romberg

-56.5195
             -50.8040
-52.2328                  -11.9705
             -14.3976                -0.0828
-23.8564                  -0.2685               -1.33069
             -1.1516                 -1.3258               -1.42647
-6.8278                   -1.3093               -1.42638               -1.42604
             -1.2994                 -1.42598              -1.42604                -1.42603
-2.6815                   -1.42416              -1.42604               -1.42603               -1.42603
             -1.4164                 -1.42604              -1.42603                -1.42603
-1.7327                   -1.42600              -1.42603               -1.42603
             -1.4254                 -1.42603              -1.42603
-1.5022                   -1.42602              -1.42603
             -1.4226                 -1.42603
-1.4450                   -1.42602
             -1.4260
-1.4308



Mg. Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2020                   53

---

<!-- Page 167 -->

Ejemplo de Romberg (II)
En este caso vemos que aún tomando muchos menos
puntos, 64 en lugar de los 256 de la tabla anterior,
obtenemos casi el mismo resultado final.

             -56.5195
                           -50.8040
             -52.2328                 -11.9705
                           -14.3976              -0.0828
             -23.8564                 -0.2685                -1.33069
                           -1.1516               -1.3258                 -1.42647
             -6.8278                  -1.3093                -1.42638               -1.42604
                           -1.2994               -1.42598                -1.42604
             -2.6815                  -1.42416               -1.42604
                           -1.4164               -1.42604
             -1.7327                  -1.42600
                           -1.4254
             -1.5022


Mg. Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2020                54

---

<!-- Page 168 -->

Método de Romberg

        FUNCTION romberg(n, h, v)
        ! Función que calcula la integral numérica
        ! por el método de Romberg
        INTEGER n, i, j, nt, nv, step
        REAL(8) h, romberg, v(n)
        REAL(8), ALLOCATABLE :: t(:)

          step = n-1
          nt = LOG(REAL(step))/LOG(2.)
          ALLOCATE(t(0:nt))

          DO i=0, nt
           t(i) = trapecios(INT(2.**i)+1, step*h, v(::step))
           step = step/2
          ENDDO                                          Sique en la
                                                                     próxima página
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020              55

---

<!-- Page 169 -->

Método de Romberg


         nv = nt-1

         DO j=2, nt+1
          DO i=0, nv
           t(i) = (4**(j-1)*t(i+1) - t(i))/(4**(j-1)-1)
          ENDDO
          nv = nv - 1
         ENDDO

         romberg = t(0)

       END FUNCTION


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   56

---

<!-- Page 170 -->

Comparación entre métodos
   TRAPECIOS
      Es sencillo de aplicar.
      Puede utilizarse con cualquier cantidad de puntos.
      No integra con demasiada exactitud, a menos que la
      distancia entre puntos sea muy pequeña.
   1/3 de SIMPSON
      Es sencillo de aplicar.
      Solo puede utilizarse con una cantidad impar de
      puntos.
      El error de integración es muy pequeño.

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   57

---

<!-- Page 171 -->

Comparación entre métodos

   3/8 de SIMPSON
      Su fórmula es apenas un poco más complicada que la de
      1/3 de Simpson.
      Solo puede utilizarse con una cantidad de puntos igual a
      3*n+1, siendo n el número de arcos.
      Tiene un error ligeramente mayor que 1/3 de Simpson.
   ROMBERG
      Se inicia con valores obtenidos por Trapecios.
      Solo puede utilizarse con una cantidad de puntos igual a
      2N+1, siendo n el número de trapecios.
      El error de integración es muy pequeño.

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   58

---

<!-- Page 172 -->

PREGUNTAS ...




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   59
