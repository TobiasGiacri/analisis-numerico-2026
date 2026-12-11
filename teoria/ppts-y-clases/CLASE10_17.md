<!-- Source: CLASE10_17.pdf -->

<!-- Page 1 -->

Análisis Numérico
     para Ingeniería

Clase Nro. 10

---

<!-- Page 2 -->

Ecuaciones Diferenciales

       Temas a tratar:
                      Resolución de Ecuaciones
                      Diferenciales Parabólicas.

                      Método Explícito.

                      Método de Crank-Nicolson

                      Resolución de Ecuaciones
                      Diferenciales Hiperbólicas.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017   2

---

<!-- Page 3 -->

Diferencias entre Elípticas y Parabólicas
      EDP Elípticas                                          EDP Parabólicas
    Poseen condiciones de                                    Poseen condiciones
    borde.                                                   iniciales y de borde.
    No dependen del tiempo.                                  Dependen del tiempo.
    Se aplican para resolver                                 Se aplican para resolver
    problemas estacionarios,                                 problemas, tales como:
    tales como:                                                   Conducción transitoria
          Distribución de calor en                                del calor.
          sólidos.                                                Difusión transitoria de
          Difusión de Partículas.                                 neutrones.
          Vibración de una                                        Comportamiento de
          membrana.                                               Fluídos.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017                    3

---

<!-- Page 4 -->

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
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017   4

---

<!-- Page 5 -->

Aplicación de las Diferencias Finitas




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017   5

---

<!-- Page 6 -->

Ejemplo de EDDP Parabólica
  La Ecuación del flujo de Calor ( Unidimensional ) modela la variación de
  temperatura a lo largo de una barra de longitud L .

                                                             Siendo:
                   2
             ∂ u      ∂u                                        k la conductividad térmica
           k⋅ 2 = c⋅⋅                                          c la capacidad calórica
             ∂x        ∂t                                       ρ la densidad del material



        Area
                                              dx



                                                             L
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017                     6

---

<!-- Page 7 -->

EDDP Parabólicas en 2D y 3D


                                                       
                                       2           2
                                 ∂ u ∂ u       ∂u
                              k⋅      2 = c⋅⋅
                                   2
                                 ∂x ∂ y         ∂t

   La función solución del problema (función u) no solamente
   obedece a la ecuación diferencial dada, sino que además debe
   satisfacer una condición inicial y un conjunto de condiciones
   de borde.




                                                               
                                   2          2             2
                           ∂ u ∂ u ∂ u       ∂u
                        k⋅   2
                                2  2 = c⋅⋅
                           ∂x ∂ y ∂z          ∂t
Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2017   7

---

<!-- Page 8 -->

Discretización de las Derivadas Parciales
    Derivada Parcial de segundo orden expresada en forma de
    diferencia centrada de orden 2.


        ∂ 2 u( xi , t j )     u(x i+1 , t j )−2⋅u(x i ,t j )+u( xi−1 ,t j ) h2 ∂ 4 u( ξi ,t j )
                            =                                              − ⋅
              ∂x
                   2
                                                 h
                                                   2
                                                                            12      ∂x
                                                                                       4




    Y expresando sólo el orden del error, tenemos:

         ∂2 u(x i ,t j )           u( x i+1 ,t j )−2⋅u( x i ,t j )+u( x i−1 ,t j )       2
                       2
                               =                              2
                                                                                     −O(h )
               ∂x                                         h

Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2017                        8

---

<!-- Page 9 -->

Discretización de las Derivadas Parciales
     Derivada Parcial de primer orden expresada en forma de
     diferencia en avance de orden 1.


             ∂ u( x i ,t j )   u(x i ,t j +1 )−u(x i ,t j ) Δ t ∂ 2 u(x i , t j )
                             =                             − ⋅          2
                 ∂t                         Δt              2        ∂t



       Y expresando sólo el orden del error, tenemos:

                        ∂ u( x i ,t j )   u(x i ,t j +1 )−u(x i ,t j )
                                        =                              −O (Δ t)
                            ∂t                         Δt

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017            9

