<!-- Source: practica.pdf -->

<!-- Page 1 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                       Ejercicio 3 - Guía 6


Temas: Polinomio de Lagrange
Ejercicio 3
Dada la siguiente tabla de valores:

              i                             xi                       f(xi)
              0                             0                       0,9162
              1                           0,25                      0,8109
              2                            0,5                      0,6931
              3                           0,75                      0,5596
              4                            1,0                      0,4055


   a) Calcules los coeficientes del polinomio de Lagrange que pase por los puntos
      i=1,2 y 3.
   b) Si la tercera derivada de la función en i=2 es   =-0,26 estime el error de
      interpolación de Lagrange obtenido en x = 0,6.
   c) Calcule los coeficientes de Lagrange usando todos los puntos.
   d) Calcule el valor de p(0,6) con la aproximación obtenida en el inciso c) y compare
      con el valor hallado en el inciso a).
Resolución
El método de interpolación de Lagrange permite obtener un polinomio en el que se
interpretan a los puntos como si fueran las raíces de una ecuación. A partir de allí
observando las ecuaciones planteadas en la teoría se encuentran los valores de los
coeficientes de Lagrange. Luego, se forma el polinomio de aproximación, conocido
como el polinomio de interpolación de Lagrange.
Se muestra a continuación parte del código FORTRAN que resuelve el polinomio de
Lagrange:


SUBROUTINE Poli_Lagrange(N, x, f, P)

!Variables
REAL(8), DIMENSION(0:N-1) :: x, f, P, L
REAL(8) denom
INTEGER N, i, j, k

!Cuerpo
P = 0.
DO k=0, N-1


Ayte. Alumno: Cruces, Joaquín P.                 Facultad de Ingeniería – UNMdP-2020

---

<!-- Page 2 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                        Ejercicio 3 - Guía 6


  L = 0.
  L(0) = 1.
  j = 1 ! Tamaño real del polinomio hasta el momento
  denom = 1.
  DO i=0, N-1
     IF (k /= i) THEN
CALL Mult_Vec_Bin(N, j-1, L, -x(i)) !Llamo con j-1 que será el indice de la última
!componente a mover (todas las anteriores se moverán también)
        denom = denom * (x(k) - x(i))
        j=j+1
     END IF
  END DO
  L = L * f(k) / denom
  P=P+L
END DO

Además, se adiciona el código FORTRAN para calcular el error de interpolación:

FUNCTION Error_estimado(x, N, Punto_a_est, Derivada)

!Variables
REAL(8), DIMENSION(0:N) :: x
REAL(8) :: Punto_a_est, Derivada, Producto, Error_estimado
INTEGER :: N, i

  Producto = 1.
  DO i=0, N
    Producto = Producto * (Punto_a_est - x(i))
  END DO
  Error_estimado = Producto * Derivada / Factorial(N+1)

END FUNCTION Error_estimado

El problema nos pide realizar la interpolación solo con los 3 puntos del medio,
entonces vamos a obtener un polinomio de grado 2. Esto se debe a que al ser un
polinomio interpolante el grado es (n-1), siendo n la cantidad de puntos utilizados.

Luego, el Polinomio de interpolación de Lagrange calculado es:

                                                        + 0,91


Ayte. Alumno: Cruces, Joaquín P.                Facultad de Ingeniería – UNMdP-2020

---

<!-- Page 3 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                        Ejercicio 3 - Guía 6


Dicho polinomio evaluado en x=0,6 es f(0,6)=0,6415833399

El error estimado en la interpolación de Lagrange en el x=0,6 es de 0,0002275555 (del
orden de 10-4).

Ahora, se nos solicita realizar lo mismo pero esta vez con todos los puntos (5 en total)
entonces, por lo explicado anteriormente, obtendremos un polinomio de grado 4.

Luego, el Polinomio de interpolación de Lagrange obtenido es:

                                                                           + 0,9162

Dicho polinomio evaluado en x=0,6 es f(0,6)=0,64182031

El error estimado en la interpolación de Lagrange en el x=0,6 es de 0,00000273 (del
orden de 10-6).

Al observar el orden de los errores calculados, se puede concluir que el orden del error
es de 10-(n+1), siendo n la cantidad de puntos. Por lo tanto, se puede concluir que el
polinomio de mayor grado nos brindará un valor más acertado de el valor de la función
en el punto solicitado (x=0,6).




