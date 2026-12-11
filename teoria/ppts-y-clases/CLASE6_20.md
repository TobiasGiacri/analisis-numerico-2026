<!-- Source: CLASE6_20.pdf -->

<!-- Page 1 -->

Análisis Numérico para Ingeniería

        Clase Nro. 6




                                                    “Dímelo y lo olvidaré,
                                                    enséñame y lo recordaré,
                                                    involúcrame y lo aprenderé.”

                                                               Benjamin Franklin


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020            1

---

<!-- Page 2 -->

Temas a tratar en esta clase :
             Normas Vectoriales y Matriciales

             Análisis de Sensibilidad de Sistemas Lineales

             Número de Condición

             Estimación del Error Relativo de la Solución

             Método de Jacobi
             Método de Gauss-Seidel
             Análisis de Convergencia de Jacobi
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   2

---

<!-- Page 3 -->

Qué son las Normas Vectoriales y Matriciales ?

  El concepto de norma de una matriz o vector es una
  generalización del concepto de valor absoluto o de
  módulo de un número complejo.

  Las normas nos permiten calcular una magnitud
  asociada a vectores o matrices.

  Los vectores y matrices, a diferencia de los
  números escalares, están constituidos por varios
  elementos. Por lo tanto, como no es posible
  comparar directamente dos vectores o dos
  matrices, lo que se puede hacer es comparar sus
  normas.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   3

---

<!-- Page 4 -->

Propiedades de las Normas Vectoriales

       Para que una norma vectorial sea considerada como tal,
       debe cumplir lo siguiente:



                                                            n
    1)        ∥x∥≥0                     ∀ x ∈R
    2)        ∥x∥=0                     ⇔ x es el vector nulo
                                                          n
    3)        ∥⋅x∥=∣∣⋅∥x∥             ∀ ∈R y x∈R
                                                       n
    4)        ∥x y∥≤∥x∥∥ y∥           ∀ { x , y }∈ R


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   4

---

<!-- Page 5 -->

Algunas Normas Vectoriales
      Norma Infinito ó Norma M


                                  ∥x∥M =máx ∣xi∣
                                             1≤i≤n




      Norma Euclidiana ó Norma E

                                                   n
                                  ∥x∥E = ∑ xi    i=1
                                                           2



Mg.Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2020   5

---

<!-- Page 6 -->

Propiedades de las Normas Matriciales
        Para que una norma matricial sea considerada como tal,
        debe cumplir lo siguiente:


                                                               nxn
    1)       ∥ A∥≥0                       ∀ A ∈R
    2)       ∥ A∥=0                       ⇔ A es la matriz nula
                                                             nxn
    3)       ∥⋅A∥=∣∣⋅∥ A∥               ∀ ∈R y A∈R
                                                         nxn
    4)       ∥ AB∥≤∥A∥∥B∥               ∀ { A , B }∈ R
                                                         nxn
    5)       ∥ A⋅B∥≤∥A∥⋅∥B∥               ∀ { A , B }∈ R

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   6

---

<!-- Page 7 -->

Henri León Lebesgue
   Nació el 28 de Junio de 1875 en
   Beauvais, Francia.
   Definió la integral de Lebesgue, que
   generaliza la noción de la integral de
   Riemann extendiendo el concepto de
   área bajo una curva para incluir
   funciones discontínuas.
   En 1905 presentó una discusión
   sobre las condiciones de Lipschitz
   que Jordan habían utilizado para
   asegurar que f(x) es la suma de su
   serie de Fourier.
   Falleció el 26 de Julio de 1941 en
   Paris, Francia
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   7

---

<!-- Page 8 -->

Algunas Normas Matriciales
       Norma Infinito ó Norma M

                                                           n
                                  ∥A∥M = máx ∑ ∣aij∣
                                            1≤i≤m        j=1




       Norma L

                                                           m
                                   ∥A∥L= máx ∑ ∣aij∣
                                             1≤ j≤n       i=1


