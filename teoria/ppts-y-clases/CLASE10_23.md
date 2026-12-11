<!-- Source: CLASE10_23.pdf -->

<!-- Page 1 -->

Análisis Numérico
     para Ingeniería
                “La perfección se alcanza, no
                cuando no hay nada más que
Clase Nro. 10   añadir, sino cuando no queda nada
                que quitar”

                         Antoine de Saint-Exupery

---

<!-- Page 2 -->

Aproximación de Funciones

     Temas a tratar:

           Interpolación por Splines Cúbicos.
           Aproximación por Mínimos Cuadrados.
           Criterios de elección:
             Tipo de Aproximación
             Polinomio resultante
           Ventajas y desventajas de los métodos.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   2

---

<!-- Page 3 -->

Aproximación por Splines Cúbicos




                                                                 SPLINES

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   3

---

<!-- Page 4 -->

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
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   4

---

<!-- Page 5 -->

Interpolación por Splines Cúbicos
        Además dicha función debe satisfacer alguna de las
        siguientes condiciones de frontera:



            i. FRONTERA LIBRE
                S''(x0) = S''(xn) = 0

            ii. FRONTERA SUJETA
                  S'(x0) = f '(x0) y S'(xn) = f '(xn)


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   5

---

<!-- Page 6 -->

Polinomio de Spline Cúbico
La forma general de un polinomio de Spline Cúbico es:

                                                                      2        3
        S j  x=a jb j⋅ x−x j c j⋅ x−x j  d j⋅ x−x j 


Aplicando la condición S(xj) = f(xj), es evidente que:


                                   S j  x j = a j = f  x j


Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2023       6

---

<!-- Page 7 -->

Interpolación por Splines Cúbicos
                                   S j  x j = f  x j = a j

                                                                       Sj+1



                                         Sj



     aj = f(xj)
                                    xj                     xj+1
Mg. Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2023   7

---

<!-- Page 8 -->

Polinomio de Spline Cúbico
Luego, aplicando la condición Sj(xj+1) = Sj+1(xj+1), se
tiene que:

     a j+1 =S j (x j+1 )=S j+1 ( x j +1) =
                                                       2                   3
           = a j +b j⋅( x j +1−x j )+c j⋅( x j +1−x j ) +d j⋅( x j+1− x j )

Como utilizaremos frecuentemente (xj+1 - xj ), adoptaremos la
siguiente notación para simplificar:

                                   h j = x j1−x j 

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023       8

---

<!-- Page 9 -->

Polinomio de Spline Cúbico
                                             h j= x j1−x j 
                                                                              Sj+1

               aj+1

                                        Sj


                                                 hj

                                   xj                        xj+1
Mg. Ing. Francisco A. Lizarralde             Facultad de Ingeniería - UNMDP - 2023   9

---

<!-- Page 10 -->

Polinomio de Spline Cúbico
 Siendo an = f(xn), entonces para j=0, 1, 2,…, n-1:

   a j+1 =S j (x j+1 )=S j+1 ( x j +1) =
                                                      2                   3
         = a j +b j⋅( x j +1 −x j )+c j⋅( x j +1−x j ) +d j⋅( x j+1− x j )

  Y reemplazando, nos queda de la siguiente forma:

                          a j1 =S j  x j1 =S j1  x j1  =
                                                      2         3
                                = a j b j⋅h j c j⋅h j d j⋅h j

Mg. Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2023   10

---

<!-- Page 11 -->

Polinomio de Spline Cúbico
Derivando el polinomio de Splines, obtenemos:

                                                                                2
              S ' j ( x) =b j +2⋅c j⋅( x−x j )+3⋅d j⋅( x−x j )



 Lo cual implica :


                                   S ' j ( x j ) =b j              para j = 0, 1, 2, …, n-1


Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2023             11

---

<!-- Page 12 -->

Polinomio de Spline Cúbico
                                    S ' j  x j1 =S ' j1  x j1 


                                                                             Sj+1
           aj+1


                                            Sj

                                             hj

                                   xj                   xj+1
Mg. Ing. Francisco A. Lizarralde            Facultad de Ingeniería - UNMDP - 2023   12

---

<!-- Page 13 -->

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

Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2023   13

---

<!-- Page 14 -->

Polinomio de Spline Cúbico
     Derivando nuevamente la expresión S'j(x), obtenemos:


                                   S ' ' j ( x) =2⋅c j +6⋅d j⋅( x−x j )


      Por lo tanto:

                                                S ' ' j ( x j)
                                           cj =
                                                      2

Mg. Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2023   14

---

<!-- Page 15 -->

