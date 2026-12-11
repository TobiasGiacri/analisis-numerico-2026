<!-- Source: CLASE7_23.pdf -->

<!-- Page 1 -->

Análisis Numérico
     para Ingeniería
               “En esta casa obedecemos las
               leyes de la termodinámica !!!”
Clase Nro. 7               Homero Simpson

---

<!-- Page 2 -->

Ecuaciones Diferenciales en Derivadas Parciales

Temas a tratar:

         Introducción a las Ecuaciones Diferenciales en
         Derivadas Parciales (EDDP)


         Método de las Diferencias Finitas


         Resolución de Ecuaciones Diferenciales Elípticas

 Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   2

---

<!-- Page 3 -->

Introducción a las EDDP
        Los fenómenos que varían en más de una
        dimensión espacial ó lo hacen con el tiempo y el
        espacio, a menudo son modelados como
        ecuaciones       diferenciales       que contienen
        derivadas parciales de una o más variables.

        De la gran cantidad de métodos numéricos
        disponibles, veremos solamente algunos basados
        en diferencias finitas, y los aplicaremos para
        resolver ciertos problemas, sobre dominios simples.

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   3

---

<!-- Page 4 -->

Simeón Poisson
Nació el 21 de junio de 1781 en
Pithiviers, Francia.

La primera memoria de Poisson sobre
la electricidad fue en 1812, en que
intentó calcular matemáticamente la
distribución de las cargas eléctricas
sobre la superficie de los conductores,
y en 1824, también demostró que estas
mismas formulaciones podían aplicarse
de igual forma al magnetismo.

Falleció el 25 de abril de 1840 en
Sceaux, Francia.


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   4

---

<!-- Page 5 -->

Ecuaciones Diferenciales Elípticas

                          Ecuación de Poisson

                              ∂2 u x , y  ∂2 u x , y
                                     2
                                                  2
                                                         =f  x , y
                                  ∂x           ∂y



     Permite modelar problemas estacionarios, es
     decir, invariables en el tiempo.

Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2023   5

---

<!-- Page 6 -->

Ecuaciones Diferenciales Elípticas
    Por ejemplo, en Electrostática, la Ecuación de
    Poisson en 3D, liga el potencial Electrostático
    con la densidad de carga.

      ∂2 Φ( x , y , z) ∂ 2 Φ(x , y , z) ∂2 Φ( x , y , z) −ρ ( x , y , z)
               2
                      +         2
                                       +         2
                                                        =     ε0
          ∂x                ∂y              ∂z

    Y si la densidad de carga es nula, se transforma
    en la Ecuación de Laplace :
                                           2
                                       ∇ Φ(r )=0

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   6

---

<!-- Page 7 -->

Pierre Simón Laplace
    Nació el 23 de marzo de 1749 en
    Beaumont-en-Auge, Francia.

    Es recordado como uno de los máximos
    científicos de todos los tiempos, a veces
    referido como el Newton de Francia,
    con unas fenomenales facultades
    matemáticas no poseídas por ninguno
    de sus contemporáneos.

    Con tan sólo 23 años de edad, Laplace
    demostró que la aceleración de Júpiter y
    el frenado de Saturno eran movimientos
    periódicos.

    Falleció el 5 de marzo de 1827 en Paris,
    Francia.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   7

---

<!-- Page 8 -->

Ecuación de Laplace
         La ecuación de Laplace es un caso
         particular de la ecuación de Poisson, en
         el que f(x, y, z) = 0.

               ∂2 Φ( x , y , z) ∂ 2 Φ(x , y , z) ∂2 Φ( x , y , z)
                        2
                               +         2
                                                +         2
                                                                  =0
                   ∂x                ∂y              ∂z

         Es decir,
                                      ∇ 2 Φ(r)=0

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   8

---

<!-- Page 9 -->

Ecuaciones Diferenciales Parabólicas

                         Ecuación de Difusión

   ∂T (x , y , z ,t)     ∂ 2 T ( x , y , z ,t ) ∂2 T ( x , y , z , t ) ∂ 2 T (x , y , z , t )
                     =k⋅[ 2                    +                      +                       ]
        ∂t               ∂x                            ∂y
                                                           2
                                                                              ∂z
                                                                                  2




    Permite modelar problemas de difusión de
    calor en medios homogéneos, variación de
    concentraciones, etc.

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023                          9

