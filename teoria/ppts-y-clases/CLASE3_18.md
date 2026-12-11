<!-- Source: CLASE3_18.pdf -->

<!-- Page 1 -->

Análisis Numérico
     para Ingeniería

Clase Nro. 3

---

<!-- Page 2 -->

Ecuaciones Diferenciales Ordinarias


          Introducción
          Problemas de Valores Iniciales
          Método de la Serie de Taylor
          Método de Euler Simple
          Método de Euler Modificado
          Métodos de Runge-Kutta de orden superior


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2018   2

---

<!-- Page 3 -->

Cuál es el problema a resolver ?
     Hallar los valores de una determinada función y(x)
     desconocida.

     Datos:
        Se sabe que la derivada de
        una función desconocida                               y                 y(x) = ?
        está representada por una                                      P(x,y)

        determinada expresión.
                                                                  1
        Sólo se conoce el valor de
        dicha función desconocida
        y(x), en un punto                                                                      x
        determinado.

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2018                   3

---

<!-- Page 4 -->

Ejemplo:

    Datos del Problema:
         Ecuación Diferencial
                                   1
           dy ( x)                 3                              y                y(x) = ?
                   =x∗ y
            dx                                                            P(x,y)



                                                                      1
              Valores Iniciales
            x 0=1
            y 0= y (x 0 )=1                                                                   x




Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2018                  4

---

<!-- Page 5 -->

Ecuación Diferencial Ordinaria
    Una ecuación diferencial ordinaria, es una ecuación que
    contiene derivadas con respecto a una sola variable
    independiente.

    Muchos problemas de Ingeniería se modelan con Ecuaciones
    Diferenciales Ordinarias (EDO), por lo que es de gran
    importancia hallar su solución.

    Solución Analítica: Algunos de los métodos generales de
    resolución de ecuaciones diferenciales ordinarias lineales que
    permiten encontrar soluciones analíticas utilizan separación de
    variables, Series de Taylor, etc.

    Solución Numérica: Algunos de los métodos para resolver
    numéricamente ecuaciones diferenciales, son los métodos de
    Runge-Kutta, los métodos multipaso y los métodos de
    extrapolación.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2018   5

---

<!-- Page 6 -->

Ecuaciones Diferenciales Ordinarias
   Las EDOs son ecuaciones diferenciales en las cuales, todas
 las variables dependientes son funciones de una sola variable
 independiente.


  Una EDO de orden n explícita, donde n es el orden de la
 máxima derivada, con variable independiente x es:


                                    n                                           n−1
                                   d y              dy  d y
                                      n
                                        =f  x , y , ,, n−1 
                                   dx               dx  dx

  Una EDO de orden n puede transformarse en un sistema de
 ecuaciones de primer orden.
Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2018         6

---

<!-- Page 7 -->

Solución Numérica de EDOs
         La solución numérica se utiliza cuando no es
         posible o es extremadamente difícil obtener la
         integral de f(x,y).


         Encontrar la solución numérica de una ecuación
         diferencial implica encontrar un conjunto de
         valores funcionales.


         Cuando se halla la solución numérica, NO se
         obtiene una expresión funcional de la forma
         y = f(x), sino un conjunto de valores numéricos.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2018   7

---

<!-- Page 8 -->

Gráfico de una Solución Numérica




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2018   8

---

<!-- Page 9 -->

Método de la Serie de Taylor
   Si bien no puede considerarse estrictamente como un método
   numérico, constituye la base del desarrollo de muchos métodos
   numéricos de resolución de EDO PVI, como los denominados
   métodos de RUNGE-KUTTA.

                                                   y ' ' ( x 0 )( x−x 0 )2 y ' ' ' ( x 0 )( x−x 0 )3
         y ( x )= y ( x 0 )+ y ' ( x 0 )( x−x 0 )+                        +                          +⋯
                                                               2!                       3!



    Y si definimos h = (x – x0), nos queda:

                                                   y ' ' x 0 h2 y ' ' '  x 0 h3
                  y x = y  x 0  y '  x 0 h                                 ⋯
                                                         2!              3!

Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2018                                 9