---

<!-- Page 10 -->

Discretización de las Derivadas Parciales
      Derivada Parcial de primer orden expresada en forma de
      diferencia centrada de orden 1.

                                                                               3
             ∂ u( x i ,t j )   u(x i ,t j +1 )−u(x i ,t j−1 ) Δ t ∂ u( x i , ξ j )
                                                                           2
                             =                               −   ⋅       3
                 ∂t                        2⋅Δ t               6     ∂t



       Y expresando sólo el orden del error, tenemos:

                      ∂ u( x i ,t j )   u(x i ,t j +1 )−u(x i ,t j−1 )
                                      =                                −O (Δ t 2 )
                          ∂t                        2⋅Δ t

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017             10

---

<!-- Page 11 -->

Cálculo del Flujo de Calor
 Utilizaremos la siguiente notación                                              (Caso Unidimensional)

                                                           j
                                                               −2⋅uij +ui−1
                                                                         j

                                   ∣                      ui+1
                             2
                          ∂ u
                             2 x= x
                                    =                                     2
                                                                                   −O ((Δ x)2 )
                          ∂ x t=t          j
                                               i
                                                                  (Δ x)

                                                                                 Diferencia Central

      Diferencia Ascendente


                                     j +1     j
                                  u
                       ∂u
                             ∣
                       ∂ t t =t
                           x=x
                                =
                                   j
                                    i
                                       iΔt
                                          −u i
                                                −O(Δ t )


Usamos subíndices para denotar posición y supraíndices para denotar tiempo.
Mg. Ing. Francisco A. Lizarralde                   Facultad de Ingeniería - UNMDP - 2017                 11

---

<!-- Page 12 -->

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
                                   u(0,t) = c1           u(L,t) = c2

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017   12

---

<!-- Page 13 -->

Cálculo del Flujo de Calor




                                         Método Explícito
 Métodos de
 Resolución
                                         Método Implícito
                                                 (Crank-Nicolson)

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017   13

---

<!-- Page 14 -->

Método Explícito
   La Ecuación del flujo de Calor ( Unidimensional ) modela las variaciones
   de temperatura a lo largo de una barra de longitud L .

                                                 2
                                              ∂ u      ∂u
                                            k⋅ 2 = c⋅⋅
                                              ∂x        ∂t



                  j           j        j                                             j1    j
             u   i1   −2⋅u u
                             i        i−1                                       u   i −u   i

                        x
                                  2
                                                                                     t


  Usamos subíndices para denotar posición y supraíndices para denotar tiempo.
Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2017                   14

---

<!-- Page 15 -->

Método Explícito
Partiendo de la Ecuación del flujo de Calor ( Unidimensional ) discretizada.




                                                                                           
                             j           j        j                                j1    j
                         u   i1   −2⋅u u
                                        i        i−1                          u   i −u   i
                 k⋅                                        = c⋅⋅
                                    x
                                             2
                                                                                   t

  Y agrupando convenientemente, obtenemos:


    u   i
         j1
                =
                    k⋅ t
                  c⋅⋅ x2
                            ⋅u  j
                                i1 u  j
                                       i−1  1−
                                                   2⋅k⋅ t
                                                 c⋅⋅ x 2
                                                             ⋅u i
                                                                 j
                                                                                                 
 Usamos subíndices para denotar posición y supraíndices para denotar tiempo.
Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2017                            15

---

<!-- Page 16 -->

Método Explícito

    u   i
         j1
                =
                    k⋅ t
                  c⋅⋅ x2
                                j    j
                            ⋅ui1ui−1  1−
                                                2⋅k⋅ t
                                              c⋅⋅ x 2
                                                          ⋅uij
                                                                               
 Si denominamos:

                                          k⋅ t
                                    r =          2
                                        c⋅⋅ x

 Obtenemos finalmente:

                        j1               j          j                      j
                   u   i       = r⋅u    i1   u   i−1     1−2⋅r ⋅u   i

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017            16

---

<!-- Page 17 -->