---

<!-- Page 10 -->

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

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   10

---

<!-- Page 11 -->

Condiciones del problema

     En un problema como el anterior, debe especificarse un
     conjunto de condiciones para poder resolverlo, por ejemplo:


     Especificar la distribución de calor para el
     tiempo cero. (Condiciones Iniciales)


     Especificar las condiciones en los extremos de la
     barra. (Condiciones de Frontera)

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   11

---

<!-- Page 12 -->

Condiciones de Frontera
    Caso 1 (Temperaturas constantes)
               T0                                                              TL


                    0                                                          L

    Si mantenemos los extremos de la barra a temperaturas constantes T 0 y TL



                                                       (T L−T 0 )
                                   lim u(x , t )=T 0 +           ⋅x
                                   t→∞                     L
Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2023        12

---

<!-- Page 13 -->

Condiciones de Frontera
Caso 2 (Aislamiento Térmico)
           T0                                                                 TL


                0                                                             L
  Si aislamos la barra de forma tal que el calor no fluya a través de sus extremos.


                                   ∂ u(0 , t )   ∂ u( L , t )
                                               =              = 0
                                      ∂x            ∂x

  La barra alcanzará finalmente una temperatura uniforme en toda su extensión.
Mg. Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2023        13

---

<!-- Page 14 -->

Ecuaciones Diferenciales Hiperbólicas
                        Ecuación de Onda

                                   2               2
                         ∂ u x ,t  ∂ u x ,t 
                          2                                                    ( Unidimensional )
                       ⋅      2
                                    =
                           ∂x          ∂ t2



 Permite modelar problemas como el de una cuerda
 que vibra estando sujeta en sus extremos, líneas de
 transmisión de energía eléctrica, etc.

Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2023                    14

---

<!-- Page 15 -->

Ecuaciones Diferenciales en Derivadas Parciales
     Si u es una función de dos variables x e y, podemos encontrar
     tres derivadas parciales de segundo orden.

                            2                   2                       2
                          ∂ u x , y   ∂ u x , y   ∂ u x , y
                                      ;             ;
                            ∂x  2
                                         ∂ x ∂  y       ∂y  2




    En las funciones con las que trataremos, no importa el orden
    de derivación.

                                      2                       2
                                    ∂ u x , y   ∂ u x , y
                                                ;
                                     ∂x∂ y         ∂ y∂x

 Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   15

---

<!-- Page 16 -->

Ecuaciones Diferenciales en Derivadas Parciales

     Las Ecuaciones Diferenciales en Derivadas Parciales que
     veremos son las de 2do. Orden, cuya forma general es:



        ∂2 u( x , y)      ∂ 2 u(x , y)    ∂2 u( x , y)     ∂u     ∂u
      A⋅       2
                     +2⋅B⋅             +C⋅       2
                                                       + D⋅   + E⋅   + F=0
           ∂x               ∂x∂ y            ∂y            ∂x     ∂y



      Los valores de los coeficientes A, B y C son los que
      determinan si una ecuación diferencial será del tipo
      Elíptica, Parabólica ó Hiperbólica.

 Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023    16

---

<!-- Page 17 -->

Clasificación

    De acuerdo a los valores de los coeficientes de las
    derivadas de segundo orden, podemos
    clasificar a las ecuaciones diferenciales en:


               Elípticas             si B2 – 4.A.C < 0
               Parabólicas si B2 – 4.A.C = 0
               Hiperbólicas si B2 – 4.A.C > 0
  Si los coeficientes A, B y C son funciones de x e y ,y/o u , la ecuación puede
  cambiar desde una clasificación a otra en diversos puntos del dominio.


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023           17

---

<!-- Page 18 -->