---

<!-- Page 10 -->

Método de la Serie de Taylor
                                                  y ' ' ( x 0 )( x−x 0 )2 y ' ' ' ( x 0 )( x−x 0 )3
        y ( x )= y ( x 0 )+ y ' ( x 0 )( x−x 0 )+                        +                          +⋯
                                                              2!                       3!


  Ejemplo:
                                               y ' =x y             ⇒ y '  x 0 =01=1
       y '=x + y                               y ' ' =1 y '         ⇒ y ' '  x 0 =11=2
       y (0)=1 ⇒ x 0 =0                        y ' ' '=0 y ' '      ⇒ y ' ' '  x 0 =02=2
                                                      ⋯              ⋯               ⋯


                  2( x−0)2 2(x−0)3 2(x−0)4                2 x
                                                              3
                                                                x
                                                                  4
y ( x)=1+1( x−0)+         +       +        + ERROR=1+ x +x + + + ERROR
                      2!      3!      4!                    3 12

Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2018                                10

---

<!-- Page 11 -->

Gráfico de la Solución obtenida




                                                          x 3 x 4 x5
                                                          2
                                         y ( x)=1+ x + x + + +
                                                          3 12 60

                                                                                         2   x3
                                                                           y ( x)=1+ x + x +
                                                                                             3


                                                                 y (x)=1+ x




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2018                          11

---

<!-- Page 12 -->

Error en la Serie de Taylor
      Tomando como base el desarrollo de Taylor:

                                                      y ' ' ( x 0 )( x−x 0 )2 y ' ' ' ( x 0 )( x−x 0 )3
            y ( x )= y ( x 0 )+ y ' ( x 0 )( x−x 0 )+                        +                          +⋯
                                                                  2!                       3!


       Si en el caso del ejemplo anterior, tomamos sólo 5 términos:

                                                 h3 h 4   2
                                   y x =1hh   ERROR
                                                 3 12

       Por lo tanto, podemos expresar el error como:
                                   V                5
                         y  x−x 0  y V  h5
                  ERROR=               =                                      para 0h
                             5!              5!

Mg. Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2018                              12

---

<!-- Page 13 -->

Error de la Serie de Taylor
    En forma general, tomando hasta el término de hn de la serie:

             y n1  x−x 0 n1 yn1 hn1
      ERROR=                        =                                      para 0h
                      n1!               n1!

        El error disminuye al reducir el h.

        Sin embargo, no es posible calcular y(n+1)(ξ) pues se
        desconoce el valor de ξ y no siempre es posible acotar la
        derivada en el intervalo [0,h], pues sólo se conoce su valor en
        x0.


        La serie de Taylor puede truncarse cuando los términos
        restantes no poseen cifras significativas con respecto a la
        precisión establecida, pues no contribuyen al valor final.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2018                13

---

<!-- Page 14 -->

Ejemplo de la Serie de Taylor
        Ecuación Diferencial                                                   Solución Exacta
                            1
                                                                                       2      3
               y ' =x⋅y     3
                                                                                      x 2 2
                                                                                  y=     
               y (1)=1 ⇒ x 0 =1                                                         3


                        x          Taylor (5 T)   Exacto                          Error
                       1,00                   1            1                   0,0000000000
                       1,10            1,10682 1,1068166063                   -0,0000033937
                       1,20         1,22787394 1,2278795936                    0,0000056536
                       1,50            1,68618 1,6861706012                   -0,0000093988
                       2,00            2,82846 2,8284271247                   -0,0000328753
                       2,50            4,56042 4,5603590867                   -0,0000609133
                       3,00            7,02123 7,0211321235                   -0,0000978765
                       4,00            14,6971 14,6969384567                  -0,0001615433
                       5,00           27,00022            27                  -0,0002200000
Mg. Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2018                       14

---

<!-- Page 15 -->

Métodos Numéricos para resolver EDO

          Métodos Unipaso:
                Euler Simple y Modificado
                Métodos de Runge-Kutta


          Métodos Multipaso:                              (no los analizaremos en este curso)

                Métodos explícitos (Adams-Bashfort)
                Métodos implícitos (Adams-Moulton)


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2018                  15

