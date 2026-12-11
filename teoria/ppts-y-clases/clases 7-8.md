<!-- Source: clases 7-8.pdf -->

<!-- Page 1 -->

Análisis Numérico
     para Ingeniería

Clase Nro. 7

---

<!-- Page 2 -->

Ecuaciones Diferenciales
Temas a tratar:

    Introducción a las Ecuaciones Diferenciales en
    Derivadas Parciales (EDDP)


    Método de las Diferencias Finitas


    Resolución de Ecuaciones Diferenciales Elípticas


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   2

---

<!-- Page 3 -->

Introducción a las EDDP

     Los fenómenos que varían en más de una
     dimensión espacial ó lo hacen con el tiempo
     y el espacio, a menudo son modelados
     como     ecuaciones diferenciales       que
     contienen derivadas parciales de una o más
     variables.

     De la gran cantidad de métodos numéricos
     disponibles, veremos solamente algunos
     basados en diferencias finitas, y los
     aplicaremos para resolver ciertos problemas,
     sobre dominios simples.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   3

---

<!-- Page 4 -->

Ecuaciones Diferenciales Elípticas

                      Ecuación de Poisson

                          ∂2 u x , y  ∂2 u x , y
                                 2
                                              2
                                                     =f  x , y
                              ∂x           ∂y



 Permite modelar problemas estacionarios, es
 decir, invariables en el tiempo.


Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020   4

---

<!-- Page 5 -->

Simeón Poisson
Nació el 21 de junio de 1781 en
Pithiviers, Francia.
La primera memoria de Poisson
sobre la electricidad fue en 1812,
en     que      intentó    calcular
matemáticamente la distribución
de las cargas eléctricas sobre la
superficie de los conductores, y
en 1824, también demostró que
estas     mismas     formulaciones
podían aplicarse de igual forma al
magnetismo.
Falleció el 25 de abril de 1840 en
Sceaux, Francia.

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   5

---

<!-- Page 6 -->

Ecuación de Laplace

         La ecuación de Laplace es un caso
         particular de la ecuación de Poisson,
         en el que f(x, y) = 0.


                                    2                 2
                                   ∂ u( x , y) ∂ u( x , y)
                                         2
                                              +      2
                                                           =0
                                     ∂x          ∂y



Mg. Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2020   6

---

<!-- Page 7 -->

Pierre Simón Laplace
Nació el 23 de marzo de 1749
en Beaumont-en-Auge, Francia.
Es recordado como uno de los
máximos científicos de todos los
tiempos, a veces referido como el
Newton de Francia, con unas
fenomenales facultades matemáticas
no poseídas por ninguno de sus
contemporáneos.
Con tan sólo 23 años de edad,
Laplace demostró que la aceleración
de Júpiter y el frenado de Saturno
eran movimientos periódicos.
Falleció el 5 de marzo de 1827 en
Paris, Francia.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   7

---

<!-- Page 8 -->

Ecuaciones Diferenciales Parabólicas
            Ecuación de Difusión

                                   2
                 ∂ux ,t   2 ∂ u  x ,t                             ( Unidimensional )
                          − ⋅             =0
                   ∂t           ∂x   2




 Permite modelar problemas de difusión de
 calor en medios homogéneos, variación de
 concentraciones, etc.

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020               8

---

<!-- Page 9 -->

Ejemplo de Aplicación

  Considere una barra perfectamente aislada en
  su superficie lateral. La constante  en la
  ecuación     está   determinada    por    las
  propiedades de conductividad del calor del
  material del que está compuesta la barra y se
  supone que es independiente de la posición
  de la barra.

  Se desea conocer la variación del flujo de
  calor a través de la barra.

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   9

---

<!-- Page 10 -->

Condiciones del problema

    En un problema como el anterior, debe especificarse
    un conjunto de condiciones para poder resolverlo, por
    ejemplo:


    Especificar la distribución de calor para el
    tiempo cero. (Condiciones Iniciales)


    Especificar las condiciones en los extremos de
    la barra. (Condiciones de Frontera)


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   10

---

<!-- Page 11 -->

Caso 1 (Temperaturas constantes)

           T0                                                                  TL


               0                                                               L


 Si mantenemos los extremos de la barra a temperaturas constantes T 0 y TL



                                                 (T L−T 0 )
                             lim u(x , t )=T 0 +           ⋅x
                             t→∞                     L


Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020        11

---

<!-- Page 12 -->

Caso 2 (Aislamiento Térmico )
       T0                                                                          TL


            0                                                                      L

Si aislamos la barra de forma tal que el calor no fluya a través de sus extremos.



                                   ∂ u 0, t    ∂ u L ,t 
                                               =             = 0
                                      ∂x            ∂x

La barra alcanzará finalmente una temperatura uniforme en toda su extensión.


Mg. Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2020        12

---

<!-- Page 13 -->

Ecuaciones Diferenciales Hiperbólicas

                    Ecuación de Onda

                             2        2
                      ∂ u x ,t  ∂ u x , t 
                       2                                             ( Unidimensional )
                    ⋅      2
                                 =
                        ∂x          ∂ t2



Permite modelar problemas como el de una cuerda
que vibra estando sujeta en sus extremos, líneas de
transmisión de energía eléctrica, etc.

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020              13

---

<!-- Page 14 -->

Ecuaciones Diferenciales en Derivadas Parciales

 Si u es una función de dos variables x e y, podemos encontrar
 tres derivadas parciales de segundo orden.

                        2                  2                       2
                      ∂ u x , y   ∂ u x , y   ∂ u x , y
                                  ;             ;
                        ∂x  2
                                     ∂ x ∂  y       ∂y  2




  En las funciones con las que trataremos, no importa el orden
  de derivación.

                                    2                    2
                                   ∂ u x , y   ∂ u x , y
                                               ;
                                    ∂x∂ y         ∂ y∂x

Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2020   14

---

<!-- Page 15 -->

Ecuaciones Diferenciales en Derivadas Parciales

  Las Ecuaciones Diferenciales en Derivadas Parciales que
  veremos son las de 2do. Orden, cuya forma general es:



    ∂2 u( x , y)      ∂ 2 u( x , y)    ∂2 u( x , y)     ∂u     ∂u
  A⋅       2
                 +2⋅B⋅              +C⋅       2
                                                    + D⋅   + E⋅   + F=0
       ∂x               ∂x∂ y             ∂y            ∂x     ∂y




    Los valores de los coeficientes A, B y C son los que
    determinan si una ecuación diferencial será del tipo
    Elíptica, Parabólica ó Hiperbólica.

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   15

---

<!-- Page 16 -->

Clasificación

De acuerdo a los valores de los coeficientes de
las derivadas de segundo orden, podemos
clasificar a las ecuaciones diferenciales en:


            Elípticas              si B2 – 4.A.C < 0
            Parabólicas            si B2 – 4.A.C = 0
            Hiperbólicas           si B2 – 4.A.C > 0


Si los coeficientes A, B y C son funciones de x e y ,y/o u , la ecuación puede
cambiar desde una clasificación a otra en diversos puntos del dominio.

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020    16

---

<!-- Page 17 -->

Clasificación de EDDP de Segundo Orden
               Ecuación                        Nombre                          Tipo
                 2
             ∇ μ=0                            Laplace                     Elíptica

             ∇ 2 μ=f                          Poisson                     Elíptica

             ∂2 μ 2 2
                2
                  =c ⋅∇ μ                     Onda                        Hiperbólica
             ∂t
             ∂μ       2
                 =k⋅∇ μ                       Difusión                    Parabólica
             ∂t

             ∇ 2 μ=k⋅μ                        Helmholtz                   Elíptica

                             ∂μ ∂μ ∂μ
     El operador ∇ μ=(         ,   ,   ) se utiliza generalmente para describir problemas físicos .
                             ∂x ∂ y ∂z
Mg. Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2020                  17

---

<!-- Page 18 -->

Método de las Diferencias Finitas
Consiste en reemplazar las derivadas por diferencias
finitas, convirtiendo a la ecuación diferencial en una
ecuación en diferencias.




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   18

---

<!-- Page 19 -->