Clasificación de EDDP de Segundo Orden
                 Ecuación                         Nombre                         Tipo
                   2
               ∇ μ=0                             Laplace                      Elíptica

               ∇ 2 μ=f                           Poisson                      Elíptica

               ∂2 μ 2 2
                  2
                    =c ⋅∇ μ                      Onda                         Hiperbólica
               ∂t
               ∂μ       2
                   =k⋅∇ μ                        Difusión                     Parabólica
               ∂t
                   2
               ∇ μ=k⋅μ                           Helmholtz                    Elíptica

                             ∂μ ∂μ ∂μ
     El operador ∇ μ=(         ,   ,   ) se utiliza generalmente para describir problemas físicos .
                             ∂x ∂ y ∂z
Mg. Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2023                           18

---

<!-- Page 19 -->

Método de las Diferencias Finitas
      Consiste en reemplazar las derivadas por diferencias
      finitas, convirtiendo a la ecuación diferencial en una
      ecuación en diferencias.




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   19

---

<!-- Page 20 -->

Procedimiento a seguir

         Dividir la región de interés R en una grilla.

         Escribir la ecuación en diferencias correspondiente a cada
         punto en las intersecciones (nodos) de la grilla en la que
         se subdivide la región de interés R, en la cual los
         valores de función solución son desco-conocidos.

         Resolver el sistema de ecuaciones lineales resultantes, para
         obtener valores de la función solución en cada nodo.
         ( Obviamente serán aproximaciones al valor exacto ).
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   20

---

<!-- Page 21 -->

Discretización por Diferencias Finitas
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
                         a         xj               xj+1                   b
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023       21

---

<!-- Page 22 -->

Generación de la grilla de cálculo
       Para generar la grilla de cálculo en un dominio R rectangular, se
       eligen dos valores enteros m y n, y se subdivide la región, con
       pasos h y k respectivamente.

           Las intersecciones de
                                                                              (b−a)
           dichas subdivisiones                                            h=
           conformarán los nodos.                                               n


           Los nodos son los puntos
           en los cuales calcularemos                                         (d−c)
                                                                           k=
           la solución de la ecuación                                           m
           diferencial.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023              22

---

<!-- Page 23 -->

Discretización por Diferencias Finitas

      Desarrollamos la función f en Serie de Taylor alrededor
      del punto xi.

                                                                                   iv
                                              2 f ' ' ( xi)   3 f ' ' ' (x i )   4 f (ξ1 )
            f ( xi +h)=f (x i )+h⋅f ' ( xi )+h ⋅            +h ⋅               +h ⋅
                                                    2!               3!              4!



         Siendo:


                                          xi  1  x i h

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023                     23

---

<!-- Page 24 -->

Discretización por Diferencias Finitas
       De forma similar obtenemos:


                                                                                    iv
                                              2 f ' ' ( xi)   3 f ' ' ' (x i )   4 f (ξ 2 )
             f (xi −h)=f (x i )−h⋅f ' (x i )+h ⋅            −h ⋅               +h ⋅
                                                    2!               3!              4!



             Siendo:


                                           xi −h  2  x i

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023                      24

---

<!-- Page 25 -->

Discretización por Diferencias Finitas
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
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023                        25

---

<!-- Page 26 -->

Discretización por Diferencias Finitas
Por lo que                         f  x ih−2⋅f  x i f x i −h                            2  f iv
                                                                                                        
                                                                               = f ' '  x i h ⋅
obtenemos:                                          h2                                                12


                                                         x i −h    x ih

    Usando notación para sub-índices:

                                    f i1−2⋅f if i−1
                                                           = f i ' ' O h 2 
                                            h2


Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2023                                  26

---

<!-- Page 27 -->

Ecuaciones Diferenciales Elípticas
       Para resolver la ecuación de Laplace en una región del plano xy,
       subdividimos la región con líneas equiespaciadas, paralelas a x e y.


                                                      (i, j+1)
                  yj+1


                                    (i-1, j)          (i, j)         (i+1, j)
                  yj


                  yj-1                                (i, j-1)



                                   xi-1          xi               xi+1
Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2023      27

---

<!-- Page 28 -->