---

<!-- Page 16 -->

Método de Euler Simple
       Se obtiene a partir de los dos primeros términos de la Serie de Taylor


                                                        y ' ' h 2
                    y x 0 h= y  x 0  y ' x 0 h                    x 0  x 0h
                                                             2!

          Es un método sencillo.                                           ERROR LOCAL

          Es necesario utilizar un valor pequeño de h para
          lograr cierta exactitud. Error local O(h2).

          El error global aumenta a medida que nos
          alejamos del valor inicial.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2018                   16

---

<!-- Page 17 -->

Representación gráfica
                                                              x n1 =x n h
    Esquema Iterativo                                         y n1= y nh∗ y '  x n , y n 


  Se utiliza la
  pendiente que                      y1
  pasa por el                                                                            ERROR
  extremo                                                                                LOCAL
  izquierdo del                    y(x1)
  intervalo:                         y0
  y'n=f(xn,yn)
  para
  determinar el
  incremento de                                      x0            h          x1
  la función.
Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2018                        18

---

<!-- Page 18 -->

Implementación con vectores (I)
    La implementación con vectores nos permite trabajar en
    una forma más compacta, simplificando su programación.

         x n1 =x n h
         y n1= y nh∗ y '  x n , y n                                            v n1=v nh⋅v ' v n 




                                                                   Vector de variables
                       v=           x           y
                                   v(0)        v(1)

                                                                   Vector de derivadas
                      vp =          1           y'
                                   vp(0)      vp(1)



Mg. Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2018                            19

---

<!-- Page 19 -->

Implementación con vectores (II)

              v n+1=v n +h⋅v ' (v n )                                             v=vh⋅vp


            Vector de variables                                             Vector de derivadas



          v=          x             y                                    vp =        1       y'
                     v(0)          v(1)                                             vp(0)   vp(1)




          v=          x             y        +         h        h*y'       =        x+h y+h*y'
                     v(0)          v(1)               vp(0)     vp(1)               v(0)    v(1)




Mg. Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2018                     20

---

<!-- Page 20 -->

Definición de la Función Derivada

       MODULE derivada

       ! Cantidad de Ecuaciones
       INTEGER, PARAMETER :: cant_ec = 1                                     Ejemplo de
       CONTAINS                                                            implementación
       FUNCTION v_prima(v)
                                                                            con la función:
       ! Definición de la Ecuacion Diferencial
       REAL(8), DIMENSION(0:cant_ec) :: v, v_prima                                             1
                                                                                               3
         v_prima(0) = 1.0
                                                                           v '  x , y =x⋅y
         v_prima(1) = v(0)*v(1)**(1/3.)

       END FUNCTION v_prima

       END MODULE

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2018                       21

---

<!-- Page 21 -->

Euler Simple (Implementación)

                      SUBROUTINE EulerSimple(vi, cant_ec, max_iter, h)
                      !Metodo de Euler Simple
                      INTEGER, INTENT(IN) :: cant_ec, max_iter
                      REAL(8), INTENT(IN), DIMENSION(0:cant_ec) :: vi
                      REAL(8), INTENT(IN) :: h
                      INTEGER iter
                      REAL(8), DIMENSION(0:cant_ec) :: v

                        WRITE (*, '(I5, 2F10.6)') 0, vi

                        v = vi
                        DO iter = 1, max_iter
                           v = v + h*v_prima(v)
                           WRITE (*, '(I5, 2F10.6)') iter, v
                        END DO

                      END SUBROUTINE EulerSimple

Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2018   22

---

<!-- Page 22 -->

Influencia del valor de h
    La exactitud de la solución numérica aumenta
    a medida que el paso h disminuye.

                         x         h=0,1 h=0,05 h=0,01 S.Exacta
                         1          1,00  1,00   1,00     1,00
                         2          2,72  2,78   2,82     2,83
                         3          6,71  6,87   6,99     7,02
                         4         14,08 14,39 14,63     14,70
                         5         25,96 26,48 26,89     27,00


      Los métodos basados en la fórmula de Taylor usan una técnica
      que consiste en dividir por 2 el paso h (h = h/2) y comparar ambas
      soluciones obtenidas.