Método Explícito
A partir de esta expresión general

                       j1              j           j                       j
                  u   i       = r⋅u   i1   u    i−1     1−2⋅r ⋅u    i



    Si r < 1/2, tendremos una mejora en la exactitud.
    Se puede demostrar que eligiendo el r = 1/6 tiene una
    ventaja especial que minimiza el error de truncamiento.
    Esta exactitud está limitada por los errores dependien-
    tes del tamaño de Δx.
    Si r > 1/2, el método puede tornarse inestable.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017        17

---

<!-- Page 18 -->

Método Explícito
    Esta expresión general:



                          j1                 j          j                        j
                     u   i         = r⋅u    i1   u   i−1     1−2⋅r ⋅u     i




       Si hacemos r = 0.5, nos queda:

                                                           j           j
                                           j1        u   i1   u   i−1    
                                      u   i      =
                                                                 2
Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2017            18

---

<!-- Page 19 -->

Ecuaciones Diferenciales Parabólicas
    Una placa de acero, plana grande, de 2 cm. de espesor tiene una
    distribución inicial de temperaturas representada por una función de
    la distancia desde una de las caras, de acuerdo a: u(x, 0) = 100.x
    para 0 <= x <= 1 y u(x, 0) = 100.(2-x) para 1 <= x <= 2.



                                                                                  A >> 1
              E

                                             L >> 1


  Ecuación de Flujo de Calor
                2                                   Para el acero tenemos:
         ∂ u      ∂u                                Conductividad térmica k=0.13 cal/seg.cm. C
       k⋅ 2 = c⋅⋅                                  Capacidad calórica    c=0.11 cal/g C
         ∂x        ∂t                               Densidad              =7.8 g/cm3

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017                    19

---

<!-- Page 20 -->

Discretización de las Derivadas Parciales
    Derivada Parcial de segundo orden expresada en forma de
    diferencia centrada de orden 2.

            2                                                                           4
          ∂ u( xi , t j )       u(x i+1 , t j )−2⋅u(x i ,t j )+u( xi−1 ,t j ) h2 ∂ u( ξi ,t j )
                              =                                              − ⋅
                ∂x
                     2
                                                   h
                                                     2
                                                                              12    ∂x
                                                                                       4




    Y expresando sólo el orden del error, tenemos:

         ∂2 u(x i ,t j )           u( x i+1 ,t j )−2⋅u( x i ,t j )+u( x i−1 ,t j )
                     2
                              =                                2
                                                                                     −O(h2 )
                ∂x                                         h
Mg. Ing. Francisco A. Lizarralde      Facultad de Ingeniería - UNMDP - 2017                       20

---

<!-- Page 21 -->

Discretización de las Derivadas Parciales
    Derivada Parcial de primer orden expresada en forma de
    diferencia en avance de orden 1.


            ∂ u( x i ,t j )   u(x i ,t j +1 )−u(x i ,t j ) Δ t ∂ 2 u(x i , t j )
                            =                             − ⋅          2
                ∂t                         Δt              2        ∂t




     Y expresando sólo el orden del error, tenemos:

                       ∂ u( x i ,t j )   u(x i ,t j +1 )−u(x i ,t j )
                                       =                              −O (Δ t)
                           ∂t                         Δt

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017           21

---

<!-- Page 22 -->

Cálculo del Flujo de Calor
 Utilizaremos la siguiente notación                                          (Caso Unidimensional)

                                                        j
                                                            −2⋅uij +ui−1
                                                                      j

                                   ∣                   ui+1
                             2
                           ∂ u
                              2 x= x
                                     =                                2
                                                                                −O ((Δ x)2 )
                           ∂ x t=t         j
                                               i
                                                              (Δ x)

                                                                             Diferencia Central

      Diferencia Ascendente

                                      j +1     j
                                   u
                        ∂u
                             ∣
                        ∂ t t =t
                            x=x
                                 =
                                   j
                                     i
                                       i Δt
                                           −u i
                                                 −O(Δ t )


Usamos subíndices para denotar posición y supraíndices para denotar tiempo.
Mg. Ing. Francisco A. Lizarralde               Facultad de Ingeniería - UNMDP - 2017                 22