Ayte. Alumno: Cruces, Joaquín P.                Facultad de Ingeniería – UNMdP-2020

---

<!-- Page 4 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                     Ejercicio 6 - Guía 6 – 1C 2020


Temas: Polinomio interpolante de Newton-Diferencias ascendentes


Ejercicio 6
La siguiente tabla de valores corresponde a la evaluación de la función:



                      X                                         Y
                     0,1                                      1,302
                     0,2                                      1,616
                     0,3                                      1,954
                     0,4                                      2,323
                     0,5                                      2,750


   a) Elabore una tabla de diferencias ascendentes y muestre que la diferencia de
      cuarto orden se anula.
   b) Explique por qué ocurre esto.


Resolución
Para poder obtener el polinomio interpolante de Newton con diferencias ascendentes
los puntos datos deben estar equiespaciados.
La expresión que nos permite calcular dicho polinomio es:




Donde se obtiene un polinomio de la forma:




A continuación, se muestra el código FORTRAN para diferencias ascendentes:
SUBROUTINE Dif_Ascendentes(P, V_Asc, N, x0, h_orig)

!Variables
REAL(8), DIMENSION(0:N-1) :: V_Asc ,P, s
REAL(8) x0, h_orig, h_act


Ayte. Alumno: Cruces, Joaquín P.               Facultad de Ingeniería – UNMdP-2020

---

<!-- Page 5 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                     Ejercicio 6 - Guía 6 – 1C 2020


INTEGER N, i

!Cuerpo
P = 0.
P(0) = (-x0 * V_Asc(1) / h_orig) + V_Asc(0) !Preparamos el polinomio cargando los dos
!primeros términos de la fórmula
P(1) = V_Asc(1) / h_orig
h_act = h_orig * h_orig
s = 0. !Cargamos el s inicial
s(0) = -x0
s(1) = 1.
DO i=2, N-1 !Vamos hasta N-1 que es la cantidad de términos del polinomio
   CALL Mult_Vec_Bin(N, i-1, s, -(x0 + (i-1) * h_orig)) !Vamos multiplicando s !La
función !llama con el opuesto, es decir, si tenemos X-1 debemos llamar con -1
   P = P + s * V_Asc(i) / (Factorial(i) * h_act)
   h_act = h_act * h_orig
END DO


END SUBROUTINE Dif_Ascendentes


Continuando con el ejercicio:

Ingresando los puntos de la tabla de valores en el programa FORTRAN se obtiene:

Diferencias Ascendentes                                        Descendentes

f(xi)                1,302      1,616       1,954       2,323       2,750
1°                        0,314       0,330       0,374       0,422
2°                              0,024       0,036       0,048
3°                                    0,012       0,012
4°                                          0,000

Entonces, las diferencias obtenidas son:
                         Ascendentes               Descendentes
f(xi)                        1,302                     2,750
1°                           0,314                     0,422
2°                           0,024                     0,048
3°                           0,012                     0,012
4°                           0,000                     0,000


Ayte. Alumno: Cruces, Joaquín P.                Facultad de Ingeniería – UNMdP-2020

---

<!-- Page 6 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                    Ejercicio 6 - Guía 6 – 1C 2020


Luego, se construye el polinomio de Diferencias Ascendentes de Newton y operando
algebraicamente se obtiene el siguiente polinomio de interpolación:

                                                             + 1,00000

La diferencia de cuarto orden se anula porque el polinomio es de grado 3.




Ayte. Alumno: Cruces, Joaquín P.              Facultad de Ingeniería – UNMdP-2020

---

<!-- Page 7 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                Guía 6 de Trabajos Prácticos –c1_2020

Tema: Aproximación de Funciones e Integración Numérica

Ejercicio 9

(Resuelto por Ayud. Alumno Ignacio Jozami)

Para determinar una relación funcional entre el coeficiente de atenuación y el grosor de una
muestra de taconite V.P. Singh ajustó una colección de datos de un polinomio de mínimos
cuadrados lineal. Este autor, ¿eligió el mejor polinomio de mínimos cuadrados?




Resolución

        En busca de evaluar si un polinomio lineal de mínimos cuadrados es la mejor elección