Mg. Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2018   23

---

<!-- Page 23 -->

Solución obtenida por Euler con h= 0.1




                                                                                E = 1.04




                                                                             ERROR
                                                                           ACUMULADO




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2018                   24

---

<!-- Page 24 -->

Solución obtenida por Euler con h= 0.05




                                                                                E = 0.52




                                                                             ERROR
                                                                           ACUMULADO




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2018                   25

---

<!-- Page 25 -->

Método de Euler Modificado
         Se obtiene a partir de los tres primeros términos de la
         Serie de Taylor.

                                    yn' '
                                       2    3 y n ' ' ' 
             y n1= y nh⋅y ' nh ⋅       h ⋅                             x n  x nh
                                     2!            3!


                                                                           ERROR LOCAL
          Sustituimos la derivada segunda por
          su aproximación en diferencias.

                                                    y ' n1− y ' n
                                           y n ' '≈
                                                          h

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2018                   26

---

<!-- Page 26 -->

Error Local para Euler Modificado
        Por lo tanto, nos queda la expresión:

                                            h2  y ' n1 − y ' n 
                       y n1= y nh∗ y ' n  ∗                     Oh3 
                                            2!         h

        Simplificando:
                                                y ' n1 − y ' n 
                       y n1= y nh∗ y ' n h∗                     Oh 3 
                                                       2

                                                                              ERROR LOCAL
        Finalmente obtenemos:
                                              y ' n1 y ' n                El error local es
                               y n1= y nh∗                    O h3       del orden de h3
                                                     2

Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2018                  27

---

<!-- Page 27 -->

Método de Euler Modificado                                             (Heun)

     Se obtiene una mejora en la exactitud con respecto de Euler
     Simple, considerando en el cálculo, el promedio de dos
     derivadas, en lugar de considerar una sola.


                  ̃y n+1 = y n +h⋅y ' ( x n , y n )

                                 ( y ' ( x n , y n)+ y ' ( x n+1 , ̃y n+1 ))
                  y n+1 = y n +h⋅
                                                     2
     La derivada en el extremo derecho del intervalo se calcula en
     función del valor estimado de yn+1. Este valor se estima por
     medio del método de Euler Simple.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2018            28

---

<!-- Page 28 -->

Representación gráfica
                                            y n1= y nh⋅y '  x n , y n 
    Esquema Iterativo                                      y '  x n , y n  y '  x n1 , y n1 
                                            y n1= y nh⋅
                                                                               2


    Se utiliza el
    promedio de las
                                     y1
    pendientes que                                                                          ERROR
                                   y(x1)                                                    LOCAL
    pasan por ambos
    extremos del                     y0
    intervalo para
    determinar el
    incremento de la
    función.                                        x0             h         x1


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2018                                 29

---

<!-- Page 29 -->

Solución obtenida por Euler Modificado con h = 0.1




                                                                                E = 0.0077




                                                                             ERROR
                                                                           ACUMULADO




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2018                30

---

<!-- Page 30 -->

Euler Modificado (Implementación)

                     SUBROUTINE EulerModificado(vi, cant_ec, max_iter, h)
                     !Metodo de Euler Modificado
                     INTEGER, INTENT(IN) :: cant_ec, max_iter
                     REAL(8), INTENT(IN), DIMENSION(0:cant_ec) :: vi
                     REAL(8), INTENT(IN) :: h
                     INTEGER iter
                     REAL(8), DIMENSION(0:cant_ec) :: v, vp

                       WRITE (*, '(I5, 2F10.6)') 0, vi
                       v = vi
                       DO iter = 1, max_iter
                          vp = v_prima(v)
                          v = v + h*(vp + v_prima(v + h*vp))/2.0
                          WRITE (*, '(I5, 2F10.6)') iter, v
                       END DO

                     END SUBROUTINE EulerModificado

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2018    31

---

<!-- Page 31 -->

