<!-- Source: Clase 4 (TP 02).pdf -->

<!-- Page 1 -->

Análisis Numérico
     para Ingeniería

Clase Nro. 4

---

<!-- Page 2 -->

Ecuaciones Diferenciales Ordinarias


     Sistemas de EDOs de 1er. Orden.

     Transformación de EDOs de orden n.

     Resolución de Sistemas de 1er. Orden.

     Estabilidad del método de Runge-Kutta (4to.)

     Estrategias de ajuste del paso h.

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   2

---

<!-- Page 3 -->

Sistemas de EDOs de 1er. orden

     Infinidad de problemas de diversas áreas del
     conocimiento como la física, la química, la biología,
     la economía, la ingeniería, etc. se expresan a
     menudo en términos de ecuaciones diferenciales
     ordinarias.
     Estas ecuaciones pueden estar relacionadas entre
     sí, por lo que conforman sistemas de ecuaciones
     diferenciales.
     Las ecuaciones diferenciales de orden n, pueden
     transformarse en sistemas de ecuaciones de primer
     orden, para su resolución.

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   3

---

<!-- Page 4 -->

Ejemplo de Sistemas de EDOs
El modelo SIR, desarrollado por el químico escocés William
Ogilvy Kernack y el matemático A.G. McKendrick , modela
la evolución de una enfermedad infecto-contagiosa.


El modelo divide                                                      MODELO SIR
a la población en                  SUCEPTIBLE
individuos                                                          dS
suceptibles de                                                         =−⋅I⋅S
                                                                    dt
ser infectados,                    INFECTADO                        dI
individuos                                                             =⋅I⋅S−v⋅I
infectados e                                                        dt
individuos                                                          dR
                                                                       =v⋅I
recuperados de                     RECUPERADO                       dt
la enfermedad.

Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2019           4

---

<!-- Page 5 -->

Ejemplo de Sistemas de EDOs
En el año 1978 en la revista científica British Medical Journal
se publicaron los datos de un brote de gripe en un internado
del norte de Inglaterra que se extendio del 22 de enero al 4
de febrero, infectando a 512 de las 763 personas que allí
estudiaban.

Debido a que en este caso concreto se cuenta con datos
reales y la cantidad de individuos permanece constante, es
un escenario ideal para corroborar la exactitud del modelo
SIR para predecir la evolución de la infección.

 Precisamente para este caso en particular se han
 determinado los siguientes valores: v = 0.4477 y β = 0.0022.

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   5

---

<!-- Page 6 -->

Ejemplo de Sistemas de EDOs
  En este caso los valores iniciales son:
  Individuos Infectados:  I0 = 1,
  Individuos Suceptibles: S0 = 762,
  Individuos Recuperados: R0 = 0




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   6

---

<!-- Page 7 -->

EDOs de orden n
Una EDO de orden n puede transformarse en un sistema de n
ecuaciones de primer orden.
                           n                                        2               n−1
                     d y              dy d y  d   y
                          =f  x , y , , 2, , n−1 
                     dx n
                                      dx dx   dx

                   y∣x= x = y 00


                   dy
                       ∣
                   dx x= x
                           = y '0
                                   0

                     (2)                                                    CONDICIONES
                   d y
                      2
                   dx x= x
                   ………………
                               ∣
                             = y ' '0
                                           0
                                                                             INICIALES

                   d(n−1) y
                   dx n−1 x = x
                                = y 0
                                       ∣
                                    (n−1)

                                               0



Mg. Ing. Francisco A. Lizarralde                   Facultad de Ingeniería - UNMDP - 2019      7

---

<!-- Page 8 -->

Algoritmo de transformación
Las EDOs de orden n se transforman en sistemas de n ecuaciones
de primer orden para poder resolverlas con los métodos ya vistos.


     dn y             dy d 2 y d n−1 y
          =f  x , y , , 2, , n−1 =f  x , y , p , q , , w 
     dx n
                      dx dx      dx

                    dy
                         = y '= p
                    dx
                      2
                    d y                                             Sustituimos cada
                        2
                            = y ' '= p '= q                         derivada por una
                    dx
                    
                                                                     nueva variable.
                    d n−1 y
                        n−1
                              =z '= w
                    dx

Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2019           8