Procedimiento

   Dividir la región de interés R en una grilla.

   Escribir la ecuación en diferencias correspondiente a
   cada punto en las intersecciones (nodos) de la grilla
   en la que se subdivide la región de interés R, en
   la cual los valores de función solución son desco-
   conocidos.

   Resolver el sistema de ecuaciones lineales resultantes,
   para obtener valores de la función solución en cada
   nodo. ( Obviamente serán aproximaciones al valor
   exacto ).

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   19

---

<!-- Page 20 -->

Diferencias Finitas
  El esquema fundamental del método de las
  diferencias finitas consiste en reemplazar las
  derivadas por cocientes de diferencias.

                 d
                            R
           yi+1
                                   k
            yi
                                           h
                 c
                        a          xj             xj+1                          b
Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2020       20

---

<!-- Page 21 -->

Generación de la grilla de cálculo

Para generar la grilla de cálculo en un dominio R rectangular, se
eligen dos valores enteros m y n, y se subdivide la región, con
pasos h y k respectivamente.


      Las intersecciones de
                                                                     (b−a)
      dichas subdivisiones                                        h=
      conformarán los nodos.                                           n


      Los nodos son los puntos
      en los cuales calcularemos                                     (d−c)
                                                                  k=
      la solución de la ecuación                                       m
      diferencial.

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020     21

---

<!-- Page 22 -->

Diferencias Finitas

Desarrollamos la función f en Serie de Taylor alrededor
del punto xi.

                                                                                   iv
                                       2  f ' ' ( x i )   3  f ' ' ' (x i )   4  f    ( ξ1 )
     f (xi +h)=f ( x i )+h⋅f ' ( xi )+h ⋅               +h ⋅                +h ⋅
                                              2!                  3!                 4!



   Siendo:


                                   xi  1  x i h


Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2020                  22

---

<!-- Page 23 -->

Diferencias Finitas

De forma similar obtenemos:


                                                                             iv
                                       2 f ' ' ( xi)   3 f ' ' ' (x i )   4 f (ξ 2 )
      f (xi −h)=f (x i )−h⋅f ' (x i )+h ⋅            −h ⋅               +h ⋅
                                             2!               3!              4!



       Siendo:


                                   xi −h  2  x i


Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2020              23

---

<!-- Page 24 -->

Diferencias Finitas

  Y sumando ambas expresiones


                                                                               iv
                                         2 f ' ' (x i )   3 f ' ' ' ( xi)   4 f (ξ1 )
       f ( xi +h)=f (x i )+h⋅f ' ( xi )+h ⋅             +h ⋅              +h ⋅
                                               2!                3!             4!

                                            +
                                                                               iv
                                        2 f ' ' (x i )   3 f ' ' ' (x i )   4 f (ξ 2 )
       f (xi −h)=f (x i )−h⋅f ' (x i )+h ⋅             −h ⋅               +h ⋅
                                              2!                3!              4!


                                            =
Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2020               24

---

<!-- Page 25 -->

Diferencias Finitas

Por lo que                         f  x ih−2⋅f  x i f x i −h                         2 f iv 
                                                                           = f ' '  x i h ⋅
obtenemos:                                        h2                                              12


                                                       x i −h    x ih


Usando notación para sub-índices:

                               f i1−2⋅f if i−1
                                                       = f i ' ' O h 2 
                                         h2


Mg. Ing. Francisco A. Lizarralde              Facultad de Ingeniería - UNMDP - 2020                       25

---

<!-- Page 26 -->

Diferencias Finitas
Tomando a y como constante y conociendo los valores de
la función en los puntos xi-h, xi, y xi+h, podemos obtener la
expresión de la diferencia centrada:



   ∂ 2 u (xi , y j )      u( xi+1 , y j )−2⋅u( xi , y j )+u( xi−1 , y j ) h2 ∂ 4 u(ξ i , y j )
                        =                                                − ⋅
         ∂x
              2
                                              h
                                                2
                                                                          12      ∂x
                                                                                      4




                                   x i−1  i  x i1


Mg. Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2020              26

---

<!-- Page 27 -->

Diferencias Finitas

Procediendo de igual forma, pero manteniendo x constante:




   ∂2 u( x i , y j )      u( x i , y j+1 )−2⋅u( xi , y j )+u( xi , y j−1) k 2 ∂4 u(x i , η j )
                        =                                                − ⋅
         ∂ y2                                  k 2
                                                                          12      ∂ y4




                                   y j−1   j  y j1



Mg. Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2020             27

---

<!-- Page 28 -->

Ecuaciones Diferenciales Elípticas

                         Ecuación de Laplace
                                                     2                                2
                   2        ∂ u  x , y ∂ u x , y
              ∇ u x , y =        2
                                              2
                                                     = 0
                               ∂x          ∂y

      Reemplazando en la ecuación anterior por su equivalente en diferencias,
      obtenemos:


  2               u  x i 1 , y j −2⋅u  x i , y j u  x i −1 , y j        u x i , y j1 −2⋅u  x i , y j u  x i , y j−1 
∇ u  x , y ≈                                 2
                                                                                                           2
                                                                                                                                       =0
                                           h                                                            k


      Mg. Ing. Francisco A. Lizarralde                   Facultad de Ingeniería - UNMDP - 2020                                         28

---

<!-- Page 29 -->

Ecuaciones Diferenciales Elípticas
Para resolver la ecuación de Laplace en una región del plano xy,
subdividimos la región con líneas equiespaciadas, paralelas a x e y.



                                                       (i, j+1)
               yj+1


                                    (i-1, j)           (i, j)        (i+1, j)
               yj


              yj-1                                     (i, j-1)



                                   xi-1           xi               xi+1
Mg. Ing. Francisco A. Lizarralde               Facultad de Ingeniería - UNMDP - 2020   29

---

<!-- Page 30 -->

Ecuación de Laplace


  2                 u  x i 1 , y j −2⋅u  x i , y j u  x i −1 , y j        u x i , y j1 −2⋅u  x i , y j u  x i , y j−1 
∇ u  x , y ≈                                   2
                                                                                                             2
                                                                                                                                         =0
                                             h                                                            k




      Podemos simplificar la notación, escribiendo sólo los sub-índices
      en x e y, de la siguiente forma :



                2         ui+1, j −2⋅ui , j +ui−1, j ui , j+1−2⋅ui , j +ui , j−1
            ∇ u(x , y ) ≈             2
                                                    +            2
                                                                                 = 0
                                    h                          k


      Mg. Ing. Francisco A. Lizarralde                    Facultad de Ingeniería - UNMDP - 2020                                          30

---

<!-- Page 31 -->

Ecuación de Laplace

          2         ui+1, j −2⋅ui , j +ui−1, j ui , j+ 1−2⋅ui , j +ui , j−1
      ∇ u(x , y ) ≈             2
                                              +             2
                                                                            = 0
                              h                           k



Por último, si hacemos que los espaciamientos de la grilla sean
iguales, es decir, h = k, la expresión anterior nos queda como:



      2        1
  ∇ u( x , y )≈ 2⋅[ ui+ 1, j −2⋅ui , j + ui−1, j + ui , j+ 1−2⋅ui , j + ui , j−1 ] = 0
               h


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020           31

---

<!-- Page 32 -->

Condiciones de Contorno

En los problemas que se modelan utilizando la ecuación de
Laplace, se pueden presentar diferentes casos de
condiciones de Contorno:


         Condiciones de Contorno de Dirichlet.

         Condiciones de Contorno de Neumann.

         Condiciones de Contorno Mixtas.


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   32

---

<!-- Page 33 -->

Condición de Contorno de Dirichlet.
En los problemas con condiciones de contorno de Dirichlet,
se conocen los valores en la frontera de u(x,y), es decir,
en la frontera de la región R.


    u ( x 1, y j ) = u1, j         para 2 ≤ j ≤ m−1 (a la izquierda)

    u ( x i , y 1) = u i ,1 para 2 ≤ i ≤ n−1 (abajo)

    u ( x n , y j ) = u n , j para 2 ≤ j ≤ m−1 (a la derecha)

    u ( x i , y m ) = ui , m para 2 ≤ i ≤ n−1 (arriba )
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   33

---

<!-- Page 34 -->

