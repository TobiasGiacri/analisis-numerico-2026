<!-- Source: CLASE5_25.pdf -->

<!-- Page 1 -->

Análisis Numérico para Ingeniería

        Clase Nro. 5




                                                       “Por desgracia no se
                                                       puede explicar lo que es
                                                       Matrix. Tienes que verlo
                                                       con tus propios ojos.”

                                                                          Morpheus

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2025              1

---

<!-- Page 2 -->

Temas a tratar en esta clase :
         Método de Triangulación de Gauss
         Método de Diagonalización de Gauss-Jordan
         Tácticas de Pivoteo
         Inversión de una Matriz
         Refinamiento Iterativo de la Solución
         Método de Thomas
         Factorización de Crout

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2025   2

---

<!-- Page 3 -->

Algunos tipos de Matrices
                     Matriz Densa
                     Matriz Rala
                     Matriz Triangular Inferior
                     Matriz Triangular Superior
                     Matriz Diagonal
                     Matriz Tri-Diagonal
                     Matriz de Banda
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2025   3

---

<!-- Page 4 -->

Matrices Densas


Las matrices
densas tienen
pocos
elementos
nulos.


Mg.Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2025   4

---

<!-- Page 5 -->

Matrices poco densas (Ralas)


    En las matrices
    ralas o poco
    densas, la
    mayoría de sus
    valores son
    nulos.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2025   5

---

<!-- Page 6 -->

Sistema Triangular Inferior
    Dado el siguiente Sistema Triangular Inferior



                             [                               ][ ] [ ]
                                  a11   0       0        0   x1  b1
                                  a21   a22     0        0   x2  b2
                                                            ⋅ =
                                  a31   a32     a33      0   x3  b3
                                  a41   a 42    a 43     a44 x 4 b4


      Su solución se obtiene por sustitución progresiva:
                                                   i−1
                                               bi −∑ aik⋅x k
                  b1                               k=1
             x 1=                  ; x i=                             ;    i=2,3 ,, n
                  a11                                  aii
Mg.Ing. Francisco A. Lizarralde                   Facultad de Ingeniería - UNMDP - 2025   6

---

<!-- Page 7 -->

Sistema Triangular Superior
 Dado el siguiente Sistema Triangular Superior



                                  [                           ][ ] [ ]
                                      a11   a12   a13     a14 x 1 b1
                                      0     a22   a23     a24 x 2 b2
                                                             ⋅ =
                                      0     0     a33     a34 x 3 b3
                                      0     0     0       a44 x 4 b4


    Su solución se obtiene por sustitución regresiva:
                                                    n
                                            bi − ∑ aik⋅x k
               bn                                 k=i1
           xn=                    ; xi=                                ;    i=n−1, n−2, ,1
               ann                                  aii
Mg.Ing. Francisco A. Lizarralde                   Facultad de Ingeniería - UNMDP - 2025       7

---

<!-- Page 8 -->

Sistema Diagonal
      Dado el siguiente Sistema Diagonal




                                  [                                ][ ] [ ]
                                      a11   0        0        0    x1  b1
                                      0     a22      0        0    x2  b2
                                                                  ⋅ =
                                      0     0        a 33     0    x3  b3
                                      0     0        0        a 44 x 4 b4


        Su solución se obtiene como:
                           b1                  b2                   b3                      b4
                      x 1=              ; x 2=                ; x3=                  ; x 4=
                           a11                 a22                  a33                     a44
Mg.Ing. Francisco A. Lizarralde                   Facultad de Ingeniería - UNMDP - 2025           8

---

<!-- Page 9 -->

Ejemplos de aplicación
    1) Las plantas con la presencia del sol convierten durante su proceso de
    fotosíntesis, el dióxido de carbono y el agua en glucosa y oxígeno.
    Simbólicamente el proceso puede ser representado así:


       Dióxido de carbono( CO2 ) + Agua( H2O ) → Glucosa( C6H12O6 ) + Oxígeno( O2 )


    2) Cuando se quema gas propano, éste se combina con oxígeno para formar
    dióxido de carbono y agua, de acuerdo con la siguiente ecuación :


        Propano( C3 H8) + Oxígeno( O2 ) → Dióxido de carbono( CO2 ) + Agua( H2O )


    En ambos casos, se pueden plantear las ecuaciones de balance, para hallar la
    solución correspondiente.

Mg.Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2025          10

---

<!-- Page 10 -->

Ejemplo de aplicación en una Red Neuronal
                Entradas

                                  Capa Oculta
Ingresos                 x1

                                                                  Salidas
Deudas                   x2                 z1

                                                                       a1      Crédito SI
Edad                     x3                 z2

                                                                       a2      Crédito NO
Monto                    x4                 z3



Vehículo                 x5
                                  b1          b2    Sesgos
Mg.Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2025           11

---

<!-- Page 11 -->

Utilización de Matrices en una Red Neuronal




                                                           []
                                                         x1


            [                                           ] [][]
                w 11 w 12 w 13 w 14               w 15 x 2 b1 h1
                w 21 w 22 w 23 w 24               w 25 ⋅ x 3 + b1 = h2
                w 31 w 32 w 33 w 34               w 35 ⋮ b1 h3
                                                         xn
   La salida Z de la capa oculta se calcula aplicando una
   función de activación no lineal sigma a la salida h.




                                   ( [ ]) [ ]
                                    h1                   z1
                                  σ h2         =         z2
                                    h3                   z3
Mg.Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2025   12

---

<!-- Page 12 -->