Mg.Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2020   8

---

<!-- Page 9 -->

Norma de Frobenius
       Posee una forma muy similar a la norma euclidiana
       para vectores




                                               m        n

                                          √
                                  ∥ A∥F = ∑ ∑ ∣ai , j∣
                                              i=1 j=1
                                                                        2




Mg.Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2020   9

---

<!-- Page 10 -->

Sensibilidad
       Se considera que un Sistema de Ecuaciones Lineales es sensible, si
       al modificar alguno de los coeficientes de la matriz ó de los términos
       independientes, la solución varía, pero en una proporción mayor.

      Consideremos el siguiente Sistema:

                                       3.02 −1.05  2.53 x 1
                                  [                                     ][ ] [ ]
                                                               −1.61
                                       4.33  0.56 −1.78 ⋅ x 2 = 7.23
                                      −0.83 −0.54  1.47 x 3    −3.38


                                                           1
                                      Solución:         x= 2
                                                          −1[ ]
Mg.Ing. Francisco A. Lizarralde                   Facultad de Ingeniería - UNMDP - 2020   10

---

<!-- Page 11 -->

Sensibilidad (II)
      Si ahora modificamos levemente uno de los coeficientes de la matriz.


                                   3.00                2.53 x 1
                             [                                 ][ ] [ ]
                                          −1.05                    −1.61
                                   4.33    0.56       −1.78 ⋅ x 2 = 7.23
                                  −0.83   −0.54        1.47 x 3    −3.38




                                               1.12767729
                            Solución:
                                                [
                                            x= 6.52208910
                                               0.73326549            ]
Mg.Ing. Francisco A. Lizarralde             Facultad de Ingeniería - UNMDP - 2020   11

---

<!-- Page 12 -->

Sensibilidad (III)
             La perturbación introducida en el sistema es:



      ∥[    3.02 −1.05 2.53
            4.33
                                3.00 −1.05 2.53
                  0.56 −1.78 − 4.33
           −0.83 −0.54 1.47                ] [
                                      0.56 −1.78
                               −0.83 −0.54 1.47                                      ]∥
                                                                                      M
                                                                                          =0.02




                                  La variación de la solución es:

                           1.12767729    1

                     ∥[    6.52208910 −
                           0.73326549
                                         2
                                        −1 ] [ ]∥            M
                                                                 =4.52208910


Mg.Ing. Francisco A. Lizarralde              Facultad de Ingeniería - UNMDP - 2020                12

---

<!-- Page 13 -->

Sensibilidad (IV)
         Una modificación de menos del 0,3 %, en la matriz A

                           *
             ∥ A− A ∥M              0.02
                                  =      = 0.0029985 = 0.29985 %
                  ∥ A∥M             6.67



                  Produjo una variación del 226 %, en la solución.


      ∥X− X *∥M              4.52208910
                           =            = 2.26104455 = 226.104455 %
          ∥X∥M                    2

Mg.Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2020   13

---

<!-- Page 14 -->

Ejemplo gráfico de sensibilidad (I)
                                                                 Recta
                                                                  Incertidumbre
                                                                  de los datos
        Incertidumbre
        de la solución




                                         Intersección




                                  Incertidumbre
                                  de la solución

Mg.Ing. Francisco A. Lizarralde            Facultad de Ingeniería - UNMDP - 2020   14

---

<!-- Page 15 -->

Ejemplo gráfico de sensibilidad (II)
                                                                  Recta
                                                                  Incertidumbre
                                                                  de los datos
           Incertidumbre
           de la solución




                                            Intersección




                                  Incertidumbre
                                  de la solución

Mg.Ing. Francisco A. Lizarralde            Facultad de Ingeniería - UNMDP - 2020   15

---

<!-- Page 16 -->