se calcula un polinomio para cada grado (siempre menor a la cantidad de puntos -1, para no
obtener un polinomio interpolante) y se observa que la varianza y el RMS sean los menores.
        Dado que son 17 puntos, obtener un polinomio por mínimos cuadrados de grado 16 es
incorrecto, ya que sería el Polinomio interpolante. Se calculan los polinomios de grado 1
hasta grado 15. Para ello puede utilizar el código FORTRAN visto en las filminas de teoría.

       Se obtiene:

        Tabla 1: Valores de RMS y varianza obtenidos para cada polinomio de mínimos cuadrados.

---

<!-- Page 8 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                 Guía 6 de Trabajos Prácticos –c1_2020




       En la Tabla 1, se observa que el polinomio aproximante que presenta la menor
varianza, bajo RMS y ajusta de mejor manera a los puntos datos es el polinomio de grado 8.
El mismo presenta la siguiente ecuación:
                                       2      3       4     5      6       7      8
                 P( x )=a+b . x +c . x +d . x +e . x +f . x +g . x +h . x +i. x

Donde: a = -7598.11911                            f = 106864581901.79869
       b = 774748.20027                           g = -597174210203.89478
       c = -33415895.91315                        h = 1869930789614.75806
       d = 801028554.58249                        i = -2515839189895.13379
       e = -11700268062.09716




            Figura 1. Aproximación de polinomio mínimos cuadrados grado 8 a puntos dato.

---

<!-- Page 9 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                           Guía 6 de Trabajos Prácticos –c1_2020


Tema: Aproximación de Funciones e Integración Numérica

Ejercicio 13

(Resuelto por Ay. Alum. Ignacio Jozami)

Un automóvil que viaja por una carretera recta es cronometrado en algunos puntos. Los datos
de las observaciones se dan en la siguiente tabla donde el tiempo está en segundos, la
distancia en pies y la velocidad en pies sobre segundo:




Utilice un polinomio cúbico spline para predecir la posición del automóvil y su velocidad en
t=10 seg. Determinar si el automóvil excede en algún momento la velocidad límite de 55
millas/h. ¿ Cuál es la velocidad máxima predicha para el coche ? Considere 1 milla cómo
5280 pies.

Resolución

        Se pide resolver utilizando un polinomio cúbico spline. Los polinomios utilizados
poseen la siguiente forma:
                               Sj(x)= aj + bj*(x-xj) + cj*(x-xj)2 + dj*(x-xj)3
        Se trabaja con 5 pares de datos, por lo que se obtienen 4 polinomios S(x). Para
calcular los coeficientes de los polinomios se tiene en cuenta que deben cumplirse las
siguientes condiciones:
            1. Criterio de interpolación: polinomio interpolante pasa por todos los puntos
                datos.
                 → Sj(xj) = f(xj) = yj donde j= 0, 1,…, 4 (cantidad de puntos-1)
            2. Continuidad en los nodos interiores:
                 → Sj(xj+1) = Sj+1(xj+1) donde j= 0, 1,…, 3 (cantidad de puntos-2)
            3. Derivabilidad en los nodos interiores (igual pendiente):
                 → Sj’(xj+1) = Sj+1’(xj+1) donde j= 0, 1,…, 3 (cantidad de puntos-2)
            4. Continuidad de la primera derivada para conservar concavidad en la vecindad
                de los nodos internos:
                 → Sj’’(xj+1) = Sj+1’’(xj+1) donde j= 0, 1,…, 3 (cantidad de puntos-2)
            5. Se debe satisfacer alguna de las siguientes condiciones de frontera o borde:
                    a. FRONTERA LIBRE o NATURAL: S0’’(x0) = 0 y S3’’(x4) = 0
                    b. FRONTERA SUJETA: S0’(x0) = f’(x0) y S3’(x4) = f’(x4)


       A partir de las condiciones impuestas, se deducen las siguientes expresiones

---

<!-- Page 10 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                               Guía 6 de Trabajos Prácticos –c1_2020


generales:
             ● a j=f ( x ¿¿ j)¿
                   a j+1−a j h j
             ● b j=     hj
                              − ( 2c j+c j+1 )
                               3
                     c j+1−c j
             ● d j=¿ 3 h
                           j

             ● h j=x j +1−x j
        Luego, haciendo uso de las expresiones generales y la condición de frontera (libre o
sujeta), es posible armar el sistema de ecuaciones A*x= b para obtener los coeficientes de los
polinomios Spline a determinar.
        A partir de los puntos dato, se obtienen los coeficientes a , se calculan los h y se puede