Notación explícita
   Notación explícita para un Sistema de Ecuaciones
   Lineales de la forma: Ax=b



                       a11 x 1 +a12 x 2 +a13 x 3 +…+ a1 n x n=b1
                       a21 x1 +a22 x 2 +a23 x 3 +…+ a2n x n=b 2
                       a31 x 1 + a32 x 2 + a33 x 3 +…+a3 n x n=b3
                       … … … … … … … … … …
                       an 1 x 1 + an 2 x 2 +an 3 x 3 +…+ ann x n=b n


Mg.Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2025   13

---

<!-- Page 13 -->

Notación Matricial
       Notación matricial para un Sistema de Ecuaciones
       Lineales de la forma: Ax=b




                       [                                     ][ ] [ ]
                           a11    a12   a13            a1n x 1     b1
                           a21    a22   a23            a2n x 2     b2
                           a31    a32   a33            a3n ⋅ x 3 = b3
                            ⋮      ⋮     ⋮     ⋱         ⋮ ⋮        ⋮
                           an1    an2   an3            ann x n     bn


Mg.Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2025   14

---

<!-- Page 14 -->

Notación Matricial
       Notación matricial para un Sistema de Ecuaciones
       Lineales de la forma: Ax=b




                       [                                     ][ ] [ ]
                           a11    a12   a13            a1n x 1     b1
                           a21    a22   a23            a2n x 2     b2
                           a31    a32   a33            a3n ⋅ x 3 = b3
                            ⋮      ⋮     ⋮     ⋱         ⋮ ⋮        ⋮
                           an1    an2   an3            ann x n     bn


Mg.Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2025   15

---

<!-- Page 15 -->

Métodos Directos
           Métodos de Resolución
                Triangulación de Gauss
                Diagonalización de Gauss-Jordan
                Método de Thomas


           Métodos de Factorización
                Factorización de Crout
                Factorización de Doolittle
                Factorización de Choleski
Mg.Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2025   16

---

<!-- Page 16 -->

Carl Freidrich Gauss
  Nació el 30 de abril de 1777 en
  Braunschweig, Alemania.
  Gauss tuvo una importante
  influencia en diversos campos de
  la matemática y es considerado
  como uno de los matemáticos
  más influyentes de la historia.
  Desarrolló temas como la teoría
  de números, estadística, análisis,
  geometría diferencial, geodesia,
  geofísica, electrostática, astrono-
  mía y óptica.
  Falleció el 23 de febrero de 1855
  en Göttingem, Alemania.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2025   17

---

<!-- Page 17 -->

Matriz Ampliada
 La matriz ampliada es una matriz que contiene los elementos
 de la matriz original junto con los elementos de los términos
 independientes, colocados como columnas adicionales.




                                                                            ∣
                                  a11   a12       a13               a1n         b1
                                  a21   a 22      a23               a2n         b2
                                  a31   a 32      a33               a3n         b3
                                   ⋮     ⋮         ⋮        ⋱         ⋮          ⋮
                                  an1   a n2      an3               ann         bn


Mg.Ing. Francisco A. Lizarralde                Facultad de Ingeniería - UNMDP - 2025   18

---

<!-- Page 18 -->

Método de Gauss (I)
                          Matriz ampliada del sistema original




                                                                        |
                                       a11    a12      a13        a14       b1
                                       a21    a22      a23        a24       b2
                                       a31    a32      a33        a34       b3
                                       a 41   a 42     a 43       a44       b4

         Objetivo Tablero 1:
         Hacer cero los elementos debajo del 1er. pivote




                                                       |
                   a11      a12      a13      a14          b1                            F1
                                                                    →       F ' 2= F2−       ⋅a
                   0        a ' 22   a ' 23   a ' 24       b '2                          a 11 21
                                                                                         F1
                   0        a ' 32   a ' 33   a ' 34       b '3     →       F ' 3 = F 3 − ⋅a 31
                                                                                         a11
                   0        a ' 42   a ' 43   a ' 44       b'4      →                    F1
                                                                            F ' 4 = F 4 − ⋅a 41
                                                                                         a11

Mg.Ing. Francisco A. Lizarralde                 Facultad de Ingeniería - UNMDP - 2025              19

---

<!-- Page 19 -->

Método de Gauss (II)
                             Resultados del Tablero 1




                                                                              |
                                      a11    a12        a13          a14           b1
                                      0      a ' 22     a ' 23       a ' 24        b '2
                                      0      a ' 32     a ' 33       a ' 34        b '3
                                      0      a ' 42     a ' 43       a ' 44        b'4

         Objetivo Tablero 2:
         Hacer cero los elementos debajo del 2do. pivote




                                                        |
               a11      a12       a13        a14            b1
               0        a ' 22    a ' 23     a ' 24         b '2                                  F '2
               0        0         a ' ' 33   a ' ' 34       b ' '3      →         F '' 3 =F '3 −
                                                                                                  a '22
                                                                                                        ⋅a ' 32

                                                                                                  F'
               0        0         a ' ' 43   a ' ' 44       b' '4       →         F '' 4 = F ' 4 − 2 ⋅a ' 42
                                                                                                  a '22

Mg.Ing. Francisco A. Lizarralde                   Facultad de Ingeniería - UNMDP - 2025                           20

---

<!-- Page 20 -->

Método de Gauss (III)
                              Resultados del Tablero 2




                                                                                   |
                                       a11     a12        a13           a14              b1
                                       0       a ' 22     a ' 23        a ' 24           b '2
                                       0       0          a ' ' 33      a ' ' 34         b ' '3
                                       0       0          a ' ' 43      a ' ' 44         b' '4

          Objetivo Tablero 3:
          Hacer cero los elementos debajo del 3er. pivote




                                                          |
            a11      a12          a13        a14              b1
            0        a ' 22       a ' 23     a ' 24           b '2
            0        0            a ' ' 33   a ' ' 34         b ' '3
                                                                                                            F ' '3
            0        0            0          a ' ' ' 44       b' ' '4       →          F ' ' ' 4 =F '' 4−
                                                                                                            a ' ' 33
                                                                                                                     ⋅a ' ' 43