Número de Condición
 Cuando un sistema es muy sensible, pequeñas perturbaciones en la
 matriz A, o en el vector de términos independientes, provocan grandes
 cambios en la solución. Este fenómeno está a menudo asociado con un
 elevado número de condición de la matriz A.

                  Número de Condición de una Matriz

                                  Cond  A=∥ A∥⋅ A ∥
                                                 ∥ −1




                  Y se cumple que:


                                  1=∥I∥⋅∥I −1∥≤Cond  A
Mg.Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2020   16

---

<!-- Page 17 -->

Análisis de Sensibilidad
 Analizaremos la sensibilidad de un sistema en el cuál, los coeficientes
 de A y de b están levemente perturbados.


                        ( A+ Δ A)⋅( X+ Δ X )=(b+ Δ b)



 Si las perturbaciones            ∥Δ A∥         y       ∥Δ b∥                son pequeñas




                    Se espera que    ∥Δ X∥              también lo sea.

Mg.Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2020                  17

---

<!-- Page 18 -->

Caso I - Perturbación solo en b
                                  A⋅( X +Δ X )=(b + Δ b)
  Distribuyendo el producto, obtenemos:

                                                                                −1
                   A⋅X + A⋅Δ X =b+ Δ b ⇒ Δ X= A ⋅Δ b
   Aplicando propiedades de las normas, tenemos:

                                    ∥Δ X∥ ≤ A ∥⋅∥Δ b∥
                                            ∥ −1


                                     ∥b∥        ≤          ∥ A∥⋅∥X∥
    Y multiplicando miembro a miembro, obtenemos:


                            ∥Δ X∥⋅∥b∥≤∥ A ∥⋅∥ A∥⋅∥Δ b∥⋅∥X∥
                                                −1


Mg.Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2020        18

---

<!-- Page 19 -->

Caso I - Perturbación solo en b
          Reemplazamos por la definición de Cond(A):


                             ∥Δ X∥⋅∥b∥≤Cond ( A)⋅∥Δ b∥⋅∥X∥


                                  Y finalmente reordenamos, para obtener:


                                       ∥Δ X∥            ∥Δ b∥
                                             ≤Cond ( A)⋅
                                        ∥ X∥             ∥b∥

Mg.Ing. Francisco A. Lizarralde             Facultad de Ingeniería - UNMDP - 2020   19

---

<!-- Page 20 -->

Caso II - Perturbación solo en A
     Si la perturbación sólo se produce en los elementos de la matriz A:


                                  ( A+ Δ A)⋅( X+ Δ X )=b



              Mediante un razonamiento similar al anterior, obtenemos:


                                  ∥Δ X∥            ∥Δ A∥
                                        ≤Cond ( A)⋅
                                   ∥ X∥             ∥ A∥
Mg.Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2020   20

---

<!-- Page 21 -->

Caso III - Perturbación en A y b.
    Si la perturbación se produce tanto en los elementos de la matriz A,
    como en los elementos del vector b :


                           ( A+ Δ A)⋅( X+ Δ X )=(b+ Δ b)


       La cota de error relativo queda dada por la siguiente expresión:


         ∥Δ X∥                    Cond ( A)      ∥Δ A∥ ∥Δ b∥
          ∥ X∥
               ≤
                             1−Cond ( A)⋅
                                               ⋅
                                         ∥Δ A∥ ∥ A∥
                                                      +
                                                        ∥b∥[                  ]
                                          ∥ A∥
Mg.Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020       21

---

<!-- Page 22 -->

Sensibilidad de Sistemas
                   Cota de Error Relativo de la Solución

         ∥Δ X∥                    Cond ( A)      ∥Δ A∥ ∥Δ b∥
          ∥ X∥
               ≤
                             1−Cond ( A)⋅
                                               ⋅
                                         ∥Δ A∥ ∥ A∥
                                                      +
                                                        ∥b∥[                  ]
                                          ∥ A∥

        Tener en cuenta que
        para que la expresión                                    1
        anterior sea válida
                                                       ∥Δ A∥ <
        debe cumplirse que :
                                                               ∥A ∥
                                                                 −1



Mg.Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020       22