---

<!-- Page 9 -->

Ejemplo (I)

Ecuación diferencial de orden 3
     y ' ' 'x⋅y ' '−x⋅y '−2⋅y=x
     x 0=0 ; y x = y ' ' x =0 ; y ' x =1
                              0    0                      0




Sistema de 3 ecuaciones diferenciales de 1er. orden

     y '= p                                                           Sustituimos cada
                                                                      derivada por una
     p '= q                                                            nueva variable.
     q '= x− x⋅q x⋅p2⋅y


Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2019             9

---

<!-- Page 10 -->

Ejemplo (II)
 La fuerza de atracción gravitatoria que experimenta un cuerpo que se
 mueve en el espacio rodeado por otros cuerpos, puede describirse
 por medio de la siguiente ecuación diferencial de segundo orden.


                                   2 n
                               ∂ qi     −G⋅m i⋅m j⋅(q i−q j )
                           m i⋅ 2 =∑            3
                               ∂t   i=1        ri, j
                                        i≠ j




   Siendo :


                                       r i , j=∥q i −q j∥

Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2019   10

---

<!-- Page 11 -->

Ejemplo de aplicación

 Calcular la trayectoria de un cometa que se desplaza en la
 proximidad de un planeta, considerando la siguiente ecuación
 diferencial, que considera despreciables a las fuerzas inducidas por
 otros cuerpos más lejanos ó con masas mucho más pequeñas.


                                   2
                                 ∂ q i −G⋅m1⋅m2⋅(q 1−q 2 )
                              m2⋅ 2 =          3
                                 ∂t          r 1,2


 Este modelo es particularmente interesante, ya que en el caso de 3 ó
 más cuerpos, que interactúan gravitatoriamente entre sí, no es
 posible calcular, en forma analítica, la solución a este problema.

Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2019   11

---

<!-- Page 12 -->

Trayectoria del Cometa
En este caso, además la posición del planeta no permanece fija, sino
que posee un leve desplazamiento circular.




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   12

---

<!-- Page 13 -->

Resolución completa de un problema
   Sistema Masa – Resorte - Amortiguador




Sistema de 2 ecuaciones diferenciales de orden 2

      M 1⋅y ' ' 1 +B 1⋅y ' 1 +k 1⋅y 1−B 1⋅y ' 2−k 2⋅y 2=F 1 (t )
      −B 1⋅y ' 1−k 1⋅y 1 + M 2⋅y ' ' 2 +B 1⋅y ' 2 +(k 1 +k 2 )⋅y 2=0

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   13

---

<!-- Page 14 -->

Transformación del Ejemplo (II)

   Sistema de 2 ecuaciones diferenciales de orden 2
           M 1⋅y ' ' 1B1⋅y ' 1k 1⋅y 1−B 1⋅y ' 2−k 2⋅y 2=F 1 t 
           −B 1⋅y ' 1−k 1⋅y 1M 2⋅y ' ' 2B 1⋅y ' 2k 1k 2 ⋅y 2=0


  Sistema de 4 ecuaciones diferenciales de 1er. orden
                      y 1 '= v 1
                             F1  t − B1⋅v 1  B1⋅v 2 − k 1⋅y 1  k 2⋅y 2
                      v 1 '=
                                                 M1
                      y 2 '= v 2
                             B1⋅v 1  k 1⋅y 1− B1⋅v 2 − k1  k 2 ⋅y 2
                      v 2 '=
                                                M2

Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2019   14

---

<!-- Page 15 -->

Implementación con vectores

La utilización de vectores simplifica notablemente la
implementación de los métodos para resolver sistemas
de ecuaciones diferenciales.




    v=          t         y1        v1       y2        v2                Vector de variables
              v(0)       v(1)      v(2)     v(3)      v(4)


  vp =         1          y'1      v'1       y'2       v'2               Vector de derivadas
             vp(0)       vp(1)     vp(2)    vp(3)     vp(4)




Mg. Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2019               15

---

<!-- Page 16 -->

