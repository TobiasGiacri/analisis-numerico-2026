<!-- Source: Ej13 Guía 6 Spline Resuelto.pdf -->

<!-- Page 1 -->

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

<!-- Page 2 -->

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

<!-- Page 3 -->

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

<!-- Page 4 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                Guía 6 de Trabajos Prácticos –c1_2020


       vel= 80.00142 pies/seg = 54.555 millas/h          → No se excede la velocidad máxima




                     Figura 1. Curva obtenida de velocidad de vehículo vs tiempo.