Error Local y Global


         Error Local
               Es el error que se produce en cada paso. Por lo
               tanto se considera que el valor previo es un valor
               exacto.


         Error Global
               Es el error acumulado en n pasos. En este caso
               se trata de la diferencia entre el valor calculado
               luego de n pasos y el valor exacto.

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2018   32

---

<!-- Page 32 -->

Orden de un Método Numérico
        Tomemos como ejemplo al Método de Euler Simple

                                                             y ' ' h2
                     y x n h = y x n   y '  x n ⋅h 
                                                                  2!

                      y(xn+1)                    yn+1                         Error de
                                                                           truncamiento
                                                                            en un paso
       Si un método tiene un error de truncamiento por paso de la forma
       en+1(h) = C . h(n+1) . y(n+1)(ξi) se puede demostrar que su error de
       truncamiento acumulado En(h) = y(xn) – yn es igual a:
                                      En(h) = C . hn . y(n+1)(ξi).


       Por lo tanto, diremos que un método numérico es de orden n si su
       error de truncamiento acumulado En(h) es O(hn).
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2018                  33

---

<!-- Page 33 -->

Métodos más eficientes

       Runge y Kutta desarrollaron un conjunto de
       métodos de resolución de ecuaciones diferenciales
       ordinarias, que mejoran notablemente su eficiencia.


       Uno de los más utilizados es el método de Runge-
       Kutta de 4to. Orden.


       Posteriormente se desarrollaron métodos de mayor
       orden, que incluyen la estimación del error
       producido en cada paso.

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2018   34

---

<!-- Page 34 -->

Métodos de Runge-Kutta                                                    (2do. Orden)
      Escribimos el incremento de y como un promedio ponderado de dos
      estimaciones de Δy, a las que denominamos K1 y K2.


                                   y n+1= y n +a⋅K 1 +b⋅K 2                             [1]


       Siendo:

                               K 1=h⋅f ( x n , y n )
                                                                                        [2]
                               K 2=h⋅f (x n +α⋅h , y n +β⋅K 1 )

      El problema consiste en encontrar un esquema para determinar los
      valores de a, b, α y β.
Mg. Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2018                   37

---

<!-- Page 35 -->

Métodos de Runge-Kutta                                                (2do. Orden)

                                                       h2∗f '  x n , y n 
                          y n1= y nh∗f x n , y n                       ⋯         [3]
                                                             2!


         Sabiendo que:

                                       df            dy
                               f' =       ≈ f x+ f y    = f x+ f y f
                                       dx            dx



                                                     h2
                                   y n1= y nh∗f n  f x f y f n                   [4]
                                                     2

Mg. Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2018                  38

---

<!-- Page 36 -->

Métodos de Runge-Kutta                                                 (2do. Orden)
    Si sustituimos las definiciones de K1 y K2 obtenemos:

        y n+1= y n +a⋅h⋅f ( x n , y n )+b⋅h⋅f (x n +α⋅h ; y n +h⋅β⋅f ( x n , y n ))       [5]

    Expandiendo el último término en Serie de Taylor y conservando sólo
    los términos de la 1ra. derivada, nos queda:

               f  x n⋅h ; y n h⋅⋅f  x n , y n ≈f ⋅h⋅f x ⋅h⋅f y⋅f n          [6]


    Por último sustituyendo y agrupando convenientemente:

                       y n1= y na⋅h⋅f nb⋅h⋅f ⋅h⋅f x ⋅h⋅f y f n
                       y n1= y nab⋅h⋅f n h 2⋅⋅b⋅f x ⋅b⋅f y f n
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2018                  39

---

<!-- Page 37 -->

Métodos de Runge-Kutta                                                 (2do. Orden)


                                                                  SISTEMA DE ECUACIONES

          Igualando la expresión
                                                                             ab=1
          anterior con la [4],
                                                                                  1
                                                                             ∗b=
                                                                                  2
          obtenemos el siguiente
                                                                                  1
          sistema de ecuaciones:                                             ∗b=
                                                                                  2


           Y como tenemos 3 ecuaciones y cuatro incógnitas,
           podemos elegir arbitrariamente uno de los valores y
           calcular los restantes.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2018                  40