Mg.Ing. Francisco A. Lizarralde                     Facultad de Ingeniería - UNMDP - 2025                                        21

---

<!-- Page 21 -->

Método de Gauss                      (Implementación)



        SUBROUTINE Gauss(matriz, term_indep)
        ! Metodo de Gauss
        REAL(8), DIMENSION(:,:), INTENT(IN) :: matriz, term_indep
        REAL(8), ALLOCATABLE, DIMENSION(:,:) :: mat_amp
        INTEGER t, fila, orden

        orden = SIZE(matriz, DIM=1)

        CALL creaMatrizAmpliada(matriz, term_indep, mat_amp)



                                                                       Sique en la
                                                                     próxima página

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2025               22

---

<!-- Page 22 -->

Método de Gauss                          (Implementación)



DO t=1, orden

 DO fila=t+1, orden
  mat_amp(fila,t+1:) = mat_amp(fila,t+1:) - mat_amp(t,t+1:)*mat_amp(fila,t) / mat_amp(t,t)
   mat_amp(fila,t) = 0.0
  ENDDO

 ENDDO

 CALL imprimeMatriz(mat_amp(:,orden+1:))

 DEALLOCATE(mat_amp)

END SUBROUTINE




Mg.Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2025            23

---

<!-- Page 23 -->

Wilhelm Jordan
   Nació el 1 de marzo de 1842
   en Ellwangen, Alemania.
   Debido a que los métodos de
   mínimos cuadrados eran muy
   importantes en topografía, una
   disciplina de gran importancia
   para su época, desarrolló el
   método conocido como Gauss-
   Jordan para resolver ese tipo
   de problemas.
   Falleció el 17 de abril de 1899
   en Hannover, Alemania.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2025   24

---

<!-- Page 24 -->

Método de Gauss-Jordan (I)
                           Matriz ampliada del sistema original




                                                                         |
                                        a11    a12      a13        a14       b1
                                        a21    a22      a23        a24       b2
                                        a31    a32      a33        a34       b3
                                        a 41   a 42     a 43       a44       b4

          Objetivo Tablero 1:
          Hacer cero los elementos debajo del 1er. pivote




                                                        |
                    a11      a12      a13      a14          b1                            F1
                                                                     →       F ' 2= F 2−      ⋅a
                    0        a ' 22   a ' 23   a ' 24       b '2                          a 11 21
                                                                                          F1
                    0        a ' 32   a ' 33   a ' 34       b '3     →       F ' 3 = F 3− ⋅a 31
                                                                                          a11
                    0        a ' 42   a ' 43   a ' 44       b'4      →                    F1
                                                                             F ' 4 = F 4 − ⋅a 41
                                                                                          a11

Mg.Ing. Francisco A. Lizarralde                 Facultad de Ingeniería - UNMDP - 2025               25

---

<!-- Page 25 -->

Método de Gauss-Jordan (II)
                        Resultados del Tablero 1




                                                                           |
                                   a11       a12         a13      a14          b1
                                   0         a ' 22      a ' 23   a ' 24       b '2
                                   0         a ' 32      a ' 33   a ' 34       b '3
                                   0         a ' 42      a ' 43   a ' 44       b'4

       Objetivo Tablero 2:
       Hacer cero los elementos encima y por debajo del 2do. pivote.




                                                          |
                                                                                               F '2
         a ' 11     0             a ' 13      a ' 14          b '1         →    F '1 = F 1 −
                                                                                               a ' 22
                                                                                                      ⋅a ' 12

         0          a ' 22        a ' 23      a ' 24          b '2
                                                                                                 F '2
         0          0             a ' ' 33    a ' ' 34        b ' '3       →    F ' '3 =F ' 3−
                                                                                                 a ' 22
                                                                                                        ⋅a ' 32

         0          0             a ' ' 43    a ' ' 44        b ' '4       →    F ' ' 4= F ' 4 −
                                                                                                 F '2
                                                                                                        ⋅a ' 42
                                                                                                 a ' 22
Mg.Ing. Francisco A. Lizarralde                          Facultad de Ingeniería - UNMDP - 2025                    26

---

<!-- Page 26 -->

Método de Gauss-Jordan (III)
                             Resultados del Tablero 2




                                                                                 |
                                  a ' 11   0           a ' 13         a ' 14         b '1
                                  0        a ' 22      a ' 23         a ' 24         b '2
                                  0        0           a ' ' 33       a ' ' 34       b ' '3
                                  0        0           a ' ' 43       a ' ' 44       b ' '4

             Objetivo Tablero 3:
             Hacer cero los elementos encima y por debajo del 3er. pivote




                                                                  |
                                                                                                           F ' '3
              a ' ' 11     0          0             a ' ' 14          b ' '1         →    F ' '1 = F ' 1 −
                                                                                                           a ' ' 33
                                                                                                                    ⋅a '13

                                                                                                           F ' '3
              0            a ' ' 22   0             a ' ' 24          b ' '2         →    F ' ' 2 =F ' 2 −
                                                                                                           a '' 33
                                                                                                                    ⋅a ' 23

              0            0          a ' ' 33      a ' ' 34          b ' '3
              0            0          0             a ' ' ' 44        b ' ' '4       →    F ' ' ' 4= F ' ' 4 −
                                                                                                                 F ' '3
                                                                                                                         ⋅a ' ' 43
                                                                                                                 a '' 33