---

<!-- Page 23 -->

Carl Gustav Jakob Jacobi
   Nació el 10 de diciembre de 1804
   en Postdam, Alemania.
   Contribuyó en diversos campos
   de la matemática, principalmente
   en el área de las funciones
   elípticas, álgebra, teoría de
   números        y      ecuaciones
   diferenciales.
   Fue un destacadísimo pedagogo,
   considerándosele el profesor más
   estimulante de su tiempo.
   Falleció el 18 de febrero de 1851
   en Berlin, Alemania
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   23

---

<!-- Page 24 -->

Métodos Iterativos

     Un método iterativo es un método que va calculando
     progresivamente aproximaciones a la solución de un
     problema.

     Cada aplicación del método, se denomina iteración y se
     espera que la solución obtenida sea más aproximada
     que la de la iteración anterior.

     Este proceso se repite hasta que se satisfaga cierta
     condición con respecto a la exactitud del resultado.


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   24

---

<!-- Page 25 -->

Métodos Iterativos                                                  (continuación)

    A diferencia de los métodos directos, los métodos
    iterativos, no finalizan luego de una secuencia finita de
    pasos, sino que se puede interrumpir el proceso, una vez
    alcanzada la exactitud deseada en la solución.

    Los métodos iterativos se utilizan cuando no se conoce
    un método para obtener la solución en forma exacta, o
    su obtención requiere de mucho esfuerzo de cálculo.

    También se utilizan cuando una respuesta aproximada
    es suficiente, y cuando el número de iteraciones es
    relativamente reducido.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020              25

---

<!-- Page 26 -->

Método Iterativo de Jacobi
   Partiendo    del               A⋅x=b
   Sistema original



   Sustituimos A por:             A=CD ⇒ CD⋅x=b

   Donde D es una
   matriz que contiene
   sólo los elementos
                                  C⋅xD⋅x=b
   de la diagonal de A

                                   −1                   −1                −1
                                  D ⋅C⋅xD ⋅D⋅x=D ⋅b

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020        26

---

<!-- Page 27 -->

Método Iterativo de Jacobi (II)
                                  −1           −1                   −1
                           D ⋅C⋅xD ⋅D⋅x=D ⋅b

         Sustituyendo D.D-1, por la matriz identidad, nos queda:

                                        −1                         −1
                                       D ⋅C⋅xI⋅x=D ⋅b


           Y finalmente, reordenando
                                             −1                    −1
                                       x=−D ⋅C⋅xD ⋅b
Mg.Ing. Francisco A. Lizarralde              Facultad de Ingeniería - UNMDP - 2020   27

---

<!-- Page 28 -->

Método Iterativo de Jacobi (III)
                                         −1                 −1
                                  x=−D ⋅C⋅xD ⋅b


                        Renombrando a los productos obtenidos

                                    −1                            −1
                          B=−D ⋅C              y       Z=D ⋅b

                                         Nos queda:

                                     x=B⋅xZ
Mg.Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2020   28

---

<!-- Page 29 -->

Método Iterativo de Jacobi (IV)
          Partiendo de la siguiente expresión:


                                        x=Z +B⋅x


           Y aplicando un esquema iterativo, de la forma:


                                      (k +1)                  (k )
                                  x            =Z +B⋅x


           Podremos obtener la solución del sistema, siempre y cuando
           dicho esquema resulte convergente.
Mg.Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2020   29

---

<!-- Page 30 -->

Método Iterativo de Jacobi
  Otra forma de escribir el esquema iterativo de Jacobi, es la siguiente:


                                                   n
                                    k1   b i       aij k 
                                  xi      =     − ∑ ⋅x j
                                            aii   j=1 aii
                                                           j≠i



     Y sacando el denominador como factor común, nos queda:

                                                                 n
                                          1
                           x   i
                                k1

                                               [
                                        = ⋅ bi − ∑ aij⋅x j
                                         aii     j=1
                                                          k


                                                              j≠i
                                                                                    ]