Implementación con vectores (II)

            y 1 '= v 1
                   F1  t − B1⋅v 1  B1⋅v 2 − k1⋅y 1  k 2⋅y 2
            v 1 '=
                                       M1
            y 2 '= v 2
                   B1⋅v 1  k 1⋅y 1− B1⋅v 2 − k1  k 2 ⋅y 2
            v 2 '=
                                      M2



      v=          t         y1      v1         y2        v2               Vector de variables
                v(0)       v(1)    v(2)       v(3)      v(4)


    vp =         1          y'1    v'1        y'2       v'2               Vector de derivadas
               vp(0)       vp(1)   vp(2)     vp(3)     vp(4)



Mg. Ing. Francisco A. Lizarralde           Facultad de Ingeniería - UNMDP - 2019                16

---

<!-- Page 17 -->

Implementación con vectores (III)

      vp(1)= v (2)
             F1 ( v ( 0))− B1⋅v ( 2)+ B1⋅v ( 4)− k 1⋅v ( 1)+ k 2⋅v (3)
      vp(2)=
                                       M1
      vp(3)= v (4)
             B1⋅v (2)+ k 1⋅v (1)− B1⋅v ( 4)−( k 1 + k 2 )⋅v (3)
      vp(4)=
                                     M2



          v=         t         y1      v1          y2        v2
                   v(0)        v(1)   v(2)        v(3)      v(4)
                                                                              Vector de variables

        vp =         1         y'1    v'1         y'2       v'2
                   vp(0)      vp(1)   vp(2)      vp(3)     vp(4)              Vector de derivadas


Mg. Ing. Francisco A. Lizarralde            Facultad de Ingeniería - UNMDP - 2019                   17

---

<!-- Page 18 -->

Definición de la Función Derivada
         MODULE sistema_MRA
         ! Cantidad de Ecuaciones del Sistema
         INTEGER, PARAMETER :: cant_ec = 4

         CONTAINS

         FUNCTION v_prima(v)
         ! Definición del Sistema de Ecuaciones Diferenciales
         REAL(8), PARAMETER :: m1=1.0, m2=0.05, k1=5.0, k2=5.0, b1=1.0
         REAL(8), DIMENSION(0:cant_ec) :: v, v_prima

           v_prima(0) = 1.0
           v_prima(1) = v(2)
           v_prima(2) = (-b1*v(2)+b1*v(4)-k1*v(1)+k2*v(3))/m1
           v_prima(3) = v(4)
           v_prima(4) = (-b1*v(4)+b1*v(2)-k1*v(3)+k1*v(1)-k2*v(3))/m2

         END FUNCTION v_prima

         END MODULE

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   18

---

<!-- Page 19 -->

Solución Euler Simple (h=0.1)




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   20

---

<!-- Page 20 -->

Solución Euler Modificado (h=0.1)




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   22

---

<!-- Page 21 -->

Solución Runge-Kutta 4to. Orden (h=0.1)




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   24

---

<!-- Page 22 -->

Runge-Kutta-Fehlberg                                              (h=0.1)




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019    26

---

<!-- Page 23 -->

Estabilidad en Runge Kutta (4to.Orden)

Para analizar la estabilidad del método de Runge-Kutta de
4to. orden, consideremos por ejemplo, la siguiente ecuación
diferencial:
                                                       y '=α⋅y                      [1]


Donde α < 0
                                                                           ⋅t 
Cuya solución analítica es:                             y t = y 0⋅e

                                                                           ⋅h
Siendo el valor exacto de yn+1:                         y n1= y n⋅e                [2]


Por lo tanto el valor de | yn+1| decrece a medida que aumenta n.

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019                  27

---

<!-- Page 24 -->

Estabilidad en Runge Kutta (4to.Orden)
                                                                     y '=α⋅y