---

<!-- Page 38 -->

Método de Heun                                      (Euler Modificado)
   Por ejemplo, si elegimos a=1/2 obtenemos: b=1/2 y α=β=1.


    Estos valores conducen a la fórmula del método de Euler
    Modificado ó Método de Heun:

                            ̃y n+1= y n +h⋅f ( x n , y n )
                                           ( f ( x n , y n )+f ( x n+1 , ỹ n+1 ))
                             y n+1= y n +h⋅
                                                             2



   (*) Cómo la derivada en xn+1 es desconocida, se utiliza una aproximación
       en su lugar.
Mg. Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2018          41

---

<!-- Page 39 -->

Euler Mejorado

    Otra variante se logra si elegimos el valor b=1 y obtenemos:
    a=0 y α=β=1/2.

    Estos valores conducen a la fórmula del método de
    Euler Mejorado:
                                                  h
                                   y   1 = y n    ∗f  x n , y n 
                                     n
                                        2
                                                  2
                                                               h
                                   y n1= y nh∗f x n  , y 1 
                                                               2     n
                                                                        2




 (*) Cómo la derivada en xn+1/2 es desconocida, se utiliza una aproximación
     en su lugar.
Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2018   43

---

<!-- Page 40 -->

Métodos de Runge-Kutta                                                 (4to. Orden)

   A medida que el orden del método aumenta, también
 aumenta la complejidad matemática de la deducción del
 mismo ya que deben considerarse más términos de la Serie
 de Taylor.

    Por ejemplo, si consideramos los términos hasta (h4)
 obtendremos un sistema de 11 ecuaciones y 13
 incógnitas.

    De la misma forma que en el caso de 2do. Orden, si se
 tienen menos ecuaciones que incógnitas, es necesario elegir
 arbitrariamente dos valores, para poder determinar los
 valores de los coeficientes.

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2018                  44

---

<!-- Page 41 -->

Métodos de Runge-Kutta                                                     (4to. Orden)

     Por los motivos anteriormente expuestos, simplemente
     presentaremos la fórmula final de cálculo de los
     coeficientes y del próximo valor.


                                   k 1=h⋅f  x n , y n 
                                                    h       k1
                                   k 2 =h⋅f  x n  , y n  
                                                    2       2
                                                    h       k2
                                   k 3 =h⋅f  x n  , y n 
                                                    2       2
                                   k 4 =h⋅f  x n h , y n k 3 
                                                  1
                                   y n1= y n ⋅k 12⋅k 22⋅k 3 k 4 
                                                  6

Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2018                  45

---

<!-- Page 42 -->

Métodos de Runge-Kutta                                                 (4to. Orden)

     Orden de los Errores

                                                                                     5
         Este método tiene un Error Local del orden de (h ) y
                                                              4
    un Error Global del orden de (h ). Si comparamos con
    los métodos de 2do. Orden, se observa una importante
    mejora.


       De la misma forma que en el caso de 2do. Orden,
    como se tienen menos ecuaciones que incógnitas, es
    necesario elegir arbitrariamente dos valores, para poder
    determinar los valores de los coeficientes.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2018                  46

---

<!-- Page 43 -->

Métodos de Runge-Kutta                                             (4to. Orden)
                SUBROUTINE RungeKutta(vi, cant_ec, max_iter, h)
                !Metodo de Runge-Kutta (de 4to. Orden)
                REAL(8), INTENT(IN), DIMENSION(0:cant_ec) :: vi
                REAL(8), INTENT(IN) :: h
                INTEGER, INTENT(IN) :: cant_ec, max_iter
                INTEGER iter
                REAL(8), DIMENSION(0:cant_ec) :: v, k1, k2, k3, k4

                 WRITE (*, '(I5, 2F10.6)') 0, vi
                 v = vi
                 DO iter = 1, max_iter
                  k1 = h*v_prima(v)
                  k2 = h*v_prima(v+k1/2.0)
                  k3 = h*v_prima(v+k2/2.0)
                  k4 = h*v_prima(v+k3)
                  v = v + (k1 + 2.0*k2 + 2.0*k3 +k4)/6.0
                  WRITE (*, '(I5, 2F10.6)') iter, v
                 END DO
                END SUBROUTINE RungeKutta
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2018                  47