---

<!-- Page 23 -->

Método Explícito
 Reemplazando en la Ecuación del flujo de Calor ( Unidimensional ),
 obtenemos:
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

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017               23

---

<!-- Page 24 -->

Método Explícito
  Por lo tanto, la Ecuación del flujo de Calor ( Unidimensional ), queda
  como :



                                                                                                 
                                  j            j        j                                j1    j
                             u   i1   −2⋅u ui        i−1                          u   i −u   i
                     k⋅                                          = c⋅⋅
                                        x
                                                   2
                                                                                         t

   Agrupando convenientemente, obtenemos:


     u   i
          j1
                =
                    k⋅ t
                  c⋅⋅ x2
                               j     j
                            ⋅ui1ui−1  1−
                                                2⋅k⋅ t
                                              c⋅⋅ x 2
                                                          ⋅uij
                                                                                                       
  Usamos subíndices para denotar posición y supraíndices para denotar tiempo.
Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2017                               24

---

<!-- Page 25 -->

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
                                                                     (             )
                                            k⋅ t
   Si denominamos:                    r =          2
                                          c⋅⋅ x

   Obtenemos finalmente:

                          j1                j          j                      j
                     u   i         = r⋅u   i1   u   i−1     1−2⋅r ⋅u   i


Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2017             25

---

<!-- Page 26 -->

Método Explícito
  De esta expresión general

                          j1                j           j                      j
                     u   i         = r⋅u   i1   u    i−1     1−2⋅r ⋅u   i




    Si r < 1/2, tendremos una mejora en la exactitud.
    Se puede demostrar que eligiendo el r = 1/6 tiene una
    ventaja especial que minimiza el error de truncamiento.
    Esta exactitud está limitada por los errores dependien-
    tes del tamaño de Δx.
    Si r > 1/2, el método puede tornarse inestable.
Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2017          26

---

<!-- Page 27 -->

Método Explícito
    Esta expresión general:

                             j1               j          j                      j
                        u   i      = r⋅u     i1   u   i−1     1−2⋅r ⋅u   i




      Si hacemos r = 0.5, nos queda:

                                                j      j
                                        j1 u i1 u i−1 
                                      ui =
                                                   2

Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2017            27

---

<!-- Page 28 -->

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

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017   28

---

<!-- Page 29 -->

Temperaturas Calculadas
Condiciones iniciales:                      u(x, 0) = 100.x                   para 0 <= x <= 1
                                            u(x, 0) = 100.(2-x)               para 1 <= x <= 2

                        La distribución de temperaturas es simétrica

           t             x=0       X=0,25      X=0,50 X=0,75                x=1.0   x=1.25
           0              0          25          50      75                  100      75
         0,206            0          25          50      75                   75      75
         0,412            0          25          50     62,5                  75     62,5
         0,619            0          25         43,75   62,5                 62,5    62,5
         0,825            0         21,88       43,75  53,12                 62,5    53,12
         1,031            0         21,88       37,5   53,12                53,12    53,12
         1,238            0         18,75       37,5   45,31                53,12    45,31
         1,444            0         18,75       32,03  45,31                45,31    45,31
         1,65             0        16,015       32,03  38,67                45,31    38,67
         1,856            0        16,015       27,34  38,67                38,67    38,67
         2,062            0         13,67       27,34  33,01                38,67    33,01

Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2017                    29

---

<!-- Page 30 -->

Inestabilidad del Método Explícito




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017   30

---

<!-- Page 31 -->

Inestabilidad del Método Explícito

      Los círculos blancos, para r=0.6, muestran extrema
      oscilación: los valores calculados son muy imprecisos. Los
      datos para r=0.4 son suaves y casi exactos con respecto a la
      solución analítica.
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

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017   31

---

<!-- Page 32 -->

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
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017   32

---

<!-- Page 33 -->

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
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017   33

---

<!-- Page 34 -->

