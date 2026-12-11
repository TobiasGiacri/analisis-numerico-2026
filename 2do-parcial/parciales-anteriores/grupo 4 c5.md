<!-- Source: grupo 4 c5.pdf -->

<!-- Page 1 -->

GRUPO 4 (C5): Revisión del intento                                                                                                     Page 1 of 5




   Área personal / Mis cursos / Análisis Numérico para Ingeniería / 1er. Cuatrimestre 2021 / GRUPO 4 (C5)




            Comenzado el miércoles, 23 de junio de 2021, 15:08
                   Estado    Finalizado
            Finalizado en    miércoles, 23 de junio de 2021, 16:02
                   Tiempo    54 minutos 28 segundos
                 empleado

    Pregunta 1
                            Se desea construir una nueva ruta en cercanías de una escuela rural. Para establecer la traza de esta ruta, se posee
    Finalizado
                            una serie de puntos tomados por GPS (Tabla 1) por los cuales debe pasar obligatoriamente. Además, se cuenta
    Puntúa como
                            con una traza aproximada de la ubicación de ciertos puntos del gasoducto (Tabla 2). Ver Fig 1.
    16,00




                            a) Aproximar la trayectoria de la ruta y del gasoducto. Indicar los métodos utilizados y los polinomios obtenidos.
                            b) Considere que la escuela se encuentra en la coordenada (32;47). Calcule a qué distancia en Y se encuentra la
                            escuela de la ruta y del gasoducto.




                            A)

                            Para aproximar la trayectoria de la ruta, al tener que pasar obligadamente por esos puntos elegí el método de
                            Lagrange de interpolación, obteniendo el siguiente polinomio

                            F(x)= -0.00017x^4 +0.01390x^3 -0.27761x^2+ 0.96136x +30.12
                            para aproximar la trayectoria del ducto, como son puntos aproximados y no es necesario pasar por arriba de ellos
                            obligatoria mente como en el caso anterior utilice el método de mínimos cuadrados obteniendo un polinomio de
                            grado 3, el cual es el que mejor aproximo los puntos



                            F(x)= -0.001514x^3 +0.104646x^2 -2.223966x +60.000423



                            B)

                            Para hallar la distancia en Y a la escuela especifique en X=32 en cada uno de los polinomios anteriores y haciendo
                            la diferencia entre la posición de la escuela-ducto y la escuela-ruta resultando :

                            F(32)=49.3169 posición de la ruta
                            posición de la escuela=47 Km

                            Distancia escuela-ruta= |49.3169-47|=2.3169 Km

                            F(32)=46.3802 posición del ducto

                            Distancia escuela-ducto=|46.3802-47|=0.6698 Km




                            Comentario:
                            a) El método de aproximación de la ruta no es correcto. Lo más adecuado para el caso sería utilizar Spline Cúbicos
                            ya que, además de pasar por los puntos, otorgaría una trayectoria suave apropiada para una ruta.

                            b) Arrastra error. Análisis y resultados correctos.




file:///C:/Users/Usuario/Documents/Facultad/.Análisis%20Numérico/1er%20parcial/pa... 26/9/2021

---

<!-- Page 2 -->

GRUPO 4 (C5): Revisión del intento                                                                                              Page 2 of 5



    Pregunta 2    Dado el siguiente conjunto de puntos:
    Finalizado
                           x             f(x)
    Puntúa como
                                 0     0,002208
    7,00
                      0,523599          0,501422
                      0,785398          0,701554
                      1,047198          0,871329
                      1,570796          0,997367
                      1,832596          0,971275
                      2,094395          0,862901
                      2,617994          0,494445


                  Calcule las diferencias divididas y marque la respuesta correcta.


                  Seleccione una:
                      a.
                               0,953428100512033 -0,360923222629021 -0,156615623719456 -7,83247166929691 71,3073246472978 -477,308810252084


                      b.
                               0,953428100512033 -0,240615634933286 0,018289334586952 -0,192643792709023 0,257801229352489 -0,264172755417318


                      c.
                               0,002208 0,953428100512033 -0,240615634933286 0,018289334586952 -0,192643792709023 0,257801229352489


                      d.
                               0,501422 0,7644490620667 -0,221463080332498 -0,28431476442521 0,279801708997431 -0,295480868729765 0,19723372


                      e.
                               0,9534281 0,7644490620667 -0,221463080332498 -0,28431476442521 0,279801708997431 -0,295480868729765




                  Respuesta incorrecta.



    Pregunta 3    Dada una función f definida en [a, b] y un conjunto de números, llamados nodos, a = x0< x1< x2< … < xn = b ,
    Finalizado    un polinomio interpolante cúbico spline S, para f, es una función que satisface las siguientes condiciones:
    Puntúa como
    6,00
                  Nota: Marque la o las respuestas correctas.


                  Seleccione una o más de una:
                     a.       S'j+1(xj+1) = S'j(xj+1), para cada j=0, 1,..., n-2.


                     b. Sj+1(xj+1) = Sj(xj+1), para cada j=0, 1,..., n-2.


                      c.       S(xj) = f(xj+1), para cada j=0, 1,..., n.

                      d. S es un polinomio cúbico denotado Sj+1 en el subintervalo [xj , xj+1 ], para cada j=0, 1,..., n-1.

                     e.       S''j+1(xj+1) = S''j(xj+1), para cada j=0, 1,..., n-2.

                     f.       S(xj) = f(xj), para cada j=0, 1,..., n.

                     g. S es un polinomio cúbico denotado Sj en el subintervalo [xj , xj+1 ], para cada j=0, 1,..., n-1.

                      h. S'''j+1(xj+1) = S'''j(xj+1), para cada j=0, 1,..., n-2.



                  Respuesta correcta




file:///C:/Users/Usuario/Documents/Facultad/.Análisis%20Numérico/1er%20parcial/pa... 26/9/2021

---

<!-- Page 3 -->

GRUPO 4 (C5): Revisión del intento                                                                                                         Page 3 of 5



    Pregunta 4      Respecto al método de mínimos cuadrados, seleccione la o las afirmaciones correctas.
    Finalizado

    Puntúa como     Seleccione una o más de una:
    6,00                        




                                    a.    No puede utilizarse para encontrar un polinomio interpolante.      Si se puede, solo hay que seleccionar
                                                                                                             correctamente el grado.

                                    b. Es muy utilizado para encontrar parámetros de ecuaciones a partir de puntos experimentales.
                                     c.    El valor de la varianza siempre disminuye al aumentar el grado del polinomio.

                                    d. Para hallar los coeficientes del polinomio, el método resuelve un sistema de ecuaciones.         Correcta

                                     e.    El mejor polinomio de mínimos cuadrados es aquel que minimiza el valor del RMS.



                    Respuesta parcialmente correcta.
                    Ha seleccionado demasiadas opciones.




                                                               Ir a...
       ◄ GRUPO 4 (C4)                                                                                                           GRUPO 4 (C6) ►
                                                                IR

                                                                                                                                                    




file:///C:/Users/Usuario/Documents/Facultad/.Análisis%20Numérico/1er%20parcial/pa... 26/9/2021