Mg.Ing. Francisco A. Lizarralde                     Facultad de Ingeniería - UNMDP - 2025                                            27

---

<!-- Page 27 -->

Método de Gauss-Jordan (IV)
                         Resultados del Tablero 3




                                                                                 |
                             a ' ' 11   0             0             a ' ' 14         b ' '1
                             0          a ' ' 22      0             a ' ' 24         b ' '2
                             0          0             a ' ' 33      a ' ' 34         b ' '3
                             0          0             0             a ' ' ' 44       b ' ' '4

        Objetivo Tablero 4:
        Hacer cero los elementos encima del 4to. pivote




                                                                |
                                                                                                             F ' ' '4
       a ' ' ' 11     0            0               0                b ' ' '1     →       F ' ' ' 1 = F ' '1 −
                                                                                                             a ' ' ' 44
                                                                                                                        ⋅a ' ' 14

                                                                                                             F ' ' '4
       0              a ' ' ' 22   0               0                b ' ' '2     →       F ' ' ' 2= F ' ' 2−
                                                                                                             a ' '' 44
                                                                                                                        ⋅a '' 24

       0              0            a ' ' ' 33      0                b ' ' '3     →       F ' ' ' 3= F ' ' 3−
                                                                                                             F ' ' '4
                                                                                                                        ⋅a ' ' 34
                                                                                                             a ' ' ' 44
       0              0            0               a ' ' ' 44       b' ' '4
Mg.Ing. Francisco A. Lizarralde                      Facultad de Ingeniería - UNMDP - 2025                                          28

---

<!-- Page 28 -->

Método de Gauss-Jordan                                     (Implementación)



        SUBROUTINE GaussJordan(matriz, term_indep)
        ! Metodo de Gauss-Jordan
        REAL(8), DIMENSION(:,:), INTENT(IN) :: matriz, term_indep
        REAL(8), ALLOCATABLE, DIMENSION(:,:) :: mat_amp
        INTEGER t, fila, orden

        orden = SIZE(matriz, DIM=1)

        CALL creaMatrizAmpliada(matriz, term_indep, mat_amp)


                                                                       Sique en la
                                                                     próxima página


Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2025               29

---

<!-- Page 29 -->

Método de Gauss-Jordan                                          (Implementación)


DO t=1, orden

  DO fila=1, t -1
   mat_amp(fila,t+1:) = mat_amp(fila,t+1:) - mat_amp(t,t+1:)*mat_amp(fila,t) / mat_amp(t,t)
   mat_amp(fila,t) = 0.0
  ENDDO

 DO fila=t+1, orden
  mat_amp(fila,t+1:) = mat_amp(fila,t+1:) - mat_amp(t,t+1:)*mat_amp(fila,t) / mat_amp(t,t)
  mat_amp(fila,t) = 0.0
 ENDDO
ENDDO

CALL imprimeMatriz(mat_amp(:,orden+1:))

DEALLOCATE(mat_amp)

END SUBROUTINE

Mg.Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2025            30

---

<!-- Page 30 -->

Resolución Simultánea de Sistemas
    Es posible utilizar los métodos antes mencionados, para
    resolver n sistemas simultáneamente. Lo único que
    hay que hacer es agregar a la matriz ampliada los n
    vectores de términos independientes.




                                                   ∣
        a11         a12           a13   …   a1n        b1       c1      d1          …   w1
        a21         a22           a23   …   a 2n       b2       c2      d2          …   w2
        a31         a32           a33   …   a 3n       b3       c3      d3          …   w3
         ⋮           ⋮             ⋮    ⋱    ⋮         ⋮        ⋮       ⋮           ⋱   ⋮
        an1         a n2          an3   …   a nn       bn       cn      dn          …   wn

Mg.Ing. Francisco A. Lizarralde             Facultad de Ingeniería - UNMDP - 2025            31

---

<!-- Page 31 -->

Tácticas de pivoteo
      Las tácticas de pivoteo se emplean para evitar la
      amplificación de los errores producidos por
      trabajar con aritmética finita.


      Por lo tanto se busca que los elementos de mayor
      valor absoluto, se encuentren en los pivotes.


      Las estrategias de pivoteo más utilizadas son el
      pivoteo parcial por filas, o por columnas y el
      pivoteo total.
Mg.Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2025   32

---

<!-- Page 32 -->

Pivoteo parcial por filas
     Se compara el valor absoluto del elemento pivote
     con los valores absolutos de los elementos de la
     columna por debajo del elemento pivote.
     Si alguno de los elementos de la columna, por
     debajo del elemento pivote es mayor en valor
     absoluto que el elemento pivote, se intercambian la
     fila de dicho elemento con la fila del pivote.
     Se realizan las operaciones necesarias para obtener
     ceros por debajo del pivote.
     Se continúa con el siguiente pivote y se repite el
     procedimiento hasta finalizar.
Mg.Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2025   33

---

<!-- Page 33 -->

Inversión de una Matriz
     La solución del sistema A.x = v1, donde v1 es el 1er. Versor,




                                                                          ∣
                                  a11   a12    a13       …        a1n         1
                                  a21   a 22   a23       …        a2n         0
                                  a31   a 32   a33       …        a3n         0
                                   ⋮     ⋮      ⋮        ⋱         ⋮          ⋮
                                  an1   a n2   an3       …        ann         0


                                                          −1
                            equivale a :        x= A ⋅v 1
  Es decir, dicha solución es la primer columna de la inversa de la matriz A
Mg.Ing. Francisco A. Lizarralde                Facultad de Ingeniería - UNMDP - 2025   34