plantear el siguiente sistema de ecuaciones lineales:
                                                        3              3
                h j−1 c j−1 + 2 (h j−1−h j)c j+h jc j+1= (a j+1−a j)−      (a −a j−1)
                                                        hj            h j−1 j
para cada j=1, 2, .., 4 (cantidad de puntos-1).
       Sólo hace falta conocer la condición de borde para poder armar un sistema de
ecuaciones con solución única. En este ejercicio se presentan los siguientes casos:
    1. Para hallar los polinomios de spline para predecir la posición del vehículo en función
       del tiempo se conocen los valores de velocidad en los extremos del intervalo de
       estudio. Por lo tanto, es posible aplicar la condición de frontera sujeta:

                               a1−a0 h0
       Frontera inicial: S0’(x0) =       − (2c 0 +c1 )
                                   h0        3
                                    ❑                2 2       1 2
                            → −h 0 S0 ' (x 0 )+a1−a0= h 0 c 0 + h 0 c 1
                                                     3         3

       Frontera final: S3’(x4) = b 3+2 c 3 h3 +3 d 3 h 23❑
                                a4 −a3 h3                          c −c
                             =           − (2 c 3+c 4 )+2c 3 h3 +3 4 3 h 23
                                   h3      3                         3 h3    ❑
                                 a4 −a3 h3
                              =          − (2 c 3+c 4 )+2c 3 h3 +( c ¿ ¿ 4−c 3)h❑
                                                                                3 ❑¿
                                    h3      3
                                   a4 −a3 1              2
                       S3’(x4) =           + c h3 + c h❑
                                      h3     3 3         3 4 3❑
                                     ❑                     1 2  2 2
                          → h3 S 3 ' ( x 4 )+a3 −a4 = h3 c 3 + h3 c 4
                                                           3    3


       Finalmente, se arma el sistema de ecuaciones y se resuelve:

---

<!-- Page 11 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                    Guía 6 de Trabajos Prácticos –c1_2020




         Tabla 1. Coeficientes de los polinomios cúbicos spline obtenidos para posición vs tiempo.




       Para conocer la posición del automóvil a los 10 seg se usa el polinomio 3 y se obtiene:

                  S3(x=10)= a3 + b3*(10-x3) + c3*(10-x3)2 + d3*(10-x3)3 = 774.838390

   2. Para hallar los polinomios de spline para predecir la velocidad del vehículo en función
      del tiempo es necesario considerar la condición de frontera libre:

       Frontera inicial: S0’’(x0) = 2 c0 + 6 (x0 - x0) = 0
                                             → c 0=0

                                                  ❑
       Frontera final: S3’’(x4) = 2 c 3+6 d 3 h 3 ❑ y S4’’(x4) = 2 c4
                                     S3’’(x4) = S4’’(x4)= 0
                                              2 c 4=0
                                           → c 4 =0

       Finalmente, se arma el sistema de ecuaciones y se resuelve:

        Tabla 2. Coeficientes de los polinomios cúbicos spline obtenidos para velocidad vs tiempo.




       Para conocer la posición del automóvil a los 10 seg se usa el polinomio 3 y se obtiene:

                   S3(x=10)= a3 + b3*(10-x3) + c3*(10-x3)2 + d3*(10-x3)3 = 71.449959

       La velocidad máxima del coche resulta de 80.00142 pies/seg y se alcanza a un tiempo
de 5.030 seg. Para verificar si la velocidad máxima permitida fue superada se hace el cambio
de unidades:

---

<!-- Page 12 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                Guía 6 de Trabajos Prácticos –c1_2020


       vel= 80.00142 pies/seg = 54.555 millas/h          → No se excede la velocidad máxima




                     Figura 1. Curva obtenida de velocidad de vehículo vs tiempo.

---

<!-- Page 13 -->

Se obtienen las siguientes mediciones de campo:




a) Obtenga un polinomio que aproxime los valores, justifique la elección del método y el grado del
polinomio utilizado. Ademas grafique el polinomio obtenido junto a las mediciones.
b) Obtenga el valor de y para x=22. Que puede decir respecto a la exactitud de este valor?
c) Obtenga las dos primeras raices positivas de la siguiente función:

          cos ( e( x ))
                2


 f ( x )=
              x
Asegure que |f(x)|<1E-5. Reporte método utilizado justificando su elección.

Resolución

a) Dado que los puntos son experimentales, el método que se debe utilizar SIEMPRE es mínimos
cuadrados.

Se obtiene un polinomio para cada grado (siempre menor a la cantidad de puntos -1, para no obtener
un polinomio interpolante) y se observa que la varianza y el RMS sean los menores.

En este caso se obtuvo(comenzando por grado 3):
Grado 3
RMS=41.23
Varianza=3967

Grado 4
RMS=16.07
Varianza=940.05

Grado 5
RMS=1.05
Varianza=7.82

Dado que son 7 puntos, obtener un polinomio de 6 grado es incorrecto, por lo tanto se elige el
poilinomio de grado 5:

p(x)= -0.01021x**5 +    0.51110x**4 + -9.42903x**3 + 74.99404x**2 + -266.65401x**1 +
1150.20683

---

<!-- Page 14 -->

b) El valor obtenido para x=22 es -1717. Este valor se obtiene por extrapolación, por lo tanto no
resulta un valor confiable y no es conveniente utilizarlo.

c) Dada la complejidad de la derivada, el método mas adecuado es bisección. Si se resuelve por otro
método y el valor obtenido es correcto se considera igualmente bien.

La raiz mas cercana a cero es 0.6719971, el valor de |f(x)| es 0.0000061. Si el intervalo de búsqueda
es [0.6,0.8], se obtiene este valor luego de 14 pasos.

La raiz siguiente es 1.2450684 y |f(x)|= 0.0000009. Este valor se obtuvo en 12 pasos iniciando con
el intervalo [1.2,1.3].

Es importante, al utilizar bisección, reportar el intervalo semilla cuando se pide la cantidad de
pasos, dado que estos dependen del intervalo semilla.

---

<!-- Page 15 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto
                                                                                  Ejemplo de Parcial
Tema:​ Aproximación de Funciones

Ejercicio Ejemplo de Parcial


Se desea construir una nueva ruta en una zona montañosa. Para establecer su traza se posee una
serie de puntos tomados por GPS, por los cuales debe pasar obligatoriamente (​Tabla 1​). Además,
se sabe que en la zona de construcción existe un río del cual se posee aproximadamente su
ubicación (​Tabla 2​). Ver ​Fig 1​.




                      Figura 1: ​Esquema de la zona de construcción de la ruta.

  Tabla 1:​ Puntos Traza de la Ruta (Km).        Tabla 2:​ Coordenadas aproximadas del río (Km).
     x          y          x          y                           x          y
    0         28,53     37,92       19,18                       0,6         20
   8,71       35,64     48,27       30,12                        18         45
  17,22       30,88     52,58       38,37                       38,6       43,5
  24,12       21,66     63,45       20,11                        55         30
  32,58       19,71        -          -                          70         45


    a) Aproximar la trayectoria de la ruta. Reportar la coordenada de la ruta en los puntos X=15,
       50 y 60 Km. Indicar el método y los polinomios utilizados para encontrar dichas
       coordenadas.

    b) Aproximar la trayectoria del río. Indicar método utilizado y la función obtenida.

    c) Se deben construir puentes en la zona en donde la ruta cruzará el río y es por eso que se
       desea conocer la coordenada (x, y) de la intersección ruta-río. Reportar el punto (x, y) de la
       intersección e indicar el método utilizado.




   Ing. Ezequiel Ayarzabal                                      Facultad de Ingeniería – UNMdP – 2020

---

<!-- Page 16 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto
                                                                                                               Ejemplo de Parcial
Resolución
a) Se utilizó el método de Spline Cúbico, puesto que se requiere que la trayectoria encontrada
pase necesariamente por los puntos y que, al mismo tiempo, dicha trayectoria sea suave y óptima.
Los polinomios utilizados poseen la siguiente forma:

                          Sj(x)= Aj + Bj(X-Xj) + Cj(X-Xj)​2​ + Dj(X-Xj)​3                              Ec. 1