Diferencias Ascendentes y Centrales

       Diferencia Ascendente


                                        j1     j
                                     u
                          ∂u
                          ∂ t t =t
                              x=x  ∣
                                   =   i

                                       j
                                         ti
                                            −u i
                                                  −O  t 




                                             j1     j−1
                                          u
                               ∂u
                               ∂ t t =t
                                   x=x ∣=   i    −u
                                              2⋅ t
                                                j
                                                    i
                                                    i
                                                         −O  t 2
                                                                   


                                                                           Diferencia Central

Mg. Ing. Francisco A. Lizarralde               Facultad de Ingeniería - UNMDP - 2017            34

---

<!-- Page 35 -->

Método de Crank-Nicolson
  Si tomamos un desplazamiento en el tiempo igual a (∆t/2) y escribimos
  la diferencia central de 1er. Orden en t = (j + ½), tenemos:


                                     uij+1−uij     Δt 2
              ∂u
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


                                                                     uij1−uij       t 2
                                                ∂u
                                                     ∣
                                                ∂ t tx=x
                                                      =t
                                                           i

                                                          j
                                                               1
                                                                   =
                                                                        t
                                                                               −O 
                                                                                     2
                                                                                       
                                                               2



Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2017                35

---

<!-- Page 36 -->

Método de Crank-Nicolson
  Si tomamos un desplazamiento en el tiempo igual a (∆t/2) y escribimos
  la diferencia central de 1er. Orden en t = (j + ½), tenemos:


                                                  uij1−uij       t 2
                             ∂u
                                   ∣
                             ∂ t tx=x
                                   =t
                                        i

                                       j
                                            1
                                                =
                                                     t
                                                            −O 
                                                                  2
                                                                    
                                            2




                                                Gráficamente

                                   (∆t/2)                            (∆t/2)
                        j                            j+1/2                      j+1


 Usamos subíndices para denotar posición y supraíndices para denotar tiempo.
Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2017         36

---

<!-- Page 37 -->

Método de Crank-Nicolson

    Para obtener la diferencia central de 2do. orden
    en el tiempo (∆t/2) hacemos un promedio entre las
    diferencias centrales de 2do. orden en t=j y t=j+1.



                                        j            j       j        j+1           j+1   j+1

              ∣                    (   ui+ 1−2⋅ui +ui−1              u i+1 −2⋅u i +u i−1
                                                                                                )
         2
       ∂ u                   1                                                                          2
          2 x= x
                            = ⋅                          2
                                                                 +                   2
                                                                                                −O((Δ x) )
       ∂ x t=t      i        2                (Δ x)                         (Δ x)
                        1
                   j+
                        2




Usamos subíndices para denotar posición y supraíndices para denotar tiempo.

Mg. Ing. Francisco A. Lizarralde            Facultad de Ingeniería - UNMDP - 2017                            37

---

<!-- Page 38 -->

Método de Crank-Nicolson
  Por lo tanto:
                                        2
                                     ∂ u      ∂u
                                   k⋅ 2 = c⋅⋅
                                     ∂x        ∂t


   Se transforma en:

         j         j    j        j+1       j +1    j +1
                                                                                  uij+1−uij
    k
    2
       u
         (
      ⋅ i +1
             −2⋅u i

             (Δ x )
                     +u
                     2
                        i−1
                            +
                              u i +1 −2⋅u i

                                      (Δ x)
                                              2
                                                +u i−1
                                                                    )      = c⋅⋅ (   Δt          )
      Diferencia Central                      Diferencia Central                      Diferencia Central
           en t = j                              en t = (j + 1)                          en t = (j + ½)

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017                               38

---

<!-- Page 39 -->

Método de Crank-Nicolson
  Sabiendo que:
                                         k⋅ t
                                   r =          2
                                       c⋅⋅ x


  Obtenemos finalmente:
                Valores Próximos



        j+1
   −r⋅ui−1  +(2+2⋅r )⋅uij+1−r⋅ui+1
                               j+1     j
                                   =r⋅ui−1 +(2−2⋅r )⋅uij +r⋅ui+1
                                                             j




                                                                           Valores Anteriores
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017                        39

---