---

<!-- Page 34 -->

Inversión de una Matriz
     La solución del sistema A.x = v2, donde v2 es el 2do. Versor,




                                                                           ∣
                              a11       a12      a13      …        a1n         0
                              a21       a 22     a23      …        a2n         1
                              a31       a 32     a33      …        a3n         0
                               ⋮         ⋮        ⋮       ⋱         ⋮          ⋮
                              an1       a n2     an3      …        ann         0


                                                              −1
                                  equivale a :      x= A ⋅v 2

Es decir, dicha solución es la segunda columna de la inversa de la matriz A
Mg.Ing. Francisco A. Lizarralde                  Facultad de Ingeniería - UNMDP - 2025   35

---

<!-- Page 35 -->

Inversión de una Matriz
  Para hallar la inversa de una matriz por medio del método de Gauss-
  Jordan. Simplemente se ingresan tantos versores como sea el orden
  de la matriz y se aplica el método a todos los sistemas
  simultáneamente. Como la solución de cada sistema corresponde a
  cada una de las columnas de la matriz inversa, al finalizar el proceso
  de diagonalización, se obtendrá la matriz inversa completa.




                                                    ∣
              a11        a12      a13      a1n         1      0      0            0
              a21        a 22     a23      a2n         0      1      0            0
              a31        a 32     a33      a3n         0      0      1            0
               ⋮          ⋮        ⋮    ⋱    ⋮          ⋮      ⋮      ⋮         ⋱   ⋮
              an1        a n2     an3      ann         0      0      0            1
Mg.Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2025           36

---

<!-- Page 36 -->

Inversión de una Matriz
        Implementación con Gauss-Jordan

               SUBROUTINE Inversa(matriz)
               ! Calcula la inversa de una matriz, por Gauss-Jordan
               REAL(8), DIMENSION(:,:), INTENT(IN) :: matriz
               REAL(8), ALLOCATABLE, DIMENSION(:,:) :: matrizIdentidad
               INTEGER orden

               orden = SIZE(matriz, DIM=1)

                 CALL creaMatrizIdentidad(orden, matrizIdentidad)

                 CALL GaussJordan(matriz, matrizIdentidad)

                 DEALLOCATE(matrizIdentidad)

               END SUBROUTINE

Mg.Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2025   37

---

<!-- Page 37 -->

Refinamiento Iterativo (I)
      La solución exacta de un sistema
                                                                      A⋅x−b=0
      de ecuaciones lineales es:

      Como solo podemos calcular una
                                                                        *
      solución aproximada x* , nos queda                          A⋅x −b=r≠0
      un residuo r.


                                         *
                                      A⋅x −b=r
        Si restamos               -
        ambas                         A⋅x−b=0
        expresiones,
                                  ----------------
        obtenemos :
                                        *
                                  A⋅(x − x)=r                 ⇒        A⋅(Δ x)=r
Mg.Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2025        38

---

<!-- Page 38 -->

Refinamiento Iterativo (II)
   Por lo tanto podemos hallar la solución del siguiente sistema:

                                              A⋅Δ x=r

  Sin embargo, como no conocemos el valor exacto, tenemos:
                             A⋅Δ x 0 =r 0                      A⋅(x 0 −x 1 )=r 0

  Esta solución a su vez, nos permite calcular un nuevo valor xi+1

                                            x i+1=x i −Δ x i

   Con este nuevo valor de x, podemos calcular un nuevo residuo
   y compararlo con una cota establecida. Si dicha cota no se ha
   alcanzado, se repite el proceso.
Mg.Ing. Francisco A. Lizarralde               Facultad de Ingeniería - UNMDP - 2025   39

---

<!-- Page 39 -->

Refinamiento Iterativo (III)

                                  CALCULAR x* resolviendo
                                         A.x* = b




                                                                         HACER x* = x* - Δx

                                    CALCULAR r como
                                       r = Ax* - b


                                                                     CALCULAR Δx resolviendo
                                                                            A.Δx = r



                                                                SI
                                         || r || > ε

                                               NO


Mg.Ing. Francisco A. Lizarralde                        Facultad de Ingeniería - UNMDP - 2025   40

---

<!-- Page 40 -->

Llewellyn Hilleth Thomas
  Nació el 21 de octubre de 1903
  en Londres, Inglaterra.
  Realizó importantes contribu-
  ciones en el campo de la física
  atómica y cuántica
  En 1926 propuso la ”precesión
  de Thomas” para explicar las
  diferencias entre las predic-
  ciones de la teoría del acopla-
  miento del spin-órbita y las
  observaciones experimentales.
  Falleció el 20 de abril de 1992
  en Raileigh, Carolina del Norte.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2025   41

---

<!-- Page 41 -->

Método de Thomas
    El método de Thomas es una optimización
    del método de Gauss, para resolver sistemas
    cuyas matrices son tri-diagonales.




                   [                                         ][ ] [ ]
                       d1    u1   0    0           0   x1   b1
                       l1    d2   u2   0           0   x2   b2
                       0     l2   d3   u3          0   x3   b3
                       0     0    l3   d4          0 ⋅ x4 = b4
                       ⋮      ⋮    ⋮   ⋮    ⋱       ⋮    ⋮    ⋮
                       0     0    0        d n−1 un−1 x n−1 bn−1
                       0     0    0        l n−1 d n   xn   bn

Mg.Ing. Francisco A. Lizarralde             Facultad de Ingeniería - UNMDP - 2025   42

---

<!-- Page 42 -->