La solución numérica de la ecuación diferencial          , obtenida
por medio del método de Runge-Kutta de 4to. Orden se puede expresar
como:

      k 1=α⋅h⋅y n
                      k1             α⋅h
      k 2=α⋅h⋅( y n + ) =α⋅h⋅(1+         )⋅y n
                      2               2
                      k2             α⋅h       α⋅h
      k 3 =α⋅h⋅( y n + ) =α⋅h⋅(1+        ⋅(1+      ))⋅y n                      [3]
                      2               2         2
                                     α⋅h       α⋅h       α⋅h
      k 4 =α⋅h⋅( y n +k 3 ) =α⋅h⋅(1+    ⋅(1+      ⋅(1+       )))⋅y n
                                      2         2         2
                         1      2 1       3 1
      y n+1=[1+α⋅h+ ⋅(α⋅h) + ⋅(α⋅h) + ⋅(α⋅h)4 ]⋅y n
                         2        6          24


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019        28

---

<!-- Page 25 -->

Estabilidad en Runge Kutta (4to.Orden)
La ecuación [3], expresada en la página anterior es igual a los
primeros términos del desarrollo de Taylor para el lado derecho
de la ecuación [2].

Así podemos considerar que el factor:


                            1      2 1      3 1      4
                   δ=[1+α⋅h+ ⋅(α⋅h) + ⋅(α⋅h) + ⋅(α⋅h) ]                     [4]
                            2        6        24



                             eα⋅h
aproxima a               de la ecuación [2], por lo que en esta
aproximación se originan tanto el error de truncamiento, como
la inestabilidad de la ecuación [3].

Mg. Ing. Francisco A. Lizarralde    Facultad de Ingeniería - UNMDP - 2019         29

---

<!-- Page 26 -->

Runge Kutta                        (h=0.05)




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   30

---

<!-- Page 27 -->

Runge-Kutta (h=0.1)




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   31

---

<!-- Page 28 -->

Runge-Kutta (h=0.15)




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   32

---

<!-- Page 29 -->

Runge-Kutta (h=0.2)




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   33

---

<!-- Page 30 -->

Runge-Kutta (h=0.2)                                          Intervalo [0, 1]




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019        34

---

<!-- Page 31 -->

Analicemos otro ejemplo
 Sistema Masa – Resorte - Amortiguador




 Sistema de 2 ecuaciones diferenciales de orden 2

         M 1⋅y ' ' 1 +B 1⋅y ' 1 +k 1⋅y 1−B 1⋅y ' 2−k 2⋅y 2=F 1 (t )
         −B 1⋅y ' 1−k 1⋅y 1 + M 2⋅y ' ' 2 +B 1⋅y ' 2 +(k 1 +k 2 )⋅y 2=0

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   35

---

<!-- Page 32 -->

Estabilidad en Runge-Kutta
  La solución obtenida con h=0.14 es bastante satisfactoria.




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   36

---

<!-- Page 33 -->

Estabilidad en Runge-Kutta
  En la solución obtenida con h=0.16 se observa un principio de
  inestabilidad en los valores de la velocidad de la Masa 2.




  Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   37

---

<!-- Page 34 -->

Estabilidad en Runge-Kutta
En la solución obtenida con h=0.18 la inestabilidad en los valores de la
velocidad de la Masa 2, se hace más evidente.




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   38

---

<!-- Page 35 -->

Estabilidad en Runge-Kutta
En la solución obtenida con h=0.19 la inestabilidad en los valores de
la velocidad de la Masa 2, se hace más evidente.




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   39

---

<!-- Page 36 -->

Estabilidad en Runge-Kutta
En la solución obtenida con h=0.195 la inestabilidad en los valores de
la velocidad de la Masa 2, está presente en todo el intervalo.




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   40

---

<!-- Page 37 -->

Estabilidad en Runge-Kutta
En la solución obtenida con h=0.197 la inestabilidad hace que los
valores de la velocidad de la Masa 2 crezcan incontrolablemente.




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   41

---

<!-- Page 38 -->

Estrategias de ajuste del paso h


     La exactitud de los métodos numéricos de
     resolución de ecuaciones diferenciales
     depende fuertemente del paso h elegido.


     Existen diferentes estrategias para ajustar
     automáticamente el paso h y de esta forma
     mantener el error de la solución por debajo de
     una cierta tolerancia establecida.


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   42

---

<!-- Page 39 -->