Polinomio de Spline Cúbico
Por lo tanto, si:


                    S j ' ' ( x j +1 ) =2⋅c j +6⋅d j⋅( x j+1−x j )



Y como S''j+1(xj+1) = 2.cj+1 = S''j(xj+1) , nos queda:


                          c j+ 1 =c j + 3⋅d j⋅h j               para j = 0, 1, 2, …, n-1

Mg. Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2023            15

---

<!-- Page 16 -->

Polinomio de Spline Cúbico
     Por lo tanto, si:


                         S j ' ' ( x j +1 ) =2⋅c j +6⋅d j⋅( x j+1−x j )



Y como S''j+1(xj+1) = 2.cj+1 = S''j(xj+1) , nos queda:


                          c j+ 1 =c j + 3⋅d j⋅h j               para j = 0, 1, 2, …, n-1

Mg. Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2023            16

---

<!-- Page 17 -->

Polinomio de Spline Cúbico
     Ahora despejando dj de la ecuación anterior,

                                   c j1 =c j 3⋅d j⋅h j


       Nos queda:

                                         c j+ 1−c j
                                    dj =                               para j = 0, 1, 2, …, n-1
                                            3⋅h j


Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2023              17

---

<!-- Page 18 -->

Polinomio de Spline Cúbico
Y reemplazando dj en aj+1 tenemos:


                         a j1 =S j  x j1 =S j1  x j1  =
                                                     2         3
                               = a j b j⋅h j c j⋅h j d j⋅h j

Por lo tanto :
                                                                              2
                                               2⋅c jc j1 ⋅h               j
                          a j1=a j b j⋅h j 
                                                      3

                                                                   para j = 0, 1, 2, …, n-1
Mg. Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2023            18

---

<!-- Page 19 -->

Polinomio de Spline Cúbico
Y reemplazando dj en bj+1 tenemos:


                      b j1 =S ' j  x j1 =S ' j1  x j1  =
                                                              2
                            = b j⋅h j 2⋅c j⋅h j 3⋅d j⋅h j

 Por lo tanto :

                                   b j1=b j h j⋅c j c j1

                                                                   para j = 0, 1, 2, …, n-1
Mg. Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2023           19

---

<!-- Page 20 -->

Polinomio de Spline Cúbico
Por último, a partir de la ecuación de aj+1 obtenemos :

                                                                             2
                                                2⋅c jc j1 ⋅h             j
                           a j1=a j b j⋅h j 
                                                       3


   Y despejando bj , obtenemos:

                           (a j+ 1−a j )   (2⋅c j + c j+ 1 )⋅h j
                      bj =               −
                                hj                 3
Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2023       20

---

<!-- Page 21 -->

Polinomio de Spline Cúbico
Y a partir de la ecuación de bj anteriormente obtenida:


                              a j1−a j    2⋅c j c j1 ⋅h j
                         bj =              −
                                   hj                3

Si disminuimos en 1, el índice de bj, nos queda:

                             a j−a j−1    2⋅c j−1c j ⋅h j−1
                     b j−1 =              −
                                 h j−1              3

Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2023   21

---

<!-- Page 22 -->

Polinomio de Spline Cúbico
 Realizamos la misma disminución en la siguiente
 expresión:

                                    b j1=b j h j⋅c j c j1



  Con lo que obtenemos:


                                   b j =b j−1h j−1⋅c j−1c j 

Mg. Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2023   22

---

<!-- Page 23 -->

Polinomio de Spline Cúbico
Y reemplazando en :


                     a j−a j−1    2⋅c j−1c j ⋅h j−1
             b j−1 =              −
                         h j−1              3


Arribamos al siguiente sistema de ecuaciones lineales:

                                               3⋅(a j +1−a j ) 3⋅(a j −a j−1 )
h j−1⋅c j−1 +2⋅(h j−1 +h j )⋅c j +h j⋅c j +1 =                −
                                                     hj            h j−1


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023         23

---

<!-- Page 24 -->

Polinomio de Spline Cúbico
El sistema planteado posee       n ecuaciones        y    n+1
incógnitas, por lo tanto, es preciso utilizar las condiciones
de frontera. Por ejemplo, para el caso de frontera libre o
SPLINE CÚBICO NATURAL, tenemos :

                                   S ' '  x 0 = S ' '  x n = 0

          S ' '  x n
     cn =              = 0                   porque S ' '  x n =0
               2

     S ' '  x 0  = 2⋅c 0 6⋅ x 0 −x 0  = 0                       por lo tanto c 0 =0

Mg. Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2023            24

---

<!-- Page 25 -->