Mg.Ing. Francisco A. Lizarralde             Facultad de Ingeniería - UNMDP - 2020       30

---

<!-- Page 31 -->

Algoritmo de Jacobi
             SUBROUTINE jacobi(a, b, x, tol, max_iter)
             ! Subrutima de Jacobi

             REAL(8), INTENT(IN), DIMENSION(:,:) :: a
             REAL(8), INTENT(IN), DIMENSION(:) :: b
             REAL(8), INTENT(INOUT), DIMENSION(:) :: x
             REAL(8), INTENT(INOUT) :: tol
             INTEGER, INTENT(INOUT) :: max_iter
             REAL(8) error
             INTEGER iter, n, i, j
             REAL(8), ALLOCATABLE :: x_ant(:)

             n = SIZE(a,DIM=1)
             ALLOCATE(x_ant(n))

             iter = 0                                                   Sique en la
                                                                      próxima página
             error = tol
Mg.Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2020               31

---

<!-- Page 32 -->

Algoritmo de Jacobi
                    DO WHILE ((iter < max_iter) .AND. (tol <= error))
                     x_ant = x
                     DO i=1, n
                       x(i) = b(i)
                       DO j=1, i-1
                          x(i) = x(i) – a(i,j) * x_ant(j)
                       ENDDO
                       DO j=i+1, n
                          x(i) = x(i) – a(i,j) * x_ant(j)
                       ENDDO
                       x(i) = x(i) / a(i,i)
                     ENDDO
                     iter = iter + 1

                    ! Calcula el error como la norma de la diferencia
                    ! de dos iterados sucesivos
                      error = norma_m_v(x_ant - x)
                    ENDDO
                    max_iter = iter
                    END SUBROUTINE jacobi
Mg.Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2020   32

---

<!-- Page 33 -->

Philipp Ludwig von Seidel

 Nació el 23 de octubre de 1821
 en Zweibrücken, Alemania.
 Astrónomo y matemático alemán,
 descompuso la aberración
 monocromática de primer orden
 en cinco aberraciones
 constituyentes, las cuales son
 comúnmente llamadas ”Las cinco
 aberraciones de Seidel”.
 Falleció el 13 de agosto de 1896
 en Múnich, Alemania.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   33

---

<!-- Page 34 -->

Método Iterativo de Gauss-Seidel
El método iterativo de Gauss-Seidel, es una mejora del método de Jacobi


                                                                n
                                          1
                           x   i
                                k1

                                               [
                                        = ⋅ bi − ∑ aij⋅x j
                                         aii     j=1
                                                          k


                                                              j≠i
                                                                                    ]
   Podemos re-escribir el esquema anterior de la siguiente manera:


                                            i−1                             n
       x   i
            k1       1
                                   [     k 
                      = ⋅ b i − ∑ aij⋅x j − ∑ aij⋅x j
                       aii      j=1           j=i1
                                                     k 
                                                                                        ]
Mg.Ing. Francisco A. Lizarralde             Facultad de Ingeniería - UNMDP - 2020           34

---

<!-- Page 35 -->

Método Iterativo de Gauss-Seidel
                                       i−1                             n
        x   i
             k1       1
                                  [       k 
                       = ⋅ b i − ∑ aij⋅x j − ∑ aij⋅x j
                        aii      j=1           j=i1
                                                      k 
                                                                                  ]
    Como al calcular la incógnita i (para i=2, 3, ...,n) en la iteración
    (k+1), ya conocemos los valores de las incógnitas (x1, x2, …, xi-1 )
    correspondientes a dicha iteración, podemos utilizarlas en el cálculo,
    en lugar de los valores de la iteración anterior (k).


                                       i−1                                    n
        x   i
             k1       1
                                  [
                       = ⋅ b i − ∑ aij⋅x j
                        aii      j=1
                                          k 1
                                                 − ∑ aij⋅x j
                                                   j=i1
                                                            k 
                                                                                      ]