Discretización por Diferencias Finitas
  Tomando a y como constante y conociendo los valores de
  la función en los puntos xi-h, xi, y xi+h, podemos obtener la
  expresión de la diferencia centrada:


        2                                                                            4
      ∂ u(xi , y j )         u( x i+1 , y j )−2⋅u( x i , y j )+u( xi−1 , y j ) h2 ∂ u(ξ i , y j )
                           =                                                  − ⋅
            ∂x
                 2
                                                  h
                                                    2
                                                                               12    ∂x
                                                                                         4




                                   x i−1  i  x i1

Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2023                      28

---

<!-- Page 29 -->

Discretización por Diferencias Finitas

  Procediendo de igual forma, pero manteniendo x constante:



     ∂2 u( x i , y j )      u( x i , y j+1 )−2⋅u( xi , y j )+u( xi , y j−1) k 2 ∂4 u(x i , η j )
                          =                                                − ⋅
           ∂ y2                                  k 2
                                                                            12      ∂ y4




                                   y j−1   j  y j1


Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2023                         29

---

<!-- Page 30 -->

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


  2                u  x i 1 , y j −2⋅u  x i , y j u  x i −1 , y j        u x i , y j1 −2⋅u  x i , y j u  x i , y j−1 
∇ u  x , y ≈                                  2                                                           2                          =0
                                            h                                                            k


 Mg. Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2023                                                   30

---

<!-- Page 31 -->

Ecuación de Laplace

  2                u  x i 1 , y j −2⋅u  x i , y j u  x i −1 , y j        u x i , y j1 −2⋅u  x i , y j u  x i , y j−1 
∇ u  x , y ≈                                  2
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


 Mg. Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2023                                                   31

---

<!-- Page 32 -->

Ecuación de Laplace

                 2        ui+1, j −2⋅ui , j +ui−1, j ui , j+ 1−2⋅ui , j +ui , j−1
            ∇ u(x , y ) ≈             2
                                                    +             2
                                                                                  = 0
                                    h                           k



       Por último, si hacemos que los espaciamientos de la grilla sean
       iguales, es decir, h = k, la expresión anterior nos queda como:



             2        1
         ∇ u( x , y )≈ 2⋅[ ui+ 1, j −2⋅ui , j + ui−1, j + ui , j+ 1−2⋅ui , j + ui , j−1 ] = 0
                      h

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023                32

---

<!-- Page 33 -->

Condiciones de Contorno
    En los problemas que se modelan utilizando la ecuación de
    Laplace, se pueden presentar diferentes casos de
    condiciones de Contorno:


            Condiciones de Contorno de Dirichlet.


            Condiciones de Contorno de Neumann.


            Condiciones de Contorno Mixtas.

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   33

---

<!-- Page 34 -->

Condición de Contorno de Dirichlet
   En los problemas con condiciones de contorno de Dirichlet,
   se conocen los valores en la frontera de u(x,y), es decir,
   en la frontera de la región R.


       u ( x 1, y j ) = u1, j                  para 2 ≤ j ≤ m−1 (a la izquierda)

       u ( x i , y 1) = u i ,1 para 2 ≤ i ≤ n−1 (abajo)

       u ( x n , y j ) = u n , j para 2 ≤ j ≤ m−1 (a la derecha)

       u(x ,y
Mg. Ing. Francisco iA. Lizarralde
                             m             i , m depara
                                    ) = uFacultad             2 ≤ i ≤ n−1 (arriba )
                                                   Ingeniería - UNMDP - 2023          34

---

<!-- Page 35 -->

Condición de Contorno de Neumann
    Se utilizan cuando se especifican valores de la derivada
    direccional de u(x,y) en la dirección perpendicular al
    contorno R.

     En un problema de transmisión de calor podría
     significar, por ejemplo, que en un contorno aislado no
     hay flujo de calor a través de él.

     Por ejemplo, para R={(x,y): 0 ≤ x ≤ a ,0 ≤ y ≤ b } , la
     condición de contorno de la derivada para x = a es:
                                   ∂ u( x n , y j )
                                                    =u x ( x n , y j )=0
                                       ∂x
Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2023   35

---

<!-- Page 36 -->