Para encontrar las coordenadas en los puntos solicitados, X=15, 50 y 60 Km, se utilizaron los
polinomios S2, S7 y S8. En la ​Tabla 3 se muestran los coeficientes de los polinomios obtenidos. Las
coordenadas solicitadas se muestran en la ​Tabla 4​.

           Tabla 3:​ Coeficientes de los polinomios obtenidos mediante el método de Spline Cúbico.

                    x               a            b             c             d                  x                     y
     S​1            0             28,53       1,1077           0         -0,0038                5                   33,59
     S​2           8,71           35,64       0,2334       -0,1004        0,0008               15                   33,33
     S​3          17,22           30,88       -1,2907      -0,0787        0,0104               20                   26,91
     S​4          24,12           21,66       -0,8842       0,1376       -0,0071               30                   19,77
     S​5          32,58           19,71       -0,0875      -0,0435        0,0077               35                   19,35
     S​6          37,92           19,18       0,1095        0,0804        0,0011               40                   19,77
     S​7          48,27           30,12       2,1203        0,1139       -0,0375               50                   33,93
     S​8          52,58           38,37       1,0109       -0,3713        0,0114               60                   30,09


           Tabla 4: ​Coeficientes de los polinomios obtenidos mediante el método de Spline Cúbico.

Intersección                                         Polinomio utilizado                                          Coordenada
                                                                                                                     (x,y)
           1              S2(x)= ​35,64​+​0,2334​.(X-​8,71​)​-0,1004​.(X-​8,71​)2​​ +​0,0008​.(X-​8,71​)3​        (15, 33,33)
           2            S7(x)= ​30,12​+​2,1203​.(X-​48,27​)+​ 0,1139​.(X-​48,27​)2​​ -0,0375​.(X-​48,27​)3​       (50, 33,93)
           3            S8(x)= ​38,37​+​1,0109​.(X-​52,58​)​ -0,3713​.(X-​52,58​)2​​ +0,0114​.(X-​52,58​)3​       (60, 30,09)


b)

A fin de aproximar la trayectoria del río, se utilizó el método de mínimos cuadrados puesto que no
es necesario que el polinomio obtenido pase por los puntos.

El polinomio que se obtiene es de la forma:

                                    P(x)= a + b.x + c.x​2​ + d.x​3​ + e.x​4                 Ec. 2

En la ​Tabla 5, ​se presentan los diferentes polinomios obtenidos con sus respectivas varianzas. Se
utilizó el polinomio de grado 3 dado que presenta la menor varianza y ajusta razonablemente los
puntos datos. Ver ​Fig. 2​.

La función obtenida fue la siguiente:

                          P(x)= 17,6507 + 3,1131.x -0,0979.x​2​ + 0,0008.x​3                           Ec. 3


      Ing. Ezequiel Ayarzabal                                                         Facultad de Ingeniería – UNMdP – 2020

---

<!-- Page 17 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto
                                                                                            Ejemplo de Parcial




           Tabla 5: ​Coeficientes de los polinomios obtenido mediante mínimos cuadrados.

G​rado                                Coeficiente                        Varianza          Comentario
                a              b            c             d      e
     1      29,47819     0,19818             -            -       -      128,681
     2      24,43872     0,77621          -0,00823        -       -      152,093
     3      17,65066     3,11314          -0,09791   0,00084      -       21,472
     4      18,93951     1,76563          0,00398    -0,0015   0,00002       -         polinomio interpolante




     Figura 1: ​Polinomio de grado 3 obtenido mediante mínimos cuadrados y puntos dato. P(x)=
                                          ​ ,1131​.x ​-0,0979​.x​2​ + ​0,0008​.x​3
                               17,6507​ + 3

c)

Con el objetivo de obtener los puntos de intersección entre el río y la ruta, se utilizó el método de
bisección. Se igualó la ​Ec. 3 con los polinomios S correspondientes a cada tramo. En la ​Tabla 6 se
presentan los resultados obtenidos.

 Tabla 6: ​Intersecciones obtenidas entre la función de aproximación del río, Ec.3, y los polinomios
                                                  S.

                                                                 Intervalo utilizado
                          ( ​X​ , ​Y​ )          Iteraciones                                Polinomio S utilizado
                                                                   a           b