Mg.Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020               35

---

<!-- Page 36 -->

Implementación de Gauss-Seidel
             SUBROUTINE gauss_seidel(a, b, x, tol, max_iter)
             ! Subrutima de Gauss Seidel

             REAL(8), INTENT(IN), DIMENSION(:,:) :: a
             REAL(8), INTENT(IN), DIMENSION(:) :: b
             REAL(8), INTENT(INOUT), DIMENSION(:) :: x
             REAL(8), INTENT(INOUT) :: tol
             INTEGER, INTENT(INOUT) :: max_iter
             REAL(8) error
             INTEGER iter, n, i, j


             iter = 0
                                                                        Sique en la
             error = tol                                              próxima página

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020                36

---

<!-- Page 37 -->

Implementación de Gauss-Seidel
                   DO WHILE ((iter < max_iter) .AND. (tol <= error))
                    DO i=1, n
                     x(i) = b(i)
                     DO j=1, i-1
                        x(i) = x(i) – a(i,j) * x(j)
                     ENDDO
                     DO j=i+1, n
                        x(i) = x(i) – a(i,j) * x(j)
                     ENDDO
                     x(i) = x(i) / a(i,i)
                    ENDDO

                     iter = iter + 1

                   ! Calcula el error como la norma del residuo
                     error = norma_m_v(MATMUL(a,x) - b)
                   ENDDO

                   max_iter = iter
                   END SUBROUTINE gauss_seidel
Mg.Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2020   37

---

<!-- Page 38 -->

Detención del proceso iterativo
   Existen diferentes formas de medir el acercamiento a la solución:



    Medida 1:
                                          ∥X k −X k −1∥
                                                             
                                              ∥X ∥k 




                                   k                   k 
    Medida 2:                     ∥r ∥ = ∥A⋅X −b∥  

Mg.Ing. Francisco A. Lizarralde             Facultad de Ingeniería - UNMDP - 2020   38

---

<!-- Page 39 -->

Convergencia en Jacobi
    Una matriz se considera estrictamente diagonalmente
    dominante, si se cumple que:


                                      n
                             |aii| > ∑ |aij|             para i=1, 2, …,n
                                     j=1
                                     j≠i




  sea       x = [ x 1, x 2 ,, x n ]        la solución del sistema            A⋅x=b

Mg.Ing. Francisco A. Lizarralde            Facultad de Ingeniería - UNMDP - 2020           39

---

<!-- Page 40 -->

Convergencia en Jacobi
                                                         n
                         1
                  x i =
                         aii
                            ⋅ bi − ∑ aij⋅x j
                                   j=1       [       j≠i
                                                                       ]    para i=1, 2,, n




     La solución aproximada en la iteración k, es :
                                      k         k        k           k
                                  x          = [ x , x ,, x
                                                  1          2             n     ]
      Por lo tanto, el error de la componente i, en la iteración k, es :

                                  k                    k 
                             ∈    i          = x i−x    i          para i=1, 2,, n

Mg.Ing. Francisco A. Lizarralde                   Facultad de Ingeniería - UNMDP - 2020        40

---

<!-- Page 41 -->

Convergencia en Jacobi
    Dado el esquema iterativo de Jacobi:

                                                             n
                                          1
                          xi     k 

                                               [
                                        = ⋅ b i − ∑ aij⋅x j
                                         aii      j=1
                                                            k −1


                                                            j≠i
                                                                                       ]
     Escribimos el error de la componente i, en la iteración k, es:


                                                    n                                       n
                                    1                   1
  ∈  k 
     i      = x i −x     k 
                          i
                                   aii     [
                                           j=1
                                                   j≠i
                                                       aii       ] [
                                  = ⋅ bi − ∑ aij⋅x j − ⋅ bi − ∑ aij⋅x jk−1
                                                               j=1
                                                                                           j≠i
                                                                                                 ]
Mg.Ing. Francisco A. Lizarralde                Facultad de Ingeniería - UNMDP - 2020             41