Condición de Contorno de Neumann
     La ecuación de diferencias de Laplace para ( x n , y j )

                           un+1,j + un−1,j − 4 un,j+ un,j+1 + un,j−1= 0

     Donde el valor u n+1,j es desconocido pues está fuera del
     dominio R.

     Sin embargo, podemos utilizar la aproximación por
     diferencias centrales de la derivada:

                                   u n+1, j −u n−1, j
                                                      ≈u x ( x n , y j )=0
                                           2h
Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2023   36

---

<!-- Page 37 -->

Condición de Contorno de Neumann
      Ahora bien, si

                                   u n+1, j −u n−1, j
                                                      ≈u x ( x n , y j )=0
                                           2h

      entonces :                                un+1, j≈u n−1, j

       Por lo tanto, la ecuación de Laplace en diferencias para
       ( x n , y j ), queda de la forma:

                                   2un−1,j − 4 un,j + un,j+1 + un,j−1= 0
Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2023   37

---

<!-- Page 38 -->

Condición de Contorno Mixtas
       En ciertos problemas las condiciones de contorno pueden
       ser diferentes para cada borde. Por ejemplo, podríamos
       imaginar un dominio R={( x , y ): 0 ≤ x ≤ 20, 0 ≤ y ≤ 10 },
       como el del problema de la placa anterior, pero con las
       siguientes condiciones de contorno:

                         u(0,y) = 0             0 < y < 10 (Dirichlet)

                         u(20,y) = 1000 < y < 10 (Dirichlet)

                         ∂u(x,0) = 0            0 < x < 20 (Neumann)
                         ∂y
                         ∂u(x,10) = 0           0 < x < 20 (Neumann)
                         ∂y
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   38

---

<!-- Page 39 -->

Ejemplo de Discretización (I)
                                                                 (i, j+1)
                              yj+1

Considerando
                                              (i-1, j)           (i, j)       (i+1, j)
la misma                      yj
separación
horizontal y
vertical, es                                                     (i, j-1)
decir, h=k.                   yj-1

Nos queda:
                                            xi-1            xi               xi+1

      2        1
  ∇ u( x , y )≈ 2⋅[ ui+ 1, j −2⋅ui , j + ui−1, j + ui , j+ 1−2⋅ui , j + ui , j−1 ] = 0
               h
Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2023               39

---

<!-- Page 40 -->

Ejemplo de Discretización (II)
                                              (i, j+1)
       yj+1


                            (i-1, j)          (i, j)         (i+1, j)
       yj


       yj-1                                   (i, j-1)



                          xi-1           xi               xi+1

                           ui+1, j +ui−1, j +ui , j +1 +ui , j−1−4⋅ui , j = 0

Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2023    40

---

<!-- Page 41 -->

Ejemplo de Discretización (II)
Por lo tanto, de la siguiente expresión podemos depejar la incógnita
correspondiente al nodo i,j

                        ui+1, j +ui−1, j +ui , j +1 +ui , j−1−4⋅ui , j = 0


Nos queda de una forma, en la que podemos resolver el sistema
fácilmente aplicando los métodos iterativos ya vistos, como Jacobi o
Gauss-Seidel.

                                  1
                          ui , j = ⋅[ ui+1, j +ui−1, j +ui , j+1 +ui , j−1 ]
                                  4

Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2023      41

---

<!-- Page 42 -->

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

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   42

---

<!-- Page 43 -->

Cálculo con 3 nodos
                                               Tsup = 0

                  10

                                     u1                u2                  u3
        Tizq = 0                                                                 Tder = 100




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
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023                      43

---

<!-- Page 44 -->

Sistema resultante
                                     1
                                       2
                                        ⋅(0+0+u2 +0−4⋅u1 )=0
                                    5
                                    1
                                      2
                                       ⋅(0+0+u3 +u1−4⋅u 2 )=0
                                    5
                                   1
                                    2
                                     ⋅(0+0+100+u 2−4⋅u 3 )=0
                                   5

Y expresado en forma iterativa, como en el método de Jacobi, nos queda:


                                       (k +1)                    (k )
                                    u1      =(0+0+u2 +0)
                                   u2(k+1)=(0+0+u 3(k ) +u 1(k ) )
                                     (k +1)                 (k )
                                   u3      =(0+0+100+u 2 )

Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2023   44