<!-- Page 40 -->

Método de Crank-Nicolson
               Nuevos Valores



        j+1
   −r⋅ui−1  +(2+2⋅r )⋅uij+1−r⋅ui+1
                               j+1      j
                                   =r⋅ui−1 +(2−2⋅r )⋅uij +r⋅ui+1
                                                             j




                                                                                  Valores Anteriores




Si hacemos r = 1, la expresión anterior se simplifica notablemente:


                             j1           j1         j1                   j         j
                     −u      i−1   4⋅u   i      −u    i1     = u          i−1   u   i1


Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2017                              40

---

<!-- Page 41 -->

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
Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2017         41

---

<!-- Page 42 -->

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
                                           a 30  C y la presión del vapor es tal que
                                           el 10 % del volumen del alcohol en el
                                           aire está presente en la superficie.

                                   Dividimos la longitud del tubo en 5 intervalos de 4 cm. cada uno.
               Alcohol

Mg. Ing. Francisco A. Lizarralde         Facultad de Ingeniería - UNMDP - 2017                     42

---

<!-- Page 43 -->

Ejemplo de Aplicación
               Aire
                                   Considerando r = 1, hallamos el valor de Δt.
                                                                2
                                                   x 
                                             t =        =134,4 seg.
                                                    D

                   20cm

                                   A partir de la siguiente expresión
                                          j1            j1         j1           j         j
                                    −u    i−1   4⋅u     i     −u   i1     = u   i−1   u   i1




                   Alcohol

Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2017                          43

---

<!-- Page 44 -->

Ejemplo de Aplicación
                                   Y planteamos el sistema para t = 134.4 seg.
              Aire



                                      0.04⋅u1−u2 = 0.02.0
                                      −u14⋅u 2−u3 = 2.02.0
                                      −u24⋅u3−u4 = 2.02.0
                  20cm
                                      −u34⋅u 4−10.0 = 2.010.0


                                   Este método requiere de la resolución de un
                                   sistema de ecuaciones lineales para cada
                                   paso, afortunadamente se trata de un sistema
                                   tri-diagonal.
                  Alcohol

Mg. Ing. Francisco A. Lizarralde     Facultad de Ingeniería - UNMDP - 2017       44

---

<!-- Page 45 -->

Ejemplo de Aplicación
              Aire




                                               RESULTADOS OBTENIDOS
                                   Tiempo          Valores de Concentración calculados en
                  20cm             (en seg.)    x=0    x=4     x = 8 x = 12 x = 16 x = 20
                                      0.0        0       2       2       2        2       10
                                     134.4       0     0,98    2,019 3,072 5,992          10
                                     268.8       0     1,07    2,363 4,305 6,555          10
                                     403.2       0    1,276 2,861 4,762 6,962             10
                                     537.6       0    1,471 3,165 5,115 7,159             10




                  Alcohol

Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2017                  45

---

<!-- Page 46 -->

Comparación entre métodos


                                                 (+) Requiere pocos cálculos.
           Método
           Explícito                             (-) Se vuelve inestable
                                                     para valores de r > 0.5.


                                                 (+) Estable aún para grandes
                                                     valores de r.
  Método de
                                                 (-) Requiere resolver un sistema
Crank-Nicolson                                       de ecuaciones lineales para
                                                     cada valor de t.

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017        46

---

<!-- Page 47 -->

EDDP Hiperbólicas
La Ecuación de la Cuerda ( Unidimensional ) modela el desplazamiento
que se produce al estirar y soltar una cuerda tensada en sus extremos.

                                                                    Siendo:
                    2                              2
                 ∂ u    T⋅g ∂ u                                        T la tensión aplicada
                      =    ⋅ 2                                         g la fuerza de gravedad
                 ∂t 2
                         w ∂x                                          w el peso


 Comenzaremos reemplazando las derivadas parciales por sus
 equivalentes en diferencias finitas, con lo que obtenemos:



                                                                                      
                  j1              j   j−1                      j              j   j
                ui −2⋅ui ui                   T⋅g            ui1−2⋅ui ui−1
                                             =     ⋅
                          t 2                w                      x 2

Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2017                     47