---

<!-- Page 42 -->

Convergencia en Jacobi
      Tomando al denominador como factor común, nos queda:


                                                       n                  n
                 ∈(k)
                  i   = x    (k )
                        ̄i i =
                          −x
                                           −1
                                           aii
                                               ⋅
                                                  [    a
                                                      j=1
                                                      j≠i
                                                         ⋅ x  − a
                                                      ∑ ij ̄ j ∑ ij j
                                                                  ⋅x  (k−1)

                                                                         j=1
                                                                         j≠i
                                                                                          ]
     Y reordenando los elementos de la sumatoria, obtenemos:


                                       n                                             n
     ∈i = ̄x i −xi =
      (k )       (k ) −1
                      aii
                          ⋅
                                  [   j=1
                                      j≠i
                                          a
                                      ∑ ij j j
                                            ⋅( x
                                               ̄ −x (k−1)
                                                          ) =
                                                              −1
                                                              a ii ] [
                                                                   ⋅
                                                                     j=1
                                                                         a
                                                                     ∑ ij j⋅∈(k−1)


                                                                                    j≠i
                                                                                              ]
Mg.Ing. Francisco A. Lizarralde             Facultad de Ingeniería - UNMDP - 2020                 42

---

<!-- Page 43 -->

Convergencia en Jacobi
     Si llamamos Єmáx al máximo error producido en sus distintas
     componentes, tenemos:

                                   n                                    n
              1                1
          (k )          (k−1)

                              ∣            (k−1)

                                                  ∣    (k −1)
      ∣∈ ∣ = a ⋅ ∑ aij⋅∈ j ≤ a ⋅ ∑ ∣aij∣⋅∣∈máx ∣ ≤ δ⋅∣∈máx ∣
          i
             ∣ ii∣ j=1        ∣ ii∣ j=1
                                  j≠i                                  j≠i




       Y si denominamos delta a la componente de mayor valor absoluto,
       tenemos:
                                             n            n             n                 n−1




                         = máx

Mg.Ing. Francisco A. Lizarralde
                                        {   ∑ ∣a1j∣ ∑ ∣a 2j∣ ∑ ∣a3j∣
                                            j=2


                                             ∣a11∣
                                                      ,
                                                          j=1
                                                          j≠2

                                                           ∣a22∣
                                                                   ,
                                                                       j=1
                                                                       j≠3

                                                                         ∣a33∣
                                                                                 ,,

                                                  Facultad de Ingeniería - UNMDP - 2020
                                                                                          ∑ ∣anj∣
                                                                                          j=1


                                                                                           ∣ann∣
                                                                                                    }   43

---

<!-- Page 44 -->

Convergencia de Jacobi
    Vemos entonces que para que el método resulte convergente, el
    error deberá ir decreciendo, conforme avancen las iteraciones.
    Y para que ello suceda deberá cumplirse que δ < 1.

                        Y para que δ < 1 deberá cumplirse que:


                                  n

                              ∑ ∣aij∣∣aii∣       para i=1, 2,, n
                                  j=1
                                  j≠i




               Es decir, la matriz debería ser
        estrictamente diagonalmente dominante.
Mg.Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2020   44

---

<!-- Page 45 -->

Ejemplo de Aplicación
                          −8.26         1.26      5.30        1.02       0.04

                       A=
                            [
                           0.96
                           1.28
                           3.60
                           2.04
                                      −12.03
                                        2.90
                                        1.26
                                        1.17
                                                  −3.6
                                                −12.81
                                                 −1.62
                                                 −2.31
                                                              2.54
                                                              2.49
                                                              8.67
                                                              0.30
                                                                         0.60
                                                                        −1.03
                                                                        −1.10
                                                                        −9.67
                                                                                  ]
                                                              Valores Iniciales

                        0.02                                                1.0

                    b=
                         [ ]
                       −3.21
                        0.24
                        1.68
                       −5.59
                                                                           []
                                                                            1.0
                                                                      x 0 = 1.0
                                                                            1.0
                                                                            1.0


                                  Cota de error : 10-10