---

<!-- Page 45 -->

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
                                                 0.00000          5.00000     0.00000
                                                 5.00000          5.00000     1.78571
                                                10.00000          5.00000     7.14286
                                                15.00000          5.00000    26.78571
                                                20.00000          5.00000   100.00000
        Línea en blanco
                                                 0.00000        10.00000      0.00000
                                                 5.00000        10.00000      0.00000
                                                10.00000        10.00000      0.00000
                                                15.00000        10.00000      0.00000
                                                20.00000        10.00000    100.00000

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023                45

---

<!-- Page 46 -->

Script GnuPlot

   # Script para graficar la solución de una EDP-Elíptica
   # Ultima actualización: 13/05/14

   #set terminal png
   #set output 'imagen.png'

   set pm3d map
   set nokey
   set title "Distribución de Temperaturas en una placa rectangular"
   splot 'temp.dat'




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   46

---

<!-- Page 47 -->

Gráfico de la solución con GnuPlot
     Gráfico de la solución con 3x1 = 3 nodos




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   47

---

<!-- Page 48 -->

Cálculo con 21 nodos



                                                 Tsup = 0
                   10
                              u1    u2     u3     u4      u5      u6         u7

                              u8    u9     u10    u11     u12     u13        u14
         Tizq = 0                                                                       Tder = 100
                              u15   u16    u17    u18     u19     u20        u21



                                                        Tinf = 0                   20



Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2023                           48

---

<!-- Page 49 -->

Solución con 21 puntos
                    x          y        Temp
                0.00000     0.00000    0.00000
                2.50000     0.00000    0.00000
                5.00000     0.00000    0.00000
                7.50000     0.00000    0.00000
                10.00000    0.00000    0.00000                   x         y        Temp
                12.50000    0.00000    0.00000               0.00000    7.50000    0.00000
                15.00000    0.00000    0.00000               2.50000    7.50000    0.35301
                17.50000    0.00000    0.00000               5.00000    7.50000    0.91318
                20.00000    0.00000   100.00000              7.50000    7.50000    2.01031
                                                             10.00000   7.50000    4.29572
                0.00000     2.50000    0.00000               12.50000   7.50000    9.15317
                2.50000     2.50000    0.35301               15.00000   7.50000   19.66318
                5.00000     2.50000    0.91318               17.50000   7.50000   43.21015
                7.50000     2.50000    2.01031               20.00000   7.50000   100.00000
                10.00000    2.50000    4.29572
                12.50000    2.50000    9.15317               0.00000    10.00000 0.00000
                15.00000    2.50000   19.66318               2.50000    10.00000 0.00000
                17.50000    2.50000   43.21015               5.00000    10.00000 0.00000
                20.00000    2.50000   100.00000              7.50000    10.00000 0.00000
                                                             10.00000   10.00000 0.00000
                0.00000     5.00000   0.00000                12.50000   10.00000 0.00000
                2.50000     5.00000   0.49885                15.00000   10.00000 0.00000
                5.00000     5.00000   1.28939                17.50000   10.00000 0.00000
                7.50000     5.00000   2.83235                20.00000   10.00000 100.00000
                10.00000    5.00000   6.01939
                12.50000    5.00000   12.65378
                15.00000    5.00000   26.28939
                17.50000    5.00000   53.17742

Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2023                  51

---

<!-- Page 50 -->

Gráfico de la solución con GnuPlot
      Gráfico de la solución con 7x3 = 21 nodos




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   52

---

<!-- Page 51 -->

Gráfico de la solución con GnuPlot
          Gráfico de la solución con 140x60 = 8400 nodos




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   53

---

<!-- Page 52 -->

Para tener en cuenta

    Las matrices resultantes son matrices de banda (no tri-diagonales).
    No es conveniente utilizar métodos directos ya que los elementos
    fuera de las bandas se convertirán en elementos distintos de cero.


    Es preferible utilizar métodos indirectos. Gauss-Seidel podría ser
    una buena elección, ya que las matrices resultantes son
    diagonalmente dominantes.


    Si es necesario resolver grandes sistemas, se produce una
    significativa reducción del tiempo de ejecución, aunque depende
    fuertemente de la elección de un buen vector de valores iniciales y
    de la precisión deseada.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   54