Coeficientes de Spline Cúbico
De esta forma, queda conformada una matriz tri-diagonal :




                [                                                          ]
         1      0          0      0                  0
         h0 2h0 h1     h1      0                  0
         0     h1      2h1h2  h2                  0
     A =
         ⋮     ⋮          ⋮       ⋱        ⋮          ⋮
         0      0               hn−2 2hn−2hn−1  h n−1
         0      0                0        0          1



Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023       25

---

<!-- Page 26 -->

Coeficientes de Spline Cúbico
Y su correspondiente vector de términos independientes :




                                   [                                           ]
                                                   0
                                  3 a2−a1  3 a1−a0 
                                             −
                                      h1          h0
                          b =                ⋮
                                             ⋮
                              3 a n−a n−1  3 an−1−an−2 
                                            −
                                   hn−1            h0
                                             0


Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2023       26

---

<!-- Page 27 -->

Procedimiento de Cálculo

1.Los valores de aj y hj se obtienen a partir de los
  datos y con ellos se arma el sistema.

2.Resolviendo el sistema tri-diagonal planteado,
  se obtienen los valores de cj.

3.Con los valores de aj y cj se calculan los valores
  de bj.

4.Con los valores de cj y hj se calculan los valores
  de dj.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   27

---

<!-- Page 28 -->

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


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   28

---

<!-- Page 29 -->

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
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023                    29

---

<!-- Page 30 -->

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

Mg. Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2023   30

---

<!-- Page 31 -->

Ejemplo: Perfil de Snoopy
El perfil de la figura se divide en tres trazadores
independientes, para evitar aquellos puntos en los que
la derivada cambia abruptamente.




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   31

---

<!-- Page 32 -->

Ejemplo: Trazador 1


    xi        f(xi )
   1,00         3,00
   2,00         3,70
   5,00         3,90
   6,00         4,20
   7,00         5,70
   8,00         6,60
  10,00         7,10
  13,00         6,70
  17,00         4,50



Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   32

---

<!-- Page 33 -->

Ejemplo: Trazador 2



    xi        f(x i )
  17,00         4,50
  20,00         7,00
  23,00         6,10
  24,00         5,60
  25,00         5,80
  27,00         5,20
  27,70         4,10




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   33

---

<!-- Page 34 -->

Ejemplo: Trazador 3




      xi        f(xi )
    27,70         4,10
    28,00         4,30
    29,00         4,10
    30,00         3,00




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   34

---

<!-- Page 35 -->

Ejemplo: Perfil de Snoopy




                                          TRAZADORES

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   35

---

<!-- Page 36 -->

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
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   36

---

<!-- Page 37 -->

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
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   37

---

<!-- Page 38 -->

Polinomio de Mínimos Cuadrados
Función aproximante :

                                                        2                  n
                   p x = a 0 a1⋅xa2⋅x ⋯an⋅x


Criterio de aproximación: Minimizar la siguiente función

                                          M                                    M
            F a0, a1, ⋯, an  = ∑  y k − p  x k  = ∑            2              2
                                                                                     k
                                        k=1                                    k=1


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023                 38

---

<!-- Page 39 -->

Polinomio de Mínimos Cuadrados
Función aproximante :

                                                            2               n
                        p x = a 0a1⋅xa2⋅x ⋯an⋅x


Criterio de aproximación: Minimizar la siguiente función

                                          M                                M
            F a0, a1, ⋯, an  = ∑  y k − p  x k  = ∑            2          2
                                                                                 k
                                        k=1                                k=1


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023             39

---

<!-- Page 40 -->

Polinomio de Mínimos Cuadrados
Dada la función F :

                                         M                                  M
          F a0, a1, ⋯, an  = ∑  y k − p  x k  = ∑              2           2
                                                                                  k
                                        k=1                                 k=1




Para obtener el mínimo, calculamos las derivadas de F,
con respecto a cada coeficiente y las igualamos a cero.

                                   ∂F
                                        = 0                    para i = 0, 1, 2, …, n
                                   ∂ ai
Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2023             40

---

<!-- Page 41 -->

Polinomio de Mínimos Cuadrados
 Para i = 0 :
                       M           n
           ∂ [  y − a ⋅x i 2 ] =
               ∑
          ∂ a0 k=1 k ∑ i  k
                     i=0

                        M
    =  ∂  [ ∑ ( y k −(a0 +a1⋅x k +a2⋅x k +⋯+a n⋅x k )) ] =
                                       2          n 2
      ∂ a0 k =1
            M
    = ∑ −2⋅[ y k −(a0 +a1⋅x k + a2⋅x +⋯+a n⋅x )] = 0          2
                                                              k
                                                                               n
                                                                               k
          k =1


Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2023       41