Mg.Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2020       45

---

<!-- Page 46 -->

Diferencia relativa entre dos iteraciones




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   46

---

<!-- Page 47 -->

Valor del Residuo




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   47

---

<!-- Page 48 -->

Comparación entre métodos

Cantidad de operaciones para resolver un Sistema de n
Ecuaciones Lineales con n >> 1.


        Métodos Directos : Cantidad de Operaciones = (O) n3 / 3.


        Métodos Indirectos : Cantidad de Operaciones = (O) n2.


        Métodos Indirectos adaptados a matrices muy ralas :
        Cantidad de Operaciones = (O) n


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   48

---

<!-- Page 49 -->

Ventajas de los Métodos indirectos
     Necesitan una menor cantidad de operaciones
     que los métodos directos para resolver
     sistemas grandes.

     La solución se obtiene a partir del refinamiento
     de los valores iniciales propuestos, por lo tanto,
     son auto-correctivos.

     Son mucho menos sensibles a los errorres
     acumulativos por redondeo, que los métodos
     directos.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   49

---

<!-- Page 50 -->

Método de Relajación (SOR)
  Los métodos SOR (Succesive Over Relaxation) se
  crearon para acelerar la convergencia de Gauss-
  Seidel, sobre todo para cálculos manuales.
  A partir del esquema de Gauss-Seidel, podemos
  reescribir la expresión como:


                                              i−1                              n
  x   i
       (k+ 1)         1     (k )
                                   [
                 = x + ⋅ b i − ∑ aij⋅x j
                      aii  i
                               j=1
                                        (k + 1)
                                                − ∑ aij⋅x j
                                                  j=i
                                                           (k )
                                                                                   ]
                                               Residuo en la iteración k
Mg.Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2020       50

---

<!-- Page 51 -->

Método de Relajación (SOR)
                                                      i−1                               n
 x   i
      (k+ 1)         1     (k )
                = x + ⋅ b i − ∑ aij⋅x j
                     aii  i
                              j=1
                                         [
                                       (k + 1)
                                               − ∑ aij⋅x j
                                                 j=i
                                                          (k )
                                                                                            ]
                                                    Es el residuo en la iteración k

  Por lo que nos queda como:

                                                                      (k )
                                       (k +1)             (k )     r i
                                  x   i         = x      i       +
                                                                    aii
Mg.Ing. Francisco A. Lizarralde                 Facultad de Ingeniería - UNMDP - 2020       51

---

<!-- Page 52 -->

Método de Relajación (SOR)
 Una de las estrategias para acelerar la convergencia consiste
 en hacer cero la componente de mayor valor absoluto del
 residuo.

 Sin embargo, Southwell y sus colaboradores pronto
 observaron que llevar a cero a la componente máxima del
 residuo, era menos eficiente que ”relajarlo” a un valor más
 allá de cero (sobre-relajación), pues una componente nula del
 residuo, puede hacer crecer a las demás componentes.

 Partiendo de la expresión de Gauss Seidel, y afectando
 al residuo por un valor ω se puede obtener una mejora
 en la velocidad de convergencia.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   52

---

<!-- Page 53 -->

Método de Relajación (SOR)
  Se puede demostrar que si el valor de ω mayor a 2
  el método diverge.

  Si el valor de ω es menor a 2 y mayor a 1 se denomina
  sobre-relajación y si es menor a 1 sub-relajación.


                                                                          (k )
                                       (k +1)           (k )     ω⋅r     i
                                  x   i         = x    i       +
                                                                  aii


Mg.Ing. Francisco A. Lizarralde                  Facultad de Ingeniería - UNMDP - 2020   53

---

<!-- Page 54 -->

Método de Relajación (SOR)




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   54

---

<!-- Page 55 -->

Preguntas . . .




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   55