Variables en el método de Thomas
  Para trabajar con vectores del mismo tamaño, a los
  vectores que almacenan los valores de las diagonales
  secundarias, se los completa con un 0, según
  corresponda. Esto simplifica enormemente el algoritmo.


    u=          u1         u2     u3     u4          ...         0             Diagonal Superior
                u(1)       u(2)   u(3)   u(4)         ...       u(n)


    d=          d1         d2     d3     d4          ...        dn             Diagonal Principal
                d(1)       d(2)   d(3)   d(4)         ...       d(n)


     l=          0          l1     l2     l3         ...        ln-1           Diagonal Inferior
                l(1)       l(2)   l(3)   l(4)         ...       l(n)



Mg.Ing. Francisco A. Lizarralde                Facultad de Ingeniería - UNMDP - 2025                43

---

<!-- Page 43 -->

Implementación del método de Thomas (I)
              SUBROUTINE Thomas(u_orig, d_orig, l_orig, term_indep)
              ! Metodo de Thomas para matrices Tri-Diagonales
              REAL(8), DIMENSION(:,:), INTENT(IN) :: term_indep
              REAL(8), DIMENSION(:), INTENT(IN) :: u_orig, d_orig, l_orig
              REAL(8), DIMENSION(:,:), ALLOCATABLE :: b
              REAL(8), DIMENSION(:), ALLOCATABLE :: u, d, l
              INTEGER orden, cant_vec, i

              orden = SIZE(term_indep, DIM=1)
              cant_vec = SIZE(term_indep, DIM=2)

              ! Realiza copias del original
              ALLOCATE(u(orden), d(orden), l(orden))
              u = u_orig
              d = d_orig
              l = l_orig
              ALLOCATE(b(orden, cant_vec))
              b = term_indep                                                Sique en la
                                                                          próxima página
Mg.Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2025                44

---

<!-- Page 44 -->

Implementación del método de Thomas (II)
                          ! Aqui comienza el algoritmo
                          DO i=1, orden-1
                            u(i) = u(i) / d(i)
                            b(i,:) = b(i,:) / d(i)
                            d(i) = 1.0

                           d(i+1) = d(i+1) - l(i+1)*u(i)
                           b(i+1,:) = b(i+1,:) - l(i+1)*b(i,:)
                           l(i+1) = 0.0
                          ENDDO

                          ! Obtencion de la solucion por Sustitucion Inversa
                            b(orden,:) = b(orden,:)/d(orden)
                            DO i=orden-1, 1, -1
                             b(i,:) = b(i,:) - u(i)*b(i+1,:) / d(i)
                            END DO

                            CALL imprimeMatriz(b)

                          DEALLOCATE(u, d, l, b)
                          END SUBROUTINE
Mg.Ing. Francisco A. Lizarralde                 Facultad de Ingeniería - UNMDP - 2025   45

---

<!-- Page 45 -->

Ejemplo del Método de Thomas
    Por ejemplo, si tenemos un sistema de orden 4,
    el primer paso consistiría en realizar la
    operación F1’ = F1/d1




                                  [ ][ ] [ ]
                                     u1                 b1
                                  1        0      0 x1
                                     d1                 d1
                                                     x2
                                  l1 d 2   u2     0 ⋅ = b2
                                                     x3
                                  0 l2     d3     u3    b3
                                                     x4
                                  0 0      l3     d4    b4



Mg.Ing. Francisco A. Lizarralde            Facultad de Ingeniería - UNMDP - 2025   46

---

<!-- Page 46 -->

Ejemplo del Método de Thomas
    Posteriormente deberíamos obtener ceros
    por debajo del elemento pivote. En este
    caso, realizando la operación F2’ = F2 - l1*F1’




                                  [                          ][ ] [ ]
                                      1   u1 '   0        0 x1   b1 '
                                      0   d2 '   u2 '     0 x2   b2 '
                                                             ⋅ =
                                      0   l2     d3       u3 x 3 b3
                                      0   0      l3       d 4 x4 b4


   Como puede observarse, es el mismo proceso que en el método
   de Gauss, sólo que no se trabaja sobre una matriz sino sólo
   sobre los elementos del sistema, almacenados en vectores.
Mg.Ing. Francisco A. Lizarralde                  Facultad de Ingeniería - UNMDP - 2025   47

---

<!-- Page 47 -->

Métodos de Factorización Triangular
       La factorización LU (o factorización triangular) de una
       matriz A, consiste en reescribir dicha matriz, como producto de
       dos matrices triangulares L y U. Donde la matriz L es triangular
       inferior y la matriz U es triangular superior.


       Los métodos de factorización triangular más conocidos son:
             La Reducción de Crout ( LU1 )
             El método de Doolittle ( L1U )        ( Ver video en el Campus Virtual )
             Método de Choleski para matrices A positivas definidas.



       Las matrices L1 y U1 son matrices triangulares que poseen
       valores unitarios en la diagonal.

Mg.Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2025           48

---

<!-- Page 48 -->

Métodos de Factorización Triangular
       Transformar una matriz A en el producto de dos matrices
       triangulares por medio de la factorización LU (o factorización
       triangular) facilita algunas operaciones posteriores con dicha
       matriz.


       Aprovechando estas propiedades:
             A-1 = L-1 * U-1
             DET (A) = DET (L) * DET(U)


       Calcular la inversa, así como el determinante de Matrices
       Triangulares es mucho más sencillo que hacerlo con una Matriz
       normal.

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2025   49

---

<!-- Page 49 -->

Métodos de Factorización Triangular

      Factorización de Crout
         Se especifica u11= u22= u33= … = 1


      Factorización de Doolittle
                                                                          Son otras
         Se especifica l11= l22= l33= … = 1                               variantes
                                                                          para
                                                                          calcular
      Factorización de Choleski                                           las
                                                                          matrices
         Se especifica lii= uii                                           LU

Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2025          50