---

<!-- Page 42 -->

Polinomio de Mínimos Cuadrados
Para i = 1 :
                   M               n
       ∂ [  y − a ⋅x i 2 ] =
           ∑
      ∂ a1 k =1 k ∑ i k
                  i=0

                    M
=  ∂  [ ∑ ( y k −(a0 +a1⋅x k +a2⋅x k +⋯+ an⋅x k )) ] =
                                   2          n 2
  ∂ a1 k=1
       M
= ∑ −2⋅[ y k −(a0 +a1⋅x k + a2⋅x 2k +⋯+a n⋅x nk )⋅x k ] = 0
      k =1


Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2023   42

---

<!-- Page 43 -->

Polinomio de Mínimos Cuadrados
Para i = n :
                   M               n
       ∂ [  y − a ⋅x i 2 ] =
            ∑
      ∂ a n k =1 k ∑ i k
                   i=0

                    M
=  ∂  [ ∑ ( y k −(a0 +a1⋅x k +a2⋅x k +⋯+a n⋅x k )) ] =
                                   2          n 2
  ∂ an k =1
        M
= ∑ −2⋅[ y k −(a0 +a1⋅x k + a2⋅x +⋯+a n⋅x )⋅x ] = 0        2
                                                           k
                                                                               n
                                                                               k
                                                                                   n
                                                                                   k
      k =1


Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2023           43

---

<!-- Page 44 -->

Polinomio de Mínimos Cuadrados

Generalizando para cualquier valor de i, nos queda:



                          M
   ∂F
        =−2⋅∑ [ y k −(a0 +a1⋅x k +a2⋅x k +⋯+an⋅x k )⋅x k ]=0
                                       2         n     i
   ∂ ai     k =1




                                                             Para i = 0, 1, 2, …, n


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023         44

---

<!-- Page 45 -->

Polinomio de Mínimos Cuadrados
     Operando algebraicamente, obtenemos:
                            M              n

                          ∑  y k −∑ a j⋅x ⋅x = 0          j
                                                            k
                                                                     i
                                                                     k
                          k =1         j=0
                            M                       n

                          ∑  y k⋅x −∑ a j⋅x ⋅x  = 0
                                       i
                                       k
                                                                 j
                                                                 k
                                                                         i
                                                                         k
                          k =1                  j=0
                            M                  M        n

                          ∑ y k⋅x −∑ ∑ a j⋅x
                                   i
                                   k
                                                                         j+i
                                                                         k      = 0
                          k =1                 k=1 j=0
                            M                   n                M

                          ∑ y k⋅x −∑ a j⋅(∑ x ) = 0
                                   i
                                   k
                                                                          j+i
                                                                          k
                          k =1                 j=0              k =1
Mg. Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2023      45

---

<!-- Page 46 -->

Polinomio de Mínimos Cuadrados
Con lo que finalmente obtenemos el siguiente sistema
de ecuaciones lineales :



                            n       M                        M

                         ∑ a j⋅(∑ x ) = ∑ y k⋅x
                                             j+i
                                             k
                                                                           i
                                                                           k
                          j=0      k =1                     k =1




                                                                 Para i = 0, 1, 2, …, n
Mg. Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2023           46

---

<!-- Page 47 -->

Sistema resultante




         [                                                                        ][ ] [ ]
                            M              M                        M
                                                                                                M
              M           ∑ xk             ∑x        2
                                                     k    ⋯        ∑x        n
                                                                             k     a0
                                                                                             ∑ yk
                          k=1              k=1                    k=1
                                                                                             k=1
             M             M                M                     M
                                                                                   a1       M
             ∑ xk         ∑ k
                           x 2
                                           ∑ k
                                            x 3
                                                          ⋯      ∑ k
                                                                  x n1
                                                                                           ∑ y k⋅x k
             k=1          k=1              k=1                   k=1
                                                                                           k =1
              M            M                M                     M               ⋅ a2 =    M
             ∑x      2
                     k    ∑x         3
                                     k     ∑x        4
                                                     k    ⋯      ∑x         n2
                                                                            k              ∑ k k
                                                                                            y ⋅x 2
             k=1          k=1              k=1                   k=1
                                                                                           k =1
                 ⋮              ⋮               ⋮         ⋱             ⋮           ⋮
                                                                                                    ⋮
             M            M               M                        M                        M
             ∑x ∑x   n
                     k
                                    n1
                                    k     ∑x        n2
                                                    k     ⋯       ∑x        2n
                                                                            k      an      ∑ k k
                                                                                            y ⋅x n
             k=1         k=1              k=1                     k=1                      k =1