---

<!-- Page 48 -->

EDDP Hiperbólicas



                                                                                      
                     j1           j     j−1                       j           j   j
                  ui −2⋅ui ui                   T⋅g             ui1−2⋅ui ui−1
                                               =     ⋅
                             t 2               w                      x 2



     A partir de la expresión anterior, despejamos el valor de la solución
     en t = tj+1




                                                                                          
                        2                                    2
         j1 T⋅g⋅ t       j    j       j−1     T⋅g⋅ t       j
       ui =           2
                         ⋅ui1 ui−1 −ui 2⋅ 1−          2
                                                               ⋅ui
              w⋅ x                              w⋅ x 


Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2017                   48

---

<!-- Page 49 -->

EDDP Hiperbólicas

      u   i
           j1
                 =
                   T⋅g⋅ t 2 j
                    w⋅ x 2
                                       j       j−1
                              ⋅ui1 ui−1 −ui 2⋅ 1−
                                                       T⋅g⋅ t 2 j
                                                        w⋅ x 2
                                                                  ⋅ui
                                                                                 
                                                      T⋅g⋅ t 2
            Ahora si hacemos:                                  2
                                                                  = 1
                                                       w⋅ x


            Nos queda finalmente:

                                    j+1            j          j           j−1
                             u     i      = u +u   i+1       i−1   −u    i

Mg. Ing. Francisco A. Lizarralde          Facultad de Ingeniería - UNMDP - 2017       49

---

<!-- Page 50 -->

EDDP Hiperbólicas
     Por medio de la siguiente expresión:

                                             T⋅g⋅ t 2
                                                      2
                                                         = 1
                                              w⋅ x



     Obtenemos el paso de avance temporal:



                                   t =

                                              
                                                x
                                                T⋅g
                                                 w
                                                    =  x⋅
                                                            w
                                                           T⋅g         
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017   50

---

<!-- Page 51 -->

EDDP Hiperbólicas
De la expresión en diferencias finitas resultante se observa la necesidad
de conocer los valores de u en t = -Δt, los cuales pueden obtenerse a
partir de las velocidades iniciales.

                         Diferencia Central

                                                    1   −1
                                                  u
                                       ∂u
                                            ∣
                                       ∂ t tx=x
                                             =0
                                                ≈
                                                  i
                                                    i −u
                                                   2⋅ t
                                                         i




     Este valor, que podemos denominar v(x) es conocido, ya que
     forma parte de las condiciones iniciales:
                                   −1             1
                                   u
                                   i       =u −2⋅v ( x)⋅Δ t
                                                  i

Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2017   51

---

<!-- Page 52 -->

EDDP Hiperbólicas
     A partir de esta expresión:
                                             −1           1
                                           u i      =u −2⋅v ( x)⋅Δ t
                                                          i


     Sustituyendo en:

                                            j+1            j           j            j−1
                                       u   i       = u +u  i+1        i−1   −u     i



     Para el instante inicial j = 0, obtenemos:

                                   1              0       0          1
                               u =u +u
                                   i              i+1     i−1   −u +2⋅v ( x)⋅Δ t
                                                                     i

Mg. Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2017          52

---

<!-- Page 53 -->

EDDP Hiperbólicas
   Por lo tanto

                               1         0         0           1
                            u =u +u
                               i         i+1       i−1   −u +2⋅v ( x)⋅Δ t
                                                               i



   Reordenando la expresión anterior, obtenemos:

                                                0          0
                                   1   u +u     i+1        i−1
                                   u =
                                   i                             + v ( x )⋅Δ t
                                         2

   Esta expresión se utiliza únicamente en el cálculo de los valores
   correspondientes al primer paso del método.
Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2017     53

---

<!-- Page 54 -->