Intersección 1       ( 7,047 , 35,021 )               7           4              10                    S1
                     ( 49,22 , 33,844 )              13           46             52                    S6
Intersección 2
                    ( 48,154 , 34,321 )              13           46             52                    S7
     Ing. Ezequiel Ayarzabal                                             Facultad de Ingeniería – UNMdP – 2020

---

<!-- Page 18 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto
                                                                    Ejemplo de Parcial
Intersección 3    ( 61,833 , 34,386 )   12   58        62                     S8




   Ing. Ezequiel Ayarzabal                        Facultad de Ingeniería – UNMdP – 2020

---

<!-- Page 19 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                                       Ejercicio Propuesto – c1_2020

Tema: INTEGRACIÓN. Método de Trapecios, 1/3 Simpson y 3/8 Simpson compuesto.

Ejercicio

Evalúe la integral de los siguientes datos tabulados:

                Puntos              x                   y=f(x)
                     0              0                     1
                     1             0,1                    7
                     2             0,2                    4
                     3             0,3                    3
                     4             0,4                    5
                     5             0,5                    2


   a) Por el método del trapecio.
   b) Integrando por el método de 1/3 Simpson compuesto.
   c) Integrando por el método de 3/8 Simpson compuesto.

Resolución

Repasar previamente lo visto en teoría sobre integración numérica y los métodos de Newton-Cotes
cerrados.

a) Por el método del trapecio

    Primero, verifico cómo son los intervalos entre las xi , en este caso son constantes, es decir
     que los datos están igualmente espaciados a h=0,1.
    Tengo 6 pares de datos o puntos, por lo tanto la cantidad de segmentos es n=5 y se obtiene de
     la siguiente expresión:
                                            h=(b-a)/n
     donde
     h: espaciado en eje de las x
     a y b: extremos de intervalo de integración en x, izquierdo y derecho, respectivamente
     n: cantidad de segmentos
     Despejando                            n=(b-a)/h
                                          n= (0,5-0)/0,1
                                               n=5

       Luego, la fórmula de trapecios compuestos para datos igualmente espaciados es:




Ing. Carla D. Di Monno                                           Facultad de Ingeniería – UNMdP - 2020

---

<!-- Page 20 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                                   Ejercicio Propuesto – c1_2020

                                                    𝑛−1
                               ℎ
                            𝐼 = × [𝑓(𝑥0 ) + 2 × ∑ 𝑓(𝑥𝑖 ) + 𝑓(𝑥𝑛 )]
                               2
                                                    𝑖=1
       Aplicándola a nuestros datos

                          𝑏=𝑥5                                 4
                                      ℎ
                     𝐼= ∫     𝑓(𝑥)𝑑𝑥 = × [𝑓(𝑥0 ) + 2 × ∑ 𝑓(𝑥𝑖 ) + 𝑓(𝑥5 )]
                         𝑎=𝑥0         2
                                                               𝑖=1

       Desarrollando resulta
                    ℎ
               𝐼 = × [𝑓(𝑥0 ) + 2 × (𝑓(𝑥1 ) + 𝑓(𝑥2 ) + 𝑓(𝑥3 ) + 𝑓(𝑥4 )) + 𝑓(𝑥5 )]
                    2

       Reemplazando por los valores correspondientes de la tabla de datos

I= (0,1/2)*[1+2*(7+4+3+5)+2] = 0,05*[1+2*19+2]=0,05*[1+38+2]=0,05*41=2,05

Nota: El código FORTRAN para resolver este inciso con el programa y chequear su implementación
se encuentra en las filminas de teoría.

b) Por el método de 1/3 Simpson compuesto

        Recordemos que para aplicar este método la cantidad de segmentos debe ser múltiplo de 2
o lo que es lo mismo, tener un número impar de puntos datos equiespaciados.
        Como se verifico en el inciso anterior, en este caso tenemos 6 puntos y 5 segmentos, por lo
que este método NO se podría aplicar a todo el intervalo de integración [a,b]. Sin embargo, se puede
dividir la integral y aplicar distintos métodos en los subintervalos formados convenientemente.
        Por ejemplo, si tomamos los subintervalos [0;0,2], [0,2;0,4] y [0,4;0,5], en los dos primeros