---

<!-- Page 50 -->

Prescott Durand Crout
     Nació el 28 de julio de 1907 en
     Columbus, Ohio, USA.
     Fue profesor de la Facultad de
     Matemáticas del MIT desde
     1934 hasta 1973.
     Trabajó en el Laboratorio de
     Radiación entre 1941 y 1945.
     Fue     nombrado      profesor
     emérito del MIT en 1973.
     Falleció el 25 de septiembre de
     1984 en Suiza.
Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2025   51

---

<!-- Page 51 -->

Factorización de Crout (LU1)



         [                               ][                        ][                                 ]
             l 11    0        0       0 1       u12   u13     u14  a11           a12     a13    a14
             l 21    l22      0       0 0       1     u 23    u24  a             a22     a23    a24
                                          ⋅                       = 21
             l 31    l32      l 33    0 0       0     1       u34  a31           a32     a33    a34
             l 41    l 42     l 43    l 44 0    0     0       1    a 41          a42     a 43   a44

                            Elementos
                            a calcular


                    Si multiplicamos las filas de L por la 1er. columna de U1 podemos
                    observar que los elementos de la 1er. columna de L son iguales a
                    los elementos de la 1er. columna de A.


                                     l 11 =a11 ; l 21=a21 ; l 31=a 31 ; l 41=a41
Mg.Ing. Francisco A. Lizarralde                  Facultad de Ingeniería - UNMDP - 2025                    52

---

<!-- Page 52 -->

Factorización de Crout (LU1)                                                   (I)




        [                            ][                         ][                            ]
            l 11   0        0      0 1      u12    u13     u14  a11 a12 a13           a14
            l 21   l 22     0      0 0      1      u 23    u24  a      a     a        a24
                                       ⋅                       = 21 22 23
            l 31   l32      l 33   0 0      0      1       u34  aElementos
                                                                  31   a32 a33        a34
                                                                  a calcular
            l 41   l 42     l 43   l 44 0   0      0       1    a 41 a42 a 43         a44


         Si multiplicamos la primera fila de L por las columnas de U1 obtenemos:
                          l 11 =a 11 ; l 11⋅u 12=a12 ; l 11⋅u13 =a 13 ; l 11⋅u14 =a14

         Por lo tanto podemos calcular los valores de la primera fila de U1 como:

                                        a12          a13         a14
                                   u12=      ; u13 =      ; u14=
                                        l 11         l 11        l 11
Mg.Ing. Francisco A. Lizarralde               Facultad de Ingeniería - UNMDP - 2025               53

---

<!-- Page 53 -->

Factorización de Crout (LU1)                                                      (II)
                             Elementos
                             a calcular




        [                           ][                        ][                                 ]
            l 11    0      0      0 1      u12   u13     u14   a11          a12     a13    a14
            l 21    l 22   0      0 0      1     u 23    u24   a21          a22     a23    a24
                                      ⋅                      =
            l 31    l32    l 33   0 0      0     1       u34   a31          a32     a33    a34
            l 41    l 42   l 43   l 44 0   0     0       1     a 41         a42     a 43   a44


 Si multiplicamos las filas desde 2 hasta n, de L por las 2da. columna de U1 obtenemos:

                   l 21⋅u12l 22=a22 ; l 31⋅u12l 32=a32 ; l 41⋅u12l 42=a42

 Por lo tanto podemos calcular los valores de la segunda columna de L1 como:


                   l 22=a22−l 21⋅u12 ; l 32=a32−l 31⋅u12 ; l 42=a42−l 41⋅u12

Mg.Ing. Francisco A. Lizarralde             Facultad de Ingeniería - UNMDP - 2025                    54

---

<!-- Page 54 -->

Factorización de Crout (LU1)                                                           (III)




        [                             ][                         ][                                  ]
            l 11   0      0        0 1        u12   u13     u14  a11           a12      a13    a14
            l 21   l 22   0        0 0        1     u 23    u24  a             a22      a23    a24
                                       ⋅                        = 21
            l 31   l32    l 33     0 0        0     1       u34  a31           a32      a33    a34
            l 41   l 42   l 43     l 44 0     0     0       1    a 41          a42      a 43   a44


      Repitiendo el mismo esquema, obtenemos:

                                 l 21⋅u13 l 22⋅u23=a23 ; l 21⋅u 14l 22⋅u24 =a 24

       Por lo tanto podemos calcular los valores de la segunda fila de U1 como:

                                         a23−l 21⋅u 13         a24 −l 21⋅u 14
                                    u23=               ; u24 =
                                             l 22                   l 22
Mg.Ing. Francisco A. Lizarralde                 Facultad de Ingeniería - UNMDP - 2025                    55

---

<!-- Page 55 -->

Factorización de Crout (LU1)                                                        (IV)
                                      Elementos




         [                           ][                         ][                                 ]
                                      a calcular
             l 11    0      0      0 1      u12    u13     u14   a11          a12    a13     a14
             l 21    l 22   0      0 0      1      u 23    u24   a21          a22    a23     a24
                                       ⋅                       =
             l 31    l32    l 33   0 0      0      1       u34   a31          a32    a33     a34
             l 41    l 42   l 43   l 44 0   0      0       1     a 41         a42    a 43    a44


   Si multiplicamos las filas desde 3 hasta n, de L por las 3ra. columna de U1 obtenemos:

                    l 31⋅u13 l 32⋅u23l 33 =a33 ; l 41⋅u13l 42⋅u23l 43=a 43

    Por lo tanto podemos calcular los valores de la tercera columna de L1 como:


                    l 33=a 33−l 31⋅u13−l 32⋅u23 ; l 43 =a 43−l 41⋅u13 −l 42⋅u23