---

<!-- Page 44 -->

Mejoras a los Métodos de Runge-Kutta
      La idea básica consiste en calcular dos estimaciones de
    Runge-Kutta de diferente orden para calcular el nuevo
    valor de la función.

      La diferencia entre las dos estimaciones puede
    utilizarse para estimar el error en el método de orden
    menor.

        Por ejemplo, en Runge-Kutta-Merson se calcula la
    diferencia entre una estimación de 5to.orden y una de 4to.

      En cambio en Runge-Kutta-Fehlberg, se realizan 6
    evaluaciones funcionales por iteración y se calcula una
    estimación del error.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2018   48

---

<!-- Page 45 -->

Métodos de Runge-Kutta-Fehlberg
    El método de Runge-Kutta de orden 6to. También conocido como
    método de Runge-Kutta-Fehlberg, incorpora una fórmula para la
    estimación del error en cada paso.
                       k 1=h⋅f  x n , y n 
                                        h          k
                       k 2 =h⋅f  x n  , y n  1 
                                        4          4
                                        3h           3k 1    9k 2
                       k 3 =h⋅f  x n  , y n                   
                                        8            32      32
                                        12h          1932k 1 7200k 2 7296k 3
                       k 4 =h⋅f  x n        , y n         −                  
                                        13           2197        2197     2197
                                                 439k 1           3680k 3 845k 4
                       k 5 =h⋅f  x n h , y n           −8k 2         −       
                                                 216              513      4104
                                        h         8k            3544k 3 1859k 4 11k 5
                       k 6 =h⋅f  x n  , y n − 1 2k 2 −              −        −     
                                        2         27            2565     4104      40
                                      25k 1 1408k 3 2197k 4 k 5
                       y n1 = y n                             −
                                      216 2565            4104      5
                            k       128k 3 2197k 4 k 5 2k 6
                       E= 1 −                −          
                            360 4275 75240 50 55
Mg. Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2018               49

---

<!-- Page 46 -->

Métodos de Runge-Kutta-Fehlberg
  SUBROUTINE RungeKuttaFehlberg(vi, cant_ec, max_iter, h)
  !Metodo de Runge-Kutta-Fehlberg (de 6to. orden)
  REAL(8), INTENT(IN), DIMENSION(0:cant_ec) :: vi
  REAL(8), INTENT(IN) :: h
  INTEGER, INTENT(IN) :: cant_ec, max_iter
  INTEGER iter
  REAL(8), DIMENSION(0:cant_ec) :: v, k1, k2, k3, k4, k5, k6, e

   WRITE (*, '(I5, 3F10.6)') 0, vi, 0
   v = vi
   DO iter = 1, max_iter
    k1 = h*v_prima(v)
    k2 = h*v_prima(v + k1/4.0)
    k3 = h*v_prima(v + (3.0*k1 + 9.0*k2)/32.0)
    k4 = h*v_prima(v + (1932.0*k1 - 7200.0*k2 + 7296.0*k3)/2197.0)
    k5 = h*v_prima(v + 439.0*k1/216.0 - 8.0*k2 + 3680.0*k3/513.0 – 845.0*k4/4104.0)
    k6 = h*v_prima(v - 8.0*k1/27.0 + 2.0*k2 - 3544.0*k3/2565.0 + 1859.0*k4/4104.0 – 11.0*k5/40.0)
    v = v + (25.0*k1/216.0 + 1408.0*k3/2565.0 + 2197.0*k4/4104.0 - k5/5.0)
    e = k1/360.0 - 128.0*k3/4275.0 - 2197.0*k4/75240.0 + k5/50.0 + 2.0*k6/55.0
    WRITE (*, '(I5, 3F10.6)') iter, v, e
   END DO
  END SUBROUTINE RungeKuttaFehlberg


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2018                       50

---

<!-- Page 47 -->

PREGUNTAS ...




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2018   53