---

<!-- Page 53 -->

Método de Sobre-Relajación (SOR)
  Los métodos SOR (Succesive Over Relaxation) se
  crearon para acelerar la convergencia de Gauss-
  Seidel, sobre todo para cálculos manuales.
  A partir del esquema de Gauss-Seidel, podemos
  reescribir la expresión como:


                                                    i−1                    n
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
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023         55

---

<!-- Page 54 -->

Método de Sobre-Relajación (SOR)
                                                    i−1                      n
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
                                        (k +1)             (k )     ri
                                   x   i         = x      i       +
                                                                     aii
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023           56

---

<!-- Page 55 -->

Método de Sobre-Relajación (SOR)
 Una de las estrategias para acelerar la convergencia
 consiste en hacer cero la componente de mayor valor
 absoluto del residuo.

 Sin embargo, Southwell y sus colaboradores pronto
 observaron que llevar a cero a la componente máxima
 del residuo, era menos eficiente que ”relajarlo” a un
 valor más allá de cero (sobre-relajación), pues una
 componente nula del residuo, puede hacer crecer a
 las demás componentes.

 Partiendo de la expresión de Gauss Seidel, y afectando
 al residuo por un valor ω se puede obtener una mejora
 en la velocidad de convergencia.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   57

---

<!-- Page 56 -->

Método de Sobre-Relajación (SOR)
       Se puede demostrar que si el valor de ω mayor a 2
       el método diverge.

       Si el valor de ω es menor a 2 y mayor a 1 se denomina
       sobre-relajación y si es menor a 1 sub-relajación.


                                                                            (k )
                                        (k +1)            (k )     ω⋅r     i
                                   x   i         = x     i       +
                                                                    aii

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023           58

---

<!-- Page 57 -->

Método de Sobre-Relajación (SOR)
      Una técnica muy sencilla de aplicar es la técnica de sobre-
      relajación. La misma consiste en calcular los valores de los
      nodos de la malla en forma iterativa, en base al siguiente
      esquema.

                                   (k +1)             (k )           (k )
                                   u
                                   i, j         = u +ω⋅r
                                                      i, j           i, j              1<ω<2


     Donde:


                                       (k )        (k )         (k )         (k )         (k )
                      (k )         u   i+1, j   +u i−1, j    +u i , j+1   +u i , j−1   −4⋅u
                                                                                          i, j
                  r   i, j   =
                                                                  4
Mg. Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2023                   59

---

<!-- Page 58 -->

Gráfico de la solución con Sobre-Relajación
Gráfico de la solución con 280x120 = 33600 nodos




 Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   60

---

<!-- Page 59 -->

Método de Sobre-Relajación (SOR)
     El factor de Sobre-Relajación ω es un valor que se
     encuentra entre 1 y 2.

     A continuación se muestra una fórmula para calcular dicho
     factor en función de m y n (cantidad de divisiones
     horizontales y verticales) de la grilla a resolver.




                                                           4
                 ω =
                                                                           2

                                   √
                               2+ 4−[cos( π )+cos( π )]
                                         m−1      n−1

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023       61

---

<!-- Page 60 -->

Gráfico de la solución con Sobre-Relajación
Gráfico de la solución con 280x120 = 33600 nodos




 Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   62

---

<!-- Page 61 -->

Estimación de las condiciones iniciales
      Tener en cuenta que las temperaturas en cada punto son
      un promedio de las temperaturas de los puntos que lo
      rodean. Puesto que dentro del dominio no se genera
      energía, ningún punto puede tener mayor temperatura
      que la más alta, ni menor que la mínima de su entorno.


      Una técnica       para encontrar los valores iniciales
      necesarios para la utilización de métodos indirectos de
      resolución de sistemas lineales, consiste en resolver
      el problema con una malla tosca, consiguiendo
      una rápida solución y utilizar los valores obtenidos como
      valores iniciales de una malla más fina.
 Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   63

---

<!-- Page 62 -->

PREGUNTAS ...




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2023   64