Estimación del Error
 En aquellos métodos que no tienen una fórmula específica para la
 estimación del error, es posible estimarlo por medio de la diferencia
 del valor calculados con un paso de avance h y del obtenido al
 avanzar dos pasos h/2.

                                                        Valor calculado en
                   yn+1                                  un solo paso h.
                                                                              ERROR
                                                                             ESTIMADO
                   y*n+1                      Valor calculado en
                                               dos pasos h/2.




                      yn

                                        h/2            h/2



                                   xn            h                 x1


Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2019           43

---

<!-- Page 40 -->

Estrategia de ajuste 1

  Se calcula el valor yn+1 utilizando un paso de avance h.


  Se calcula el valor y*n+1 utilizando dos pasos de avance h/2.


  Si el valor absoluto de la diferencia entre ambos valores es
mayor a la tolerancia establecida, entonces se establece h/2
como nuevo valor de h y se vuelve al paso 1.


   Si el valor absoluto de la diferencia entre ambos valores es
menor a la mitad de la tolerancia establecida, entonces se
establece 2*h como nuevo valor de h y se vuelve al paso 1.

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   44

---

<!-- Page 41 -->

Diagrama de Flujo de la estrategia 1


                                            CALCULAR YN+1
                                            CON UN PASO h


                                            CALCULAR Y*N+1
            HACER h=h/2                   CON DOS PASOS h/2




                                   SI
                                            |YN+1 – Y*N+1| > tol                HACER h=2*h

                                                       NO

                                                                      SI
                                         |YN+1 – Y*N+1| < (tol / 2)

                                                       NO


Mg. Ing. Francisco A. Lizarralde        Facultad de Ingeniería - UNMDP - 2019                 45

---

<!-- Page 42 -->

Variación del error con la Estrategia 1
El paso se reduce de ser necesario, pero nunca se aumenta.




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   47

---

<!-- Page 43 -->

Variación del paso h con la Estrategia 1
 El paso se reduce de ser necesario, pero nunca se aumenta.




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   48

---

<!-- Page 44 -->

Variación del error con la Estrategia 1
El paso se reduce o se aumenta para lograr la cota de error deseada.




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   49

---

<!-- Page 45 -->

Variación del paso h con la Estrategia 1
El paso se reduce o se aumenta para lograr la cota de error deseada.




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   50

---

<!-- Page 46 -->

Estrategia de ajuste 2

  A partir de una estimación del error obtenida por medio
  de un método como por ejemplo Runge-Kutta-Fehlberg,
  podemos ajustar el valor de h, en cada paso.


                                                                     
                                               tol problema
                             hnuevo =h actual⋅  ∣ RKF             ∣
   El valor de α se ajusta en base a la relación entre el valor
   estimado del error y la tolerancia establecida.

Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2019   51

---

<!-- Page 47 -->

Diagrama de la estrategia 2

                                                                    SI
                                      tol >= errorRKF

                                                    NO
                                                                      HACER α=0.2
                                      HACER α=0.22



                                                               
                                            tol
                                   h=h∗∣           ∣
                                         error RKF

Mg. Ing. Francisco A. Lizarralde       Facultad de Ingeniería - UNMDP - 2019        52

---

<!-- Page 48 -->

Variación del error con la Estrategia 2
El paso se ajusta de acuerdo al valor de error calculado.




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   53

---

<!-- Page 49 -->

Variación del paso h con la Estrategia 2
  El paso se ajusta de acuerdo al valor de error calculado.




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   54

---

<!-- Page 50 -->

Comparación de ambas estrategias




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   55

---

<!-- Page 51 -->

Resumen de la Estrategia de ajuste 1


      Ventajas
            No se necesita de un método que calcule
            explícitamente el error en cada paso.
            Los valores de h obtenidos                                     son siempre
            múltiplos del h original.


      Desventajas
            La implementación es un poco más complicada
            que la de la estrategia (II).

Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019             56

---

<!-- Page 52 -->

Estrategia de ajuste 2



     Ventajas
           Su implementación es muy sencilla.



     Desventajas
           El valor de h que se obtiene generalmente no es
           un múltiplo del h original.


Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   57

---

<!-- Page 53 -->

PREGUNTAS ...




Mg. Ing. Francisco A. Lizarralde   Facultad de Ingeniería - UNMDP - 2019   58