Condición de Contorno de Neumann.
Se utilizan cuando se especifican valores de la derivada
direccional de u(x,y) en la dirección perpendicular al
contorno R.

    En un problema de transmisión de calor podría
    significar, por ejemplo, que en un contorno
    aislado no hay flujo de calor a través de él.

    Por ejemplo, para R={(x,y): 0 ≤ x ≤ a ,0 ≤ y ≤ b } , la
    condición de contorno de la derivada para x = a
    es:
                                   ∂ u( x n , y j )
                                                    =u x ( x n , y j )=0
                                       ∂x

Mg. Ing. Francisco A. Lizarralde            Facultad de Ingeniería - UNMDP - 2020   34

---

<!-- Page 35 -->

Condición de Contorno de Neumann.
  La ecuación de diferencias de Laplace para ( x n , y j )

                        un+1,j + un−1,j − 4 un,j+ un,j+1 + un,j−1= 0

  Donde el valor u n+1,j es desconocido pues está fuera del
  dominio R.

  Sin embargo, podemos utilizar la aproximación por
  diferencias centrales de la derivada:

                                   u n+1, j −u n−1, j
                                                      ≈u x ( x n , y j )=0
                                           2h

Mg. Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2020   35

---

<!-- Page 36 -->

Condición de Contorno de Neumann.
   Ahora bien, si

                          u n+1, j −u n−1, j
                                             ≈u x ( x n , y j )=0
                                  2h

  entonces :                          un+1, j≈u n−1, j

    Por lo tanto, la ecuación de Laplace en diferencias para
    ( x n , y j ), queda de la forma:

                              2un−1,j − 4 un,j + un,j+1 + un,j−1= 0

Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2020   36

---

<!-- Page 37 -->

Condiciones de Contorno Mixtas.
En ciertos problemas las condiciones de contorno pueden
ser diferentes para cada borde. Por ejemplo, podríamos
imaginar un dominio R={( x , y ): 0 ≤ x ≤ 20, 0 ≤ y ≤ 10 },
como el del problema de la placa anterior, pero con las
siguientes condiciones de contorno:

                   u(0,y) = 0          0 < y < 10 (Dirichlet)

                   u(20,y) = 100       0 < y < 10 (Dirichlet)

                   ∂u(x,0) = 0         0 < x < 20 (Neumann)
                   ∂y
                   ∂u(x,10) = 0        0 < x < 20 (Neumann)
                   ∂y

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   37

---

<!-- Page 38 -->

Ejemplo de Aplicación

     Se desea calcular la distribución de temperaturas en estado
     estacionario de una placa fina de acero, de dimensiones 20cm x
     10cm. Para ello se calienta uno de los bordes de 10cm a 100 °C,
     permaneciendo los demás bordes a 0 °C



Debido a que no existe generación de calor en la superficie de la
placa, el fenómeno en estudio se rige por la Ecuación de Laplace.

                                    2                       2
                 2        ∂ u( x , y) ∂ u( x , y)
            ∇ u( x , y) =       2
                                     +      2
                                                  = 0
                            ∂x          ∂y

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   38

---

<!-- Page 39 -->

Cálculo con 3 nodos
                                            Tsup = 0

               10

                                    u1              u2               u3
     Tizq = 0                                                                     Tder = 100




                                              Tinf = 0
                                                                                 20
                                     1
                                        2
                                         ⋅00u 20−4⋅u 1 =0
                                     5
                                     1
                                       2
                                        ⋅00u 3u1−4⋅u 2 =0
                                    5
                                   1
                                     2
                                      ⋅00100u 2−4⋅u 3 =0
                                   5
Mg. Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2020             39

---

<!-- Page 40 -->

Sistema resultante
                                          1
                                             2
                                              ⋅00u 20−4⋅u 1 =0
                                          5
                                          1
                                            2
                                             ⋅00u 3u1−4⋅u 2 =0
                                         5
                                        1
                                          2
                                           ⋅00100u 2−4⋅u 3 =0
                                        5

    Y expresado en forma matricial, nos queda:


                                        4 −1  0 u1      0
                                   [   −1  4 −1 ⋅ u2 = 0
                                        0 −1  4 u3      ][ ] [ ]
                                                       100

Mg. Ing. Francisco A. Lizarralde            Facultad de Ingeniería - UNMDP - 2020   40

---

<!-- Page 41 -->

Formato de Grabación
Para poder graficar el resultado con splot, los valores deben grabarse
en un determinado formato.
                                    x                y       Temperatura
                                    0.00000          0.00000     0.00000
                                    5.00000          0.00000     0.00000
                                   10.00000          0.00000     0.00000
                                   15.00000          0.00000     0.00000
                                   20.00000          0.00000   100.00000
 Línea en blanco
                                    0.00000          5.00000         0.00000
                                    5.00000          5.00000         1.78571
                                   10.00000          5.00000         7.14286
                                   15.00000          5.00000        26.78571
                                   20.00000          5.00000       100.00000
 Línea en blanco
                                    0.00000         10.00000         0.00000
                                    5.00000         10.00000         0.00000
                                   10.00000         10.00000         0.00000
                                   15.00000         10.00000         0.00000
                                   20.00000         10.00000       100.00000



Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020       41

---

<!-- Page 42 -->

Script GnuPlot



 # Script para graficar la solución de una EDP-Elíptica
 # Ultima actualización: 13/05/14

 #set terminal png
 #set output 'imagen.png'

 set pm3d map
 set nokey
 set title "Distribución de Temperaturas en una placa rectangular"
 splot 'temp.dat'



Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   42

---

<!-- Page 43 -->

Gráfico de la solución con GnuPlot
Gráfico de la solución con 3x1 = 3 nodos




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   43

---

<!-- Page 44 -->

Cálculo con 21 nodos



                                               Tsup = 0
            10
                       u1          u2    u3     u4      u5     u6      u7

                       u8          u9    u10    u11     u12    u13     u14
  Tizq = 0                                                                             Tder = 100
                       u15         u16   u17    u18     u19    u20     u21



                                                      Tinf = 0                    20




Mg. Ing. Francisco A. Lizarralde               Facultad de Ingeniería - UNMDP - 2020                44

---

<!-- Page 45 -->