Ejemplo de EDPP Hiperbólica
     Una cuerda de banjo que mide 80 cm. de largo y pesa 1.0 gr. es
     traccionada con una fuerza F = 40 Kg., en un punto a 20 cm. de un
     extremo, se tira de la cuerda 0.6 cm. con respecto a la posición
     de equilibrio y luego se suelta.




                                   0,6 cm


                  20 cm                                           60 cm



 Calcular los desplazamientos a lo largo de la cuerda como una
 función del tiempo, utilizando Δx=10 cm. ¿ En cuanto tiempo se
 completa un ciclo del movimiento vibratorio ? A partir de ese valor,
 calcular la frecuencia en la que vibra la cuerda.
Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017   54

---

<!-- Page 55 -->

Ejemplo de EDPP Hiperbólica

                                       0,6 cm


                  20 cm                                              60 cm



 Como se supone que la cuerda se suelta luego de
 estirarla, pero estando en reposo, la velocidad
 inicial de la misma, es nula, por lo tanto:


                                          0         0
                                 u +u
                                   1      i+1       i−1
                             u =   i
                                   2

Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2017   55

---

<!-- Page 56 -->

Ejemplo de EDPP Hiperbólica
   Condiciones Iniciales:
   u(0, 0) = 0 ; u(20, 0)=0,6                       ; por lo tanto u(x) = 3*x/100
   U(20, 0) = 0,6 ; u(80, 0)=0                      ; por lo tanto u(x) = (80-x)/100
              ITER          0        10            20        30       40        50      60      70      80
                 0        0.00        0.30         0.60      0.50      0.40      0.30    0.20    0.10   0.00
                 1        0.00        0.30         0.40      0.50      0.40      0.30    0.20    0.10   0.00
                 2        0.00        0.10         0.20      0.30      0.40      0.30    0.20    0.10   0.00
                 3        0.00       -0.10         0.00      0.10      0.20      0.30    0.20    0.10   0.00
                 4        0.00       -0.10        -0.20     -0.10      0.00      0.10    0.20    0.10   0.00
                 5        0.00       -0.10        -0.20     -0.30     -0.20     -0.10    0.00    0.10   0.00
Período




                 6        0.00       -0.10        -0.20     -0.30     -0.40     -0.30   -0.20   -0.10   0.00
                 7        0.00       -0.10        -0.20     -0.30     -0.40     -0.50   -0.40   -0.30   0.00
                 8        0.00       -0.10        -0.20     -0.30     -0.40     -0.50   -0.60   -0.30   0.00
                 9        0.00       -0.10        -0.20     -0.30     -0.40     -0.50   -0.40   -0.30   0.00
                10        0.00       -0.10        -0.20     -0.30     -0.40     -0.30   -0.20   -0.10   0.00
                11        0.00       -0.10        -0.20     -0.30     -0.20     -0.10    0.00    0.10   0.00
                12        0.00       -0.10        -0.20     -0.10      0.00      0.10    0.20    0.10   0.00
                13        0.00       -0.10         0.00      0.10      0.20      0.30    0.20    0.10   0.00
                14        0.00        0.10         0.20      0.30      0.40      0.30    0.20    0.10   0.00
                15        0.00        0.30         0.40      0.50      0.40      0.30    0.20    0.10   0.00
                16        0.00        0.30         0.60      0.50      0.40      0.30    0.20    0.10   0.00
                17        0.00        0.30         0.40      0.50      0.40      0.30    0.20    0.10   0.00
                18        0.00        0.10         0.20      0.30      0.40      0.30    0.20    0.10   0.00
                19        0.00       -0.10         0.00      0.10      0.20      0.30    0.20    0.10   0.00
                20        0.00       -0.10        -0.20     -0.10      0.00      0.10    0.20    0.10   0.00

  Mg. Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2017                             56

---

<!-- Page 57 -->

Ejemplo de EDPP Hiperbólica

                                   0,6 cm


                  20 cm                                          60 cm

   Ahora podemos calcular el período T


      T = Δ x⋅
                w
               F⋅g
                   = 10⋅
                         √     1
                         80⋅40000⋅980       √
                              1
  T = 0,000179 seg ⇒ frec =        =350 Hz
                            16⋅Δ t

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017   57

---

<!-- Page 58 -->

PREGUNTAS ...




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2017   58