Mg.Ing. Francisco A. Lizarralde              Facultad de Ingeniería - UNMDP - 2025                     56

---

<!-- Page 56 -->

Factorización de Crout (LU1)                                                  (V)




        [                           ][                          ][                           ]
                                                                       Elementos
            l 11   0      0       0 1       u12    u13     u14        aa11calcular
                                                                             a12 a13   a14
            l 21   l 22   0       0 0       1      u 23    u24   a21 a22 a23           a24
                                      ⋅                        =
            l 31   l32    l 33    0 0       0      1       u34   a31 a32 a33           a34
            l 41   l 42   l 43    l 44 0    0      0       1     a 41 a42 a 43         a44


        Repitiendo el mismo esquema, obtenemos:

                                      l 31⋅u14 l 32⋅u24 l 33⋅u34 =a 34

        Por lo tanto podemos calcular los valores de la segunda fila de U1 como:

                                              a34 −l 31⋅u14 −l 32⋅u24
                                         u34=
                                                        l 33
Mg.Ing. Francisco A. Lizarralde                Facultad de Ingeniería - UNMDP - 2025             57

---

<!-- Page 57 -->

Factorización de Crout (LU1)                                                             (VI)



         [                          ][                           ][                                 ]
             l 11   0      0      0 1 u12 u13               u14   a11          a12     a13    a14
                                        Elementos
             l 21   l 22   0      0 0a calcular
                                           1    u 23        u24   a21          a22     a23    a24
                                      ⋅                         =
             l 31   l32    l 33   0 0 0         1           u34   a31          a32     a33    a34
             l 41   l 42   l 43   l 44 0 0      0           1     a 41         a42     a 43   a44


               Si multiplicamos la filas 4, de L por las 4ta. columna de U1 obtenemos:

                                         l 41⋅u 14 l 42⋅u 24 l 43⋅u34l 44 =a44

               Por lo tanto podemos calcular el último valor de L1 como:


                                         l 44 =a 44 −l 41⋅u14 −l 42⋅u 24−l 43⋅u34

Mg.Ing. Francisco A. Lizarralde                Facultad de Ingeniería - UNMDP - 2025                    58

---

<!-- Page 58 -->

Implementación de la Factorización de Crout
                             REAL(8) A(n,n)
                             INTEGER fila, col, i, k

                             A(1,2:)=A(1,2:) / A(1,1)

                             DO i=2, orden
                             ! Calcula la columna i
                               DO fila=i, orden
                                DO k=1,i-1
                                 A(fila,i)=A(fila,i) - A(fila,k)*A(k,i)
                                END DO
                               END DO
                             ! Calcula fila i
                               DO col=i+1, orden
                                DO k=1,i-1
                                 A(i, col)=A(i,col) - A(i,k)*A(k,col)
                                END DO
                                A(i,col) = A(i,col) / A(i,i)
                               END DO
                             END DO

Mg.Ing. Francisco A. Lizarralde                  Facultad de Ingeniería - UNMDP - 2025   59

---

<!-- Page 59 -->

Cálculo de la solución a partir de Crout                                               (I)
         Dado que la matriz A se ha transformado en el producto L.U1

                          A⋅x=b        L⋅U 1⋅x=b                 L⋅U 1⋅x=b

      Si llamamos c a (U1.x) , el sistema se transforma en:

                                  L⋅U 1⋅x =b            L⋅c=b

        Como la matriz L es una matriz triangular inferior, podemos
        obtener los valores de c, aplicando sustitución progresiva.
                                                 i−1
                                           bi −∑ l ik⋅c k
                          b1                    k=1
                     c1 =         ; c i=                           ;    i=2,3 , , n
                          l 11                    l ii
Mg.Ing. Francisco A. Lizarralde            Facultad de Ingeniería - UNMDP - 2025       60

---

<!-- Page 60 -->

Cálculo de la solución a partir de Crout                                                  (II)
       Una vez obtenidos los valores de c, como:

                                        L⋅U 1⋅x =b             L⋅c=b


        Nos queda el siguiente sistema:

                                                 U 1⋅x=c


         Y como la matriz U1 es una matriz triangular superior, podemos
         obtener los valores de x, aplicando sustitución regresiva.

                                                n
               x n =c n            ; x i =c i − ∑ uik⋅x k          ;    i=n−1, n−2, ,1
                                              k=i1


 Mg.Ing. Francisco A. Lizarralde               Facultad de Ingeniería - UNMDP - 2025      61

---

<!-- Page 61 -->

Cálculo de la solución a partir de Crout                                                  (III)
                             REAL(8) A(n,n)
                             INTEGER fila, col, i, k

                             ! Calcula el vector c
                             c(1) = b(1) / A(1,1)
                             DO i=2, orden
                               c(i) = b(i)
                               DO k=1, i-1
                                c(i) = c(i) - A(i,k)*c(k)
                               END DO
                               c(i) = c(i) / A(i,i)
                             END DO

                             ! Calcula la Solución
                             x(orden) = c(orden)
                             DO i=(orden-1), 1, -1
                               x(i) = c(i)
                               DO k=i+1,orden
                                x(i) = x(i) - A(i,k)*x(k)
                               END DO
                             END DO

 Mg.Ing. Francisco A. Lizarralde                  Facultad de Ingeniería - UNMDP - 2025   62

---

<!-- Page 62 -->

Preguntas . . .




Mg.Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2025   63