Mg. Ing. Francisco A. Lizarralde                Facultad de Ingeniería - UNMDP - 2023                   47

---

<!-- Page 48 -->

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

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023    48

---

<!-- Page 49 -->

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

               aux = 1                                                          Sique en la
                                                                              próxima página

Mg. Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2023                    49

---

<!-- Page 50 -->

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
Mg. Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2023   50

---

<!-- Page 51 -->

Aproximación de Grado 1
                                   p1  x=−61.882678⋅x80.06244




Mg. Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2023   51

---

<!-- Page 52 -->

Aproximación de Grado 2
                                          2
                      p2  x =126.91394⋅x −188.79661⋅x98.57073




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   52

---

<!-- Page 53 -->

Aproximación de Grado 3
                                   3                    2
       p3 x =−35.30559⋅x 179.87232⋅x −208.76633⋅x99.72919




Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2023   53

---

<!-- Page 54 -->

Aproximación de Grado 4
                              4         3                      2
p 4 x =−3.00755⋅x −29.29048⋅x 176.03302⋅x −208.03458⋅x99.71157




 Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   54

---

<!-- Page 55 -->

Datos Infectados COVID-19
                                   DIA     INFEC       DIA   INFEC       DIA     INFEC   DIA   INFEC
                                    1           0       21      301       41      2208   61     4681
                                    2           1       22      387       42      2277   62     4783
   Datos oficiales                  3           6       23      502       43      2443   63     4887

   correspondientes                 4           8       24      589       44      2571   64     5020
                                                        25      690       45      2669   65     5208
   al período desde                 5
                                    6
                                               12
                                               19       26      745       46      2758   66     5371
   el 03/03/2020                    7          23       27      820       47      2839   67     5611

   hasta el                         8          34       28      966       48      2941   68     5776

   19/05/2020.                      9          55       29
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
                                   10          57
   Estos datos                     11          62       31     1265       51      3288   71     6563
   fueron recopilados              12          68       32     1353       52      3435   72     6879

   y gentilmente                   13          78       33     1452       53      3607   73     7134
                                                        34     1554       54      3780   74     7479
   compartidos por el              14
                                   15
                                               83
                                               98       35     1628       55      3892   75     7805
   Prof. Roberto Tait              16         110       36     1715       56      4003   76     8068
                                   17         119       37     1795       57      4127   77     8371
                                   18         128       38     1894       58      4285
                                   19         158       39     1975       59      4428
                                   20         266       40     2142       60      4532

Mg. Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2023                         55

---

<!-- Page 56 -->

Aproximación de Grado 10
              −13   10     −11   9    −9   8       −6   7      −4   6      −2   5       −1   4     3      3
p10 (x )=−4.1⋅10 ⋅x +7.2⋅10 ⋅x +3.56⋅10 ⋅x −1.86⋅10 ⋅x +1.95⋅10 ⋅x −1.01⋅10 ⋅x +2.84⋅10 ⋅x −4.26⋅x +31.9⋅x −96.6⋅x+ 84.5




   Mg. Ing. Francisco A. Lizarralde             Facultad de Ingeniería - UNMDP - 2023                            56

---

<!-- Page 57 -->

Valor Medio Cuadrático                                               (RMS)
Una vez calculados los coeficientes del polinomio de
aproximación de orden n, podemos calcular su Valor
Medio Cuadrático.




                                                    
                                                         M

                                                        ∑      2
                                                                k
                                                        k =1
                                    RMS =
                                                          M

El Valor Medio Cuadrático, o Error Medio Cuadrático,
mide el ”ajuste” del polinomio con referencia a los datos
únicamente.
 Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2023           57

---

<!-- Page 58 -->

Varianza al cuadrado
Una vez calculados los coeficientes del polinomio de
aproximación de orden n, podemos calcular su varianza
al cuadrado.
                                                         M

                                                       ∑       2
                                                                k
                                    2                   k =1
                                    n =
                                                    M −n−1


Este valor no sólo mide cuánto se aproxima el polinomio
a los datos, sino que tiene en cuenta el esfuerzo
computacional involucrado.
Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2023   58

---

<!-- Page 59 -->

Aplicaciones de Mínimos Cuadrados

 Sirven para aproximar grandes conjuntos de puntos,
 pudiendo elegir el grado del polinomio aproximante.


 Esto permite obtener un modelo matemático
 simplificado del fenómeno representado por los datos.


 Como el criterio de aproximación del método se basa
 en minimizar el error entre los datos y el aproximante,
 es posible que dicho polinomio, no           coincida
 exactamente con ninguno de los puntos dato.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   59

---

<!-- Page 60 -->

PREGUNTAS ...




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   60