Sistema resultante con 21 nodos

                                                                      v1       0
      4  −1                −1                                         v2       0




                                                                           ][ [ ]
      −1 4  −1                −1




  [
                                                                      v3       0
         −1 4  −1                −1
                                                                      v4       0
            −1 4  −1                −1
                                                                      v5       0
               −1 4  −1                −1
                  −1 4  −1                −1                          v6       0
                     −1 4                    −1                       v7     100
      −1                   4  −1                −1                    v8       0
         −1                −1 4  −1                −1                 v9       0
            −1                −1 4  −1                −1              v 10     0
               −1                −1 4  −1                −1         ⋅ v 11 =   0
                  −1                −1 4  −1                −1        v 12     0
                     −1                −1 4  −1                −1     v 13     0
                        −1                −1 4                    −1 v       100
                                                                        14
                           −1                   4  −1                 v 15     0
                              −1                −1 4  −1
                                                                      v 16     0
                                 −1                −1 4  −1
                                                                      v 17     0
                                    −1                −1 4  −1
                                       −1                −1 4  −1     v 18     0
                                          −1                −1 4  −1 v 19      0
                                             −1                −1 4   v 20     0
                                                                      v 21   100




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020        45

---

<!-- Page 46 -->

Solución con 21 puntos
                  x         y        Temp
              0.00000    0.00000    0.00000
              2.50000    0.00000    0.00000
              5.00000    0.00000    0.00000
              7.50000    0.00000    0.00000
              10.00000   0.00000    0.00000                            x         y        Temp
              12.50000   0.00000    0.00000                        0.00000    7.50000    0.00000
              15.00000   0.00000    0.00000                        2.50000    7.50000    0.35301
              17.50000   0.00000    0.00000                        5.00000    7.50000    0.91318
              20.00000   0.00000   100.00000                       7.50000    7.50000    2.01031
                                                                   10.00000   7.50000    4.29572
              0.00000    2.50000    0.00000                        12.50000   7.50000    9.15317
              2.50000    2.50000    0.35301                        15.00000   7.50000   19.66318
              5.00000    2.50000    0.91318                        17.50000   7.50000   43.21015
              7.50000    2.50000    2.01031                        20.00000   7.50000   100.00000
              10.00000   2.50000    4.29572
              12.50000   2.50000    9.15317                        0.00000    10.00000 0.00000
              15.00000   2.50000   19.66318                        2.50000    10.00000 0.00000
              17.50000   2.50000   43.21015                        5.00000    10.00000 0.00000
              20.00000   2.50000   100.00000                       7.50000    10.00000 0.00000
                                                                   10.00000   10.00000 0.00000
              0.00000    5.00000   0.00000                         12.50000   10.00000 0.00000
              2.50000    5.00000   0.49885                         15.00000   10.00000 0.00000
              5.00000    5.00000   1.28939                         17.50000   10.00000 0.00000
              7.50000    5.00000   2.83235                         20.00000   10.00000 100.00000
              10.00000   5.00000   6.01939
              12.50000   5.00000   12.65378
              15.00000   5.00000   26.28939
              17.50000   5.00000   53.17742

Mg. Ing. Francisco A. Lizarralde               Facultad de Ingeniería - UNMDP - 2020                46

---

<!-- Page 47 -->

Gráfico de la solución con GnuPlot
 Gráfico de la solución con 7x3 = 21 nodos




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   47

---

<!-- Page 48 -->

Gráfico de la solución con una malla más fina
       Gráfico de la solución con 140x60 = 8400 nodos




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   48

---

<!-- Page 49 -->

Para tener en cuenta

    Las matrices resultantes son matrices de banda (no tri-
    diagonales). No es conveniente utilizar métodos directos
    ya que los elementos fuera de las bandas se convertirán
    en elementos distintos de cero.

    Es preferible utilizar métodos indirectos. Gauss-Seidel
    podría ser una buena elección, ya que las matrices
    resultantes son diagonalmente dominantes.

    Si es necesario resolver grandes sistemas, se produce
    una significativa reducción del tiempo de ejecución,
    aunque depende fuertemente de la elección de un buen
    vector de valores iniciales y de la precisión deseada.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   49

---

<!-- Page 50 -->

Técnica de Sobre-Relajación
     Una técnica muy sencilla de aplicar es la técnica de sobre-
     relajación. La misma consiste en calcular los valores de los
     nodos de la malla en forma iterativa, en base al siguiente
     esquema.

                                   (k +1)              (k )          (k )
                               u   i, j         = u +ω⋅r
                                                       i, j          i, j                1<ω<2


  Donde:


                                       (k )       (k )         (k )         (k )           (k )
                   (k )            u   i+1, j   +ui−1, j   +u  i , j+1   +u i , j−1   −4⋅u i, j
               r   i, j   =
                                                                 4
Mg. Ing. Francisco A. Lizarralde                 Facultad de Ingeniería - UNMDP - 2020            50

---

<!-- Page 51 -->

Técnica de Sobre-Relajación

     El factor de Sobre-Relajación ω es un valor que se
     encuentra entre 1 y 2.

     A continuación se muestra una fórmula para calcular dicho
     factor en función de m y n (cantidad de divisiones
     horizontales y verticales) de la grilla a resolver.



                                                       4
               ω =
                                                                               2

                                   √
                             2+ 4−[cos ( π )+cos( π )]
                                        m−1      n−1

Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020       51

---

<!-- Page 52 -->

Gráfico de la solución con Sobre-Relajación

      Gráfico de la solución con 280x120 = 33600 nodos




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   52

---

<!-- Page 53 -->

Estimación de las condiciones iniciales
    Tener en cuenta que las temperaturas en cada
    punto son un promedio de las temperaturas de los
    puntos que lo rodean. Puesto que dentro del
    dominio no se genera energía, ningún punto
    puede tener mayor temperatura que la más alta, ni
    menor que la mínima de su entorno.


    Una técnica para encontrar los valores iniciales
    necesarios para la utilización de métodos indirectos
    de resolución de sistemas lineales, consiste en
    resolver el problema con una malla tosca,
    consiguiendo una rápida solución y utilizar los
    valores obtenidos como valores iniciales de una
    malla más fina.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   53

---

<!-- Page 54 -->

PREGUNTAS ...




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   54

---

<!-- Page 55 -->

Análisis Numérico
     para Ingeniería

Clase Nro. 8

---

<!-- Page 56 -->

Ecuaciones Diferenciales
Temas a tratar:
               Resolución de Ecuaciones
               Diferenciales Parabólicas.

               Método Explícito.

               Método de Crank-Nicolson

               Resolución de Ecuaciones
               Diferenciales Hiperbólicas.

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   2

---

<!-- Page 57 -->

Diferencias entre Elípticas y Parabólicas
   EDP Elípticas                                     EDP Parabólicas
  Poseen condiciones de                            Poseen condiciones
  borde.                                           iniciales y de borde.
  No dependen del tiempo.                          Dependen del tiempo.
  Se aplican para resolver                         Se aplican para resolver
  problemas estacionarios,                         problemas, tales como:
  tales como:                                           Conducción transitoria del
        Distribución de calor en                        calor.
        sólidos.                                        Difusión transitoria de
        Difusión de Partículas.                         neutrones.

        Vibración de una                                Comportamiento de
                                                        Fluídos.
        membrana.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020          3

---

<!-- Page 58 -->

EDDP Elípticas y Parabólicas

   Las Ecuaciones Diferenciales en Derivadas
   Parciales Elípticas pueden considerarse como la
   contraparte de estado estacionario de las
   Ecuaciones Diferenciales en Derivadas Parciales
   Parabólicas.

   En ocasiones, para resolver una Ecuación
   Diferencial en Derivadas Parciales Parabólica, se
   utilizan métodos numéricos de una Ecuación
   Diferencial en Derivadas Parciales Elíptica como
   parte del esquema de solución.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   4

---

<!-- Page 59 -->

Aplicación de las Diferencias Finitas




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   5

---

<!-- Page 60 -->

Ejemplo de EDDP Parabólica

La Ecuación del flujo de Calor ( Unidimensional ) modela la variación de
temperatura a lo largo de una barra de longitud L .

                                                     Siendo:
                 2
          ∂ u      ∂u                                   k la conductividad térmica
        k⋅ 2 = c⋅⋅                                     c la capacidad calórica
          ∂x        ∂t                                  ρ la densidad del material



     Area
                                       dx



                                                     L
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020         6

---

<!-- Page 61 -->

EDDP Parabólicas en 2D y 3D

                                   2       2
                              ∂ u ∂ u       ∂u
                           k⋅
                               2
                                   2 = c⋅⋅
                              ∂x ∂ y         ∂t  
La función solución del problema (función u) no solamente
obedece a la ecuación diferencial dada, sino que además debe
satisfacer una condición inicial y un conjunto de condiciones
de borde.


                               2       2             2
                        ∂ u ∂ u ∂ u       ∂u
                     k⋅
                          
                          2
                             2  2 = c⋅⋅
                        ∂x ∂ y ∂z          ∂t            
Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020   7

---

<!-- Page 62 -->

Discretización de las Derivadas Parciales
Derivada Parcial de segundo orden expresada en forma de
diferencia centrada de orden 2.

       2                                                                               4
     ∂ u (xi , t j )       u( xi+1 , t j )−2⋅u( x i ,t j )+u( xi−1 ,t j ) h2 ∂ u(ξi ,t j )
                         =                                               − ⋅
           ∂ x2                               h 2
                                                                          12    ∂ x4




 Y expresando sólo el orden del error, tenemos:

      ∂2 u(x i ,t j )              u( x i+1 ,t j )−2⋅u( x i ,t j )+u( x i−1 ,t j )         2
                  2
                           =                                  2
                                                                                     −O(h )
            ∂x                                            h

Mg. Ing. Francisco A. Lizarralde             Facultad de Ingeniería - UNMDP - 2020             8

---

<!-- Page 63 -->

Discretización de las Derivadas Parciales
Derivada Parcial de primer orden expresada en forma de
diferencia en avance de orden 1.


        ∂ u( x i ,t j )   u(x i ,t j +1 )−u(x i ,t j ) Δ t ∂ 2 u(x i , t j )
                        =                             − ⋅          2
            ∂t                         Δt              2        ∂t



  Y expresando sólo el orden del error, tenemos:

                   ∂ u( x i ,t j )   u(x i ,t j +1 )−u(x i ,t j )
                                   =                              −O (Δ t )
                       ∂t                         Δt


Mg. Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2020    9

---

<!-- Page 64 -->

Cálculo del Flujo de Calor
 Utilizaremos la siguiente notación                                        (Caso Unidimensional)

                                                      j
                          ∂ u2
                                                     ui+1 −2⋅uij +ui−1
                                                                    j

                             2 x= x
                          ∂ x t=t  ∣=
                                           j
                                               i
                                                            (Δ x)
                                                                     2
                                                                              −O ((Δ x)2 )


                                                                           Diferencia Central

      Diferencia Ascendente


                                     j +1     j
                       ∂u         u       −u
                             ∣
                       ∂ t t =t
                           x=x
                                =
                                   j
                                    i
                                       iΔt
                                             i
                                                −O(Δ t )


Usamos subíndices para denotar posición y supraíndices para denotar tiempo.
Mg. Ing. Francisco A. Lizarralde                   Facultad de Ingeniería - UNMDP - 2020           10

---

<!-- Page 65 -->

Cálculo del Flujo de Calor
La Ecuación del flujo de Calor ( Unidimensional ) modela
las variaciones de temperatura a lo largo de una barra de
longitud L .

     Primero debemos considerar las condiciones iniciales que serán
     las temperaturas en todos los puntos a lo largo de la barra en
     el tiempo cero.
                                   u(x,t) t=0 = u(x,0) = f(x)


     Las condiciones de borde describirán las temperaturas en
     cada extremo de la barra como funciones del tiempo.
     Consideraremos el caso donde estas temperaturas son constantes:
                                   u(0,t) = c1        u(L,t) = c2

Mg. Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2020   11

---

<!-- Page 66 -->

Cálculo del Flujo de Calor




                                   Método Explícito
Métodos de
Resolución
                                   Método Implícito
                                         (Crank-Nicolson)

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   12

---

<!-- Page 67 -->

Método Explícito
La Ecuación del flujo de Calor ( Unidimensional ) modela las variaciones
de temperatura a lo largo de una barra de longitud L .

                                     2
                                     ∂ u      ∂u
                                   k⋅ 2 = c⋅⋅
                                     ∂x        ∂t



           j
         ui1 −2⋅uij ui−1
                        j
                                                                             uij1−uij
                  x
                           2
                                                                                t


Usamos subíndices para denotar posición y supraíndices para denotar tiempo.
Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2020               13

---

<!-- Page 68 -->

Método Explícito
Partiendo de la Ecuación del flujo de Calor ( Unidimensional ) discretizada.


                             j           j         j                                 j1    j
                         u                                                      u
                k⋅
                            i1   −2⋅u u
                                        i

                                     x
                                             2
                                                  i−1
                                                           = c⋅⋅                 i −u
                                                                                     t
                                                                                           i
                                                                                                
 Y agrupando convenientemente, obtenemos:


                   k⋅ t                       2⋅k⋅ t
    u   i
         j1
               =
                 c⋅⋅ x2
                               j    j
                           ⋅ui1ui−1  1−
                                             c⋅⋅ x 2
                                                         ⋅uij
                                                                                                   
Usamos subíndices para denotar posición y supraíndices para denotar tiempo.
 Mg. Ing. Francisco A. Lizarralde            Facultad de Ingeniería - UNMDP - 2020                      14

---

<!-- Page 69 -->

Método Explícito

                  k⋅ t                       2⋅k⋅ t
  u   i
       j1
              =
                c⋅⋅ x2
                              j    j
                          ⋅ui1ui−1  1−
                                            c⋅⋅ x 2
                                                        ⋅uij
                                                                                  
Si denominamos:

                                         k⋅ t
                                   r =          2
                                       c⋅⋅ x

Obtenemos finalmente:

                      j1              j          j                            j
                 u   i       = r⋅u   i1   u   i−1     1−2⋅r ⋅u         i


Mg. Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2020            15

---

<!-- Page 70 -->

Método Explícito
A partir de esta expresión general

                      j1              j          j                            j
                 u   i       = r⋅u   i1   u   i−1     1−2⋅r ⋅u         i



   Si r < 1/2, tendremos una mejora en la exactitud.
   Se puede demostrar que eligiendo el r = 1/6 tiene una
   ventaja especial que minimiza el error de truncamiento.
   Esta exactitud está limitada por los errores dependien-
   tes del tamaño de Δx.
   Si r > 1/2, el método puede tornarse inestable.
Mg. Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2020        16

---

<!-- Page 71 -->

Método Explícito
  Esta expresión general:



                        j1                j          j                            j
                   u   i       = r⋅u     i1   u   i−1     1−2⋅r ⋅u         i




     Si hacemos r = 0.5, nos queda:

                                                          j          j
                                        j1         u   i1   u   i−1   
                                   u   i      =
                                                               2

Mg. Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2020        17

---

<!-- Page 72 -->

Ecuaciones Diferenciales Parabólicas
 Una placa de acero, plana grande, de 2 cm. de espesor tiene una
 distribución inicial de temperaturas representada por una función de
 la distancia desde una de las caras, de acuerdo a: u(x, 0) = 100.x
 para 0 <= x <= 1 y u(x, 0) = 100.(2-x) para 1 <= x <= 2.



                                                                           A >> 1
            E

                                     L >> 1


Ecuación de Flujo de Calor
             2                               Para el acero tenemos:
       ∂ u      ∂u                           Conductividad térmica k=0.13 cal/seg.cm. C
     k⋅ 2 = c⋅⋅                             Capacidad calórica    c=0.11 cal/g C
       ∂x        ∂t                          Densidad               =7.8 g/cm3

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020            18

---

<!-- Page 73 -->

Discretización de las Derivadas Parciales
Derivada Parcial de segundo orden expresada en forma de
diferencia centrada de orden 2.


      ∂ 2 u( xi , t j )     u( xi+1 , t j )−2⋅u(x i ,t j )+u( xi−1 ,t j ) h2 ∂ 4 u( ξi ,t j )
                          =                                              − ⋅
           ∂ x2                                h 2
                                                                          12      ∂ x4




Y expresando sólo el orden del error, tenemos:

     ∂2 u(x i ,t j )               u( x i+1 ,t j )−2⋅u( x i ,t j )+u( x i−1 ,t j )
                2
                          =                                  2
                                                                                     −O(h2 )
           ∂x                                            h

Mg. Ing. Francisco A. Lizarralde             Facultad de Ingeniería - UNMDP - 2020              19

---

<!-- Page 74 -->

Discretización de las Derivadas Parciales
  Derivada Parcial de primer orden expresada en forma de
  diferencia en avance de orden 1.


          ∂ u( x i ,t j )   u(x i , t j +1 )−u(x i ,t j ) Δ t ∂ 2 u(x i , t j )
                          =                              − ⋅          2
              ∂t                          Δt              2        ∂t




   Y expresando sólo el orden del error, tenemos:

                    ∂ u( x i ,t j )   u(x i ,t j +1 )−u(x i ,t j )
                                    =                              −O (Δ t )
                        ∂t                         Δt

Mg. Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2020       20

---

<!-- Page 75 -->

Cálculo del Flujo de Calor
 Utilizaremos la siguiente notación                                        (Caso Unidimensional)

                                                      j
                          ∂ u2
                                                     ui+1 −2⋅uij +ui−1
                                                                    j

                             2 x= x
                          ∂ x t=t  ∣=
                                           j
                                               i
                                                            (Δ x)
                                                                     2
                                                                              −O ((Δ x)2 )


                                                                           Diferencia Central

      Diferencia Ascendente

                                                    j +1      j
                       ∂u         u −u
                             ∣
                       ∂ t t =t
                           x=x
                                =
                                   j
                                    Δt
                                       −O(Δ t )
                                       i
                                                   i         i




Usamos subíndices para denotar posición y supraíndices para denotar tiempo.

Mg. Ing. Francisco A. Lizarralde                   Facultad de Ingeniería - UNMDP - 2020           21

---

<!-- Page 76 -->

Método Explícito
Reemplazando en la Ecuación del flujo de Calor ( Unidimensional ),
obtenemos:
                                       2
                                       ∂ u      ∂u
                                     k⋅ 2 = c⋅⋅
                                       ∂x        ∂t



     u    j
         i1   −2⋅u ui
                       j       j
                               i−1                                          uij1−uij
                x
                           2
                                                                               t

Usamos subíndices para denotar posición y supraíndices para denotar tiempo.

Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2020           22

---

<!-- Page 77 -->

Método Explícito
Por lo tanto, la Ecuación del flujo de Calor ( Unidimensional ), queda
como :
                            j
                           ui1 −2⋅uijui−1
                                         j
                                                              uij1−uij
                  k⋅
                                   x
                                        2             = c⋅⋅
                                                                 t           
 Agrupando convenientemente, obtenemos:

                  k⋅ t                       2⋅k⋅ t
  u   i
       j1
              =
                c⋅⋅ x2
                              j    j
                          ⋅ui1ui−1  1−
                                            c⋅⋅ x 2
                                                        ⋅uij
                                                                                  
Usamos subíndices para denotar posición y supraíndices para denotar tiempo.
Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020           23

---

<!-- Page 78 -->

Método Explícito

                   k⋅Δ t                       2⋅k⋅Δ t
  u   i
       j+1
              =
                c⋅⋅(Δ x)2
                              j     j
                          ⋅(ui+1 +ui−1 )+ 1−
                                             c⋅⋅(Δ x )2
                                                         ⋅uij
                                                              (                   )
                                         k⋅ t
  Si denominamos:                  r =          2
                                       c⋅⋅ x

 Obtenemos finalmente:

                        j1              j          j                         j
                   u   i       = r⋅u   i1   u   i−1     1−2⋅r ⋅u      i


Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2020            24

---

<!-- Page 79 -->

Método Explícito
 De esta expresión general

                         j1                j           j                        j
                    u   i          = r⋅u   i1   u   i−1     1−2⋅r ⋅u     i




   Si r < 1/2, tendremos una mejora en la exactitud.
   Se puede demostrar que eligiendo el r = 1/6 tiene una
   ventaja especial que minimiza el error de truncamiento.
   Esta exactitud está limitada por los errores dependien-
   tes del tamaño de Δx.
   Si r > 1/2, el método puede tornarse inestable.
Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2020        25

---

<!-- Page 80 -->

Método Explícito
  Esta expresión general:

                          j1                j          j                          j
                     u   i         = r⋅u   i1   u    i−1     1−2⋅r ⋅u      i




   Si hacemos r = 0.5, nos queda:

                                                            j          j
                                          j1         u   i1   u   i−1   
                                     u   i      =
                                                                 2

Mg. Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2020        26

---

<!-- Page 81 -->

Valores utilizados
Si adoptamos:
                                        k⋅Δ t      1
                                   r=            =
                                      c⋅⋅(Δ x)2
                                                   2



Y calculamos Δt, en base a los demás datos del problema de la placa
de acero, obtenemos:
                                                    2
                              c⋅⋅ x
                         t =           =0,206 seg.
                                 2⋅k

Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2020   27

---

<!-- Page 82 -->

Temperaturas Calculadas
Condiciones iniciales:                      u(x, 0) = 100.x                para 0 <= x <= 1
                                            u(x, 0) = 100.(2-x)            para 1 <= x <= 2

                       La distribución de temperaturas es simétrica

            t             x=0      X=0,25     X=0,50 X=0,75             x=1.0   x=1.25
            0              0         25         50      75               100      75
          0,206            0         25         50      75                75      75
          0,412            0         25         50     62,5               75     62,5
          0,619            0         25        43,75   62,5              62,5    62,5
          0,825            0        21,88      43,75  53,12              62,5    53,12
          1,031            0        21,88      37,5   53,12             53,12    53,12
          1,238            0        18,75      37,5   45,31             53,12    45,31
          1,444            0        18,75      32,03  45,31             45,31    45,31
          1,65             0       16,015      32,03  38,67             45,31    38,67
          1,856            0       16,015      27,34  38,67             38,67    38,67
          2,062            0        13,67      27,34  33,01             38,67    33,01

Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020             28

---

<!-- Page 83 -->

Inestabilidad del Método Explícito




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   29

---

<!-- Page 84 -->

Inestabilidad del Método Explícito

    Los círculos rojos, para r=0.6, muestran extrema oscilación:
    los valores calculados son muy imprecisos. Los datos para
    r=0.4 son suaves y casi exactos con respecto a la solución
    analítica.
    La razón para esta gran diferencia en el comportamiento es
    que la utilización del radio r=0.6 introduce inestabilidad
    provocando gran crecimiento de los errores a medida que
    pasa el tiempo.
    Para valores de t>2, u toma valores negativos.
    Como vemos en la figura para r=0.4 los resultados son
    excelentes. En el gráfico anterior con r=0.5, se ha usado el
    valor límite para evitar inestabilidad.
    La oscilación de los puntos alrededor de la curva indica que la
    exactitud es apenas aceptable.


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   30

---

<!-- Page 85 -->

John Crank
Nació el 6 de febrero de 1916 en
Hindley, Inglaterra.
Trabajó en balística durante la
Segunda    Guerra      Mundial    y
posteriormente trabajó como físico-
matemático en el Courtaulds
Fundamental Research Laboratory
desde 1945 hasta 1957.
En 1940, junto a Phyllis Nicolson
perfeccionaron    el      método
resolución   de   E.D.D.P.     de
Richardson.
Falleció el 3 de octubre de 2006 en
Inglaterra.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   31

---

<!-- Page 86 -->

Phyllis (Lockett) Nicolson

Nació el 21 de setiembre de 1917
en Macclesfield, Inglaterra.
Durante la Segunda Guerra
Mundial trabajó en el desarrollo
de la teoría del magnetrón.
En 1940, junto a John Crank
perfeccionaron  el    método
resolución   de E.D.D.P.  de
Richardson.
Falleció el 6 de octubre de 1968
en Sheffield, Inglaterra.


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   32

---

<!-- Page 87 -->

Discretización de las Derivadas Parciales

   Derivada Parcial de primer orden expresada en forma de
   diferencia centrada de orden 1.


          ∂ u( x i ,t j )   u(x i ,t j +1 )−u(x i ,t j−1 ) Δ t 2 ∂3 u( x i , ξ j )
                          =                               −     ⋅        3
              ∂t                        2⋅Δ t               6        ∂t



     Y expresando sólo el orden del error, tenemos:

                   ∂ u( x i ,t j )   u(x i ,t j +1 )−u(x i ,t j−1 )
                                   =                                −O (Δ t 2 )
                       ∂t                        2⋅Δ t


Mg. Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2020          33

---

<!-- Page 88 -->

Diferencias Ascendentes y Centrales

      Diferencia Ascendente


                                       j1     j
                         ∂u         u      −u
                               ∣
                         ∂ t t =t
                             x=x
                                  =
                                   j
                                      i
                                       it
                                              i
                                                 −O  t 




                                            j1     j−1
                              ∂u         u      −u
                                   ∣
                              ∂ t t =t
                                  x=x
                                       =   i

                                           j
                                             2⋅ t
                                               i
                                                   i
                                                        −O  t 2
                                                                  


                                                                         Diferencia Central

Mg. Ing. Francisco A. Lizarralde                   Facultad de Ingeniería - UNMDP - 2020      34

---

<!-- Page 89 -->

Método de Crank-Nicolson
Si tomamos un desplazamiento en el tiempo igual a (∆t/2) y escribimos
la diferencia central de 1er. Orden en t = (j + ½), tenemos:


            ∂u                    uij+1−uij     Δt 2
                 ∣
            ∂ t tx=x
                  =t
                        i

                            1
                                =
                                    2⋅Δ t
                                            −O(( ) )
                                                2
                       j+
                            2         2


     Diferencias Centrales en t = (j + ½)


                                                                     j1    j
                                         ∂u                     u     −u       t 2

                                              ∣
                                         ∂ t tx=x
                                               =t
                                                    i

                                                   j
                                                        1
                                                            =       i
                                                                     t
                                                                           i
                                                                         −O 
                                                                               2
                                                                                  
                                                        2



Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2020          35

---

<!-- Page 90 -->

Método de Crank-Nicolson
Si tomamos un desplazamiento en el tiempo igual a (∆t/2) y escribimos
la diferencia central de 1er. Orden en t = (j + ½), tenemos:


                          ∂u                      uij1−uij       t 2
                          ∂ t tx=x
                                =t
                                   ∣   i

                                       j
                                            1
                                                =
                                                     t
                                                            −O 
                                                                  2
                                                                    
                                            2




                                                Gráficamente

                               (∆t/2)                                  (∆t/2)
                     j                                  j+1/2                             j+1


Usamos subíndices para denotar posición y supraíndices para denotar tiempo.
Mg. Ing. Francisco A. Lizarralde                  Facultad de Ingeniería - UNMDP - 2020         36

---

<!-- Page 91 -->

Método de Crank-Nicolson

 Para obtener la diferencia central de 2do. orden
 en el tiempo (∆t/2) hacemos un promedio entre las
 diferencias centrales de 2do. orden en t=j y t=j+1.



       2
     ∂ u                      1     ui+j 1−2⋅uij +ui−1
                                                   j           j+1
                                                             u i+1 −2⋅u ij+1 +u i−1
                                                                                 j+1

           ∣
     ∂ x2 t=t
          x= x    i

                 j+
                      1
                      2
                          =
                              2 (
                                ⋅
                                         (Δ x)2
                                                         +
                                                                      (Δ x)2           )       2
                                                                                       −O((Δ x) )




Usamos subíndices para denotar posición y supraíndices para denotar tiempo.

Mg. Ing. Francisco A. Lizarralde             Facultad de Ingeniería - UNMDP - 2020                 37

---

<!-- Page 92 -->

Método de Crank-Nicolson
Por lo tanto:
                                     2
                                     ∂ u      ∂u
                                   k⋅ 2 = c⋅⋅
                                     ∂x        ∂t


 Se transforma en:

       j         j    j        j+1       j +1    j +1
  k  u                      u                                                 uij+1−uij
  2    (
    ⋅ i +1
           −2⋅u i

           (Δ x )
                   +u
                   2
                      i−1
                          +   i +1 −2⋅u i

                                    (Δ x)
                                            2
                                              +u i−1
                                                                   )   = c⋅⋅    (Δt             )
    Diferencia Central                       Diferencia Central                      Diferencia Central
         en t = j                               en t = (j + 1)                          en t = (j + ½)

Mg. Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2020                       38

---

<!-- Page 93 -->

Método de Crank-Nicolson
Sabiendo que:
                                         k⋅ t
                                   r =
                                       c⋅⋅ x2


Obtenemos finalmente:
              Valores Próximos



       j+1
  −r⋅ui−1  +(2+2⋅r )⋅uij+1−r⋅ui+1
                              j+1      j
                                  =r⋅ui−1 +(2−2⋅r )⋅uij +r⋅ui+1
                                                            j




                                                                             Valores Anteriores

Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2020                        39

---

<!-- Page 94 -->

Método de Crank-Nicolson
              Nuevos Valores



              j+1                     j+1          j+1            j                       j          j
   −r⋅u      i−1    +(2+2⋅r )⋅u      i      −r⋅u   i+1   =r⋅u    i−1   +(2−2⋅r )⋅u +r⋅u   i          i+1



                                                                                Valores Anteriores




Si hacemos r = 1, la expresión anterior se simplifica notablemente:


                            j1              j1        j1             j          j
                    −u      i−1    4⋅u     i      −u   i1   = u      i−1   u    i1



Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2020                        40

---

<!-- Page 95 -->

Ejemplo de Aplicación

                              Un tubo de ensayo de 20 cm. de longitud es llenado
                              inicialmente con aire conteniendo 2% de vapores de
                              alcohol etílico. En el fondo del tubo hay un poco de
                              alcohol que se evapora en el gas estancado arriba.
                              El calor se transfiere al alcohol desde el ambiente
                              para mantener una temperatura constante de 30 C ;
                              la presión del vapor a esta temperatura es de 0.1
                              atmósferas.

               20cm
                                        La Ley de Difusión molecular
                                        establece el siguiente modelo
                                                                         2
                                                    ∂u    ∂ u
                                                       =D⋅ 2
                                                    ∂t    ∂x
Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2020    41

---

<!-- Page 96 -->

Ejemplo de Aplicación

           Aire
                               En el extremo superior del tubo, los vapores del
                               alcohol se disipan en el aire exterior, por lo tanto
                               la concentración es cero. Considerando
                               solamente los efectos de la difusión molecular,
                               determinar la concentración (u) de alcohol como
                               función del tiempo y la distancia x medida desde
                               la parte superior del tubo.
               20cm

                                       Para el alcohol etílico D=0.119 cm2/seg
                                       a 30 C y la presión del vapor es tal que
                                       el 10 % del volumen del alcohol en el
                                       aire está presente en la superficie.


                               Dividimos la longitud del tubo en 5 intervalos de 4 cm. cada uno.
              Alcohol

Mg. Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2020              42

---

<!-- Page 97 -->

Ejemplo de Aplicación

              Aire
                                   Considerando r = 1, hallamos el valor de Δt.
                                                             2
                                                 x 
                                           t =        =134,4 seg.
                                                  D

                  20cm

                                   A partir de la siguiente expresión
                                        j1            j1         j1          j   j
                                    −ui−1 4⋅ui −ui1 = ui−1ui1


                  Alcohol


Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2020           43

---

<!-- Page 98 -->

Ejemplo de Aplicación
                                   Y planteamos el sistema para t = 134.4 seg.
           Aire



                                      0.04⋅u1−u2 = 0.02.0
                                      −u14⋅u 2−u3 = 2.02.0
                                      −u24⋅u3 −u4 = 2.02.0
               20cm
                                      −u34⋅u 4−10.0 = 2.010.0


                                   Este método requiere de la resolución de un
                                   sistema de ecuaciones lineales para cada
                                   paso, afortunadamente se trata de un sistema
                                   tri-diagonal.
               Alcohol

Mg. Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2020   44

---

<!-- Page 99 -->

Ejemplo de Aplicación
           Aire




                                               RESULTADOS OBTENIDOS
                                   Tiempo          Valores de Concentración calculados en
               20cm                (en seg.)    x=0    x=4     x = 8 x = 12 x = 16 x = 20
                                      0.0        0       2       2       2        2       10
                                     134.4       0     0,98    2,019 3,072 5,992          10
                                     268.8       0     1,07    2,363 4,305 6,555          10
                                     403.2       0    1,276 2,861 4,762 6,962             10
                                     537.6       0    1,471 3,165 5,115 7,159             10




               Alcohol


Mg. Ing. Francisco A. Lizarralde               Facultad de Ingeniería - UNMDP - 2020           45

---

<!-- Page 100 -->

Comparación entre métodos


                                          (+) Requiere pocos cálculos.
          Método
          Explícito                        (-) Se vuelve inestable
                                               para valores de r > 0.5.


                                          (+) Estable aún para grandes
                                              valores de r.
  Método de
                                          (-) Requiere resolver un sistema
Crank-Nicolson                                de ecuaciones lineales para
                                              cada valor de t.


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   46

---

<!-- Page 101 -->

EDDP Hiperbólicas
La Ecuación de la Cuerda ( Unidimensional ) modela el desplazamiento
que se produce al estirar y soltar una cuerda tensada en sus extremos.

                                                                    Siendo:
                    2                                2
                ∂ u    T⋅g ∂ u                                         T la tensión aplicada
                     =    ⋅ 2                                          g la fuerza de gravedad
                ∂t 2
                        w ∂x                                           w el peso


Comenzaremos reemplazando las derivadas parciales por sus
equivalentes en diferencias finitas, con lo que obtenemos:

                    j1             j    j−1                      j             j       j
               u                                 T⋅g u
                   i      −2⋅u u
                           t 2
                                   i    i
                                               =
                                                  w
                                                    ⋅
                                                                 i1   −2⋅u u
                                                                         x 2
                                                                               i       i−1
                                                                                             
Mg. Ing. Francisco A. Lizarralde               Facultad de Ingeniería - UNMDP - 2020             47

---

<!-- Page 102 -->

EDDP Hiperbólicas

                    j1            j   j−1                        j            j     j
                 ui −2⋅ui ui                                   ui1−2⋅ui ui−1
                            t 2
                                               =
                                                 T⋅g
                                                  w
                                                     ⋅
                                                                        x 2          
   A partir de la expresión anterior, despejamos el valor de la solución
   en t = tj+1


                      2                                          2
           T⋅g⋅ t                                   T⋅g⋅ t
       j1
     ui =
            w⋅ x
                    
                    2
                       ⋅u
                            j
                           i1 u
                                  j
                                  i−1 −u i
                                           j−1
                                               2⋅ 1−
                                                       w⋅ x 2
                                                                
                                                                   ⋅u i
                                                                       j
                                                                                            
Mg. Ing. Francisco A. Lizarralde             Facultad de Ingeniería - UNMDP - 2020               48

---

<!-- Page 103 -->

EDDP Hiperbólicas

                  T⋅g⋅ t 2 j                       T⋅g⋅ t 2 j
     u   i
          j1
                =
                   w⋅ x 2
                                      j       j−1
                             ⋅ui1 ui−1 −ui 2⋅ 1−
                                                       w⋅ x 2 
                                                                 ⋅ui
                                                                            
                                                        2
                                         T⋅g⋅ t 
           Ahora si hacemos:                      2
                                                    = 1
                                          w⋅ x


           Nos queda finalmente:


                           uij+1 = ui+1
                                    j      j
                                        +ui−1 −uij−1

Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2020       49

---

<!-- Page 104 -->

EDDP Hiperbólicas

    Por medio de la siguiente expresión:

                                          T⋅g⋅ t 2
                                                   2
                                                      = 1
                                           w⋅ x



    Obtenemos el paso de avance temporal:


                                            x          w
                                   t =

                                           T⋅g
                                             w
                                                =  x⋅
                                                       T⋅g        
Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2020   50

---

<!-- Page 105 -->

EDDP Hiperbólicas
De la expresión en diferencias finitas resultante se observa la necesidad
de conocer los valores de u en t = -Δt, los cuales pueden obtenerse a
partir de las velocidades iniciales.

                        Diferencia Central

                                                         1     −1
                                       ∂u         u −u
                                         ∣
                                       ∂ t t =0
                                           x=x i
                                                ≈
                                                   2⋅ t
                                                         i     i




    Este valor, que podemos denominar v(x) es conocido, ya que
    forma parte de las condiciones iniciales:
                                   −1         1
                                   u
                                   i     =u −2⋅v ( x)⋅Δ t
                                              i

Mg. Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2020   51

---

<!-- Page 106 -->

EDDP Hiperbólicas
   A partir de esta expresión:
                                                  1
                                           u−1
                                            i  =u i −2⋅v ( x)⋅Δ t


   Sustituyendo en:

                                            j+1             j          j           j−1
                                       u   i       = u +u   i+1       i−1   −u    i



   Para el instante inicial j = 0, obtenemos:

                                   1              0        0          1
                             u =u +u
                                   i              i+1      i−1   −u +2⋅v ( x)⋅Δ t
                                                                      i


Mg. Ing. Francisco A. Lizarralde                   Facultad de Ingeniería - UNMDP - 2020   52

---

<!-- Page 107 -->

EDDP Hiperbólicas
Por lo tanto

                            1          0         0           1
                         u =u +u
                            i          i+1       i−1   −u +2⋅v ( x)⋅Δ t
                                                             i



 Reordenando la expresión anterior, obtenemos:

                                              0          0
                                   1   u +u   i+1        i−1
                                   u =
                                   i                           + v ( x )⋅Δ t
                                         2

 Esta expresión se utiliza únicamente en el cálculo de los valores
 correspondientes al primer paso del método.

Mg. Ing. Francisco A. Lizarralde             Facultad de Ingeniería - UNMDP - 2020   53

---

<!-- Page 108 -->

Ejemplo de EDPP Hiperbólica
  Una cuerda de banjo que mide 80 cm. de largo y pesa 1.0 gr. es
  traccionada con una fuerza F = 40 Kg., en un punto a 20 cm. de un
  extremo, se tira de la cuerda 0.6 cm. con respecto a la posición
  de equilibrio y luego se suelta.




                                   0,6 cm


                20 cm                                          60 cm



Calcular los desplazamientos a lo largo de la cuerda como una
función del tiempo, utilizando Δx=10 cm. ¿ En cuanto tiempo se
completa un ciclo del movimiento vibratorio ? A partir de ese valor,
calcular la frecuencia en la que vibra la cuerda.
Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2020   54

---

<!-- Page 109 -->

Ejemplo de EDPP Hiperbólica

                                   0,6 cm


                20 cm                                           60 cm



Como se supone que la cuerda se suelta luego de
estirarla, pero estando en reposo, la velocidad
inicial de la misma, es nula, por lo tanto:


                                     0         0
                              1u +u  i+1       i−1
                           u =i
                                 2

Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2020   55

---

<!-- Page 110 -->

Ejemplo de EDPP Hiperbólica
              Condiciones Iniciales:
              u(0, 0) = 0 ; u(20, 0)=0,6                    ; por lo tanto u(x) = 3*x/100
              U(20, 0) = 0,6 ; u(80, 0)=0                   ; por lo tanto u(x) = (80-x)/100
               ITER          0         10     20          30        40        50        60     70      80
                  0        0.00        0.30    0.60       0.50      0.40      0.30      0.20    0.10   0.00
                  1        0.00        0.30    0.40       0.50      0.40      0.30      0.20    0.10   0.00
                  2        0.00        0.10    0.20       0.30      0.40      0.30      0.20    0.10   0.00
                  3        0.00       -0.10    0.00       0.10      0.20      0.30      0.20    0.10   0.00
                  4        0.00       -0.10   -0.20      -0.10      0.00      0.10      0.20    0.10   0.00
                  5        0.00       -0.10   -0.20      -0.30     -0.20     -0.10      0.00    0.10   0.00
Período




                  6        0.00       -0.10   -0.20      -0.30     -0.40     -0.30     -0.20   -0.10   0.00
                  7        0.00       -0.10   -0.20      -0.30     -0.40     -0.50     -0.40   -0.30   0.00
                  8        0.00       -0.10   -0.20      -0.30     -0.40     -0.50     -0.60   -0.30   0.00
                  9        0.00       -0.10   -0.20      -0.30     -0.40     -0.50     -0.40   -0.30   0.00
                 10        0.00       -0.10   -0.20      -0.30     -0.40     -0.30     -0.20   -0.10   0.00
                 11        0.00       -0.10   -0.20      -0.30     -0.20     -0.10      0.00    0.10   0.00
                 12        0.00       -0.10   -0.20      -0.10      0.00      0.10      0.20    0.10   0.00
                 13        0.00       -0.10    0.00       0.10      0.20      0.30      0.20    0.10   0.00
                 14        0.00        0.10    0.20       0.30      0.40      0.30      0.20    0.10   0.00
                 15        0.00        0.30    0.40       0.50      0.40      0.30      0.20    0.10   0.00
                 16        0.00        0.30    0.60       0.50      0.40      0.30      0.20    0.10   0.00
                 17        0.00        0.30    0.40       0.50      0.40      0.30      0.20    0.10   0.00
                 18        0.00        0.10    0.20       0.30      0.40      0.30      0.20    0.10   0.00
                 19        0.00       -0.10    0.00       0.10      0.20      0.30      0.20    0.10   0.00
                 20        0.00       -0.10   -0.20      -0.10      0.00      0.10      0.20    0.10   0.00




          Mg. Ing. Francisco A. Lizarralde            Facultad de Ingeniería - UNMDP - 2020                   56

---

<!-- Page 111 -->

Ejemplo de EDPP Hiperbólica

                                   0,6 cm


                20 cm                                          60 cm

 Ahora podemos calcular el período T

              w              1
    T = Δ x⋅
             F⋅g
                 = 10⋅
                       √
                       80⋅40000⋅980         √
                                                  1
T = 0,000179 seg ⇒ frec=                               =350 Hz
                                                16⋅Δ t

Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2020   57

---

<!-- Page 112 -->

PREGUNTAS ...




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2020   58