puedo aplicar 1/3 de Simpson para integrar (en cada uno tengo 3 puntos y 2 segmentos) y en el último
trapecios compuestos.
        Recordemos la fórmula de 1/3 Simpson compuesto:
                                                    𝑛−1
                               ℎ
                            𝐼 = × [𝑓(𝑥0 ) + 4 × ∑ 𝑓(𝑥𝑖 ) + 𝑓(𝑥𝑛 )]
                               3
                                                    𝑖=1

       Luego, aplicamos las fórmulas correspondientes a cada subintervalo:

      𝑏=𝑥             ℎ                                    ℎ                                    ℎ
𝐼 = ∫𝑎=𝑥 5 𝑓(𝑥)𝑑𝑥 = 3 × [𝑓(𝑥0 ) + 4 × 𝑓(𝑥1 ) + 𝑓(𝑥2 )] + 3 × [𝑓(𝑥2 ) + 4 × 𝑓(𝑥3 ) + 𝑓(𝑥4 )] + 2 ×
         0
[𝑓(𝑥4 ) + 𝑓(𝑥5 )]

       Reemplazando por los valores correspondientes de la tabla de datos

I= (0,1/3)*[1+4*7+4]+(0,1/3)*[4+4*3+5]+(0,1/2)*[5+2]=2,15




Ing. Carla D. Di Monno                                     Facultad de Ingeniería – UNMdP - 2020

---

<!-- Page 21 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                                     Ejercicio Propuesto – c1_2020

Nota: El código FORTRAN para resolver este inciso con el programa y chequear su implementación
se encuentra en las filminas de teoría.

c) Por el método de 3/8 Simpson compuesto

        Recordemos que para aplicar este método la cantidad de segmentos debe ser múltiplo de 3.
        Como se verifico en el inciso a), en este caso tenemos 6 puntos y 5 segmentos, por lo que este
método NO se podría aplicar a todo el intervalo de integración [a,b]. Sin embargo, como sucedió en
el inciso b), se puede dividir la integral y aplicar distintos métodos en los subintervalos formados
convenientemente.
        Por ejemplo, si tomamos los subintervalos [0;0,3] y [0,3;0,5], podemos aplicar en el primer
subintervalo 3/8 de Simpson (tengo 4 puntos y 3 segmentos) y en el último 1/3 de Simpson (tengo 3
puntos y 2 segmentos).
        Recordemos la fórmula de 3/8 Simpson compuesto:
                                                       𝑛−1
                                 3ℎ
                              𝐼=    × [𝑓(𝑥0 ) + 3 × ∑ 𝑓(𝑥𝑖 ) + 𝑓(𝑥𝑛 )]
                                  8
                                                       𝑖=1

          Luego, aplicamos las fórmulas correspondientes a cada subintervalo:
       𝑏=𝑥              3ℎ                                                 ℎ
𝐼 = ∫𝑎=𝑥 5 𝑓(𝑥)𝑑𝑥 = 8 × [𝑓(𝑥0 ) + 3 × 𝑓(𝑥1 ) + 3 × 𝑓(𝑥2 ) + 𝑓(𝑥3 )] + 3 × [𝑓(𝑥3 ) + 4 × 𝑓(𝑥4 ) +
           0
𝑓(𝑥5 )]

          Reemplazando por los valores correspondientes de la tabla de datos

I= (3*0,1/8)*[1+3*7+3*4+3]+(0,1/3)*[3+4*5+2]=2,2208


Comparación y conclusiones

         Los tres métodos son sencillos de aplicar e implementar.
         El método de trapecios se puede aplicar para cualquier cantidad de puntos datos, pero es el
          menos exacto. Se deben usar valores pequeños de h para lograr cierta exactitud en la
          solución numérica.
         Los métodos de Simpson son más exactos y convergen más rápido hacia la verdadera
          integral conforme los segmentos aumentan.
         1/3 de Simpson solo puede aplicarse con una cantidad impar de puntos o pares de
          segmentos.
         3/8 de Simpson puede aplicarse con una cantidad de puntos igual a 3*n+1, donde n es el
          número de segmentos o arcos.
         3/8 de Simpson tiene un error apenas mayor que 1/3 de Simpson.
         La combinación de métodos es posible y permite obtener la integral con mayor exactitud




Ing. Carla D. Di Monno                                       Facultad de Ingeniería – UNMdP - 2020
