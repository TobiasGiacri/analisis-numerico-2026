<!-- Source: grupo 2 c5 (1).pdf -->

<!-- Page 1 -->

GRUPO 2 (C5): Revisión del intento                                                                                  Page 1 of 7




   Área personal / Mis cursos / Análisis Numérico para Ingeniería / 1er. Parcial 2do. Cuatrimestre 2020 / GRUPO 2 (C5)




        Comenzado el miércoles, 9 de diciembre de 2020, 20:17
                Estado    Finalizado
         Finalizado en    miércoles, 9 de diciembre de 2020, 20:22
              Tiempo      4 minutos 56 segundos
            empleado
           Calificación   23,50 de 35,00 (67%)




file:///C:/Users/Usuario/Documents/Facultad/.Análisis%20Numérico/1er%20parcial/otr... 26/9/2021

---

<!-- Page 2 -->

GRUPO 2 (C5): Revisión del intento                                                                                             Page 2 of 7



    Pregunta 1     Describa las características de los métodos de Lagrange, Newton Ascendente, Newton Descendente y Newton
    Finalizado     diferencias divididas. Que ventajas, desventajas y limitaciones tiene cada uno de ellos, en que caso usaría cada
    Puntúa 10,00   uno y en que caso no los usaría.
    sobre 10,00



                   Tanto para newton con diferencias ascendentes y descendentes los nodos tienen que estar equiespaciados y la
                   interpolación con diferencias divididas y el método de lagrange sirve para nodos no equiespaciados
                   método de lagrange: Interpolar por este método consiste en construir un polinomio Pn(x) de grado máximo n,
                   que pasa por n+1 puntos dados. La función f(x) tabulada en n+1 puntos xk es:
                   f(xk) = Pn(xk) para todo k=0,1,2,...,n
                   El polinomio Pn(x) está dado por una combinación de los respectivos Polinomios de Lagrange Ln,k(x):
                   Pn(x) = f(x0)Ln,0(x) + f(x1)Ln,1(x) + ... + f(xn)Ln,n(x)
                   y los polinomios de Lagrange se definen como:
                            (x-x0)(x-x1)....(x-xk-1)(x-xk+1)....(x-xn)
                   Ln,k(x) = -------------------------------------------

                    (xk-x0)(xk-x1)..(xk-xk-1)(xk-xk+1)..(xk-xn)




                   Una de las desventajas de este método es que si agrego o sacó un punto por ejemplo, alteró todos los
                   coeficientes del polinomio es decir que si se necesita un polinomio de un grado mayor no se puede aprovechar
                   nada, el número de operaciones es alto y la principal ventaja del método es su simplicidad al implementarlo.
                   Los polinomios de lagrange son usados para desarrollar métodos numéricos de derivacion e integracion.


                   método de newton con diferencias ascendente: Dados los valores yo,y1,..,yn de una funcion que tiene n+1 valores
                   equidistantes x0,x1,...,xn de la variable se busca un polinomio de grado n:

                   Pn=A0+A1*x+.....+A2*x*(x-x1)+....+An*x*(x-x1)*..*(x-xn-1) siendo A0,..,An los coeficientes que se obtienen al hacer
                   coincidir Pn(x) a las n+1 condiciones de pasar por los puntos de esta forma el polinomio queda:

                   Pn(x)=y0+s*deltayo+(s*(s+1)/2!)*delta**2yo+....+((s(s+1)....(s+n+1))/n!)*delta**n*yo
                   siendo s=(x-xo)/h.

                   Las diferencias finitas acendentes en xo se obtienen formando la tabla y tomando los elementos de la diagonal
                   decendente:
                     Y                A1                               A2                                    A3

                    f(x0)
                            > delta f(xo)

                    f(x1)                                > delta**2 f(xo)
                            > delta f(x1)                                                         > delta**3 f(xo)

                    f(x2)                                 > delta**2 f(x1)

                            > delta f(x2)

                    f(x3)
                      .

                      .

                      .      .............................................................................

                    f(xn)

                   Es usado para conseguir expresiones del polinomio derivada con datos equidistantes interpolados.

                   metodo de newton con diferencias descendentes:

                   Pn(x)=y0+s*deltay-1+(s*(s+1)/2!)*delta**2y-2+....+((s(s+1)....(s+n+1))/n!)*delta**n*y-n

                   siendo s=(x-xo)/h

                   Las diferencias finitas descendentes en xn se obtienen de la tabla anterior (se usa la misma tabla para los dos
                   tipos de diferencias) tomando los elementos de la diagonal ascendente.
                   En la tabla los terminos usados para las diferencias ascendentes esta referido a xo y las usadas para las diferencias
                   decendentes estan referidas a xn, por ende si tengo que interpolar un punto proximo a xo es conveniente usar dif
                   ascedentes y si es proximo a xn combiene usar dif descendentes.

                   una desventaja es que los puntos tienen que estar dentro del intervalo donde encontre el polinomio si esta por
                   fuera del intervalo genera un error grande.




file:///C:/Users/Usuario/Documents/Facultad/.Análisis%20Numérico/1er%20parcial/otr... 26/9/2021

---

<!-- Page 3 -->

GRUPO 2 (C5): Revisión del intento                                                                                              Page 3 of 7



                    una ventaja que tiene este metodo es que si quiero agregar o quitar puntos lo unico que tengo que hacer es
                    agregar un nuevo termino y el resto de los terminos sirve


                    Método de newton con diferencias divididas: util para casos donde los valores de x se encuentren espaciados de
                    forma arbitraria .
                    D**nf(xi)=(D**n-1f(xi+1)-D**n-1f(xi))/(xi+n-xi)

                    En la expresión de Pn(x) las dif div sirven para evaluar los coeficientes de cada término adicional para aumentar el
                    grado .




                    Comentario:



    Pregunta 2      Una señal eléctrica (senoidal) presenta los siguientes datos:
    Sin contestar
                               0,10            224,3280
    Puntúa como
                               0,40            277,1652
    7,00
                               1,00            201,1680
                               1,50             33,3705
                               2,00            138,0870
                               2,30            266,7660
                               3,10            198,6675

                    Obtenga (no es necesario que transcriba los coeficientes):
                    a) Una aproximación por Spline, grafique el resultado y adjunte la imagen.
                    b) Una aproximación por mínimos cuadrados, grafique el resultado y adjunte la imagen.
                    Explique

                    c) De los resultados obtenidos por los dos métodos, ¿cual considera que aproxima de forma más adecuada la
                    función?, explique el motivo de su elección.




file:///C:/Users/Usuario/Documents/Facultad/.Análisis%20Numérico/1er%20parcial/otr... 26/9/2021

---

<!-- Page 4 -->

GRUPO 2 (C5): Revisión del intento                                                                                               Page 4 of 7



    Pregunta 3     1) Indique y describa brevemente un problema en el que utilizaría el método de Spline Cúbico (cantidad y
    Finalizado     características de datos, resultado, restricciones).
    Puntúa 6,00
                   2) Enumere las condiciones que cumplen los polinomios de Spline Cúbico y explique en que consiste cada una de
    sobre 8,00
                   ellas. Describa como es una frontera libre y una frontera sujeta.


                   Un problema en el que utilizaria este metodo es para graficar el perfil de una montania rusa por ejemplo, veo si
                   hay puntos donde la derivada cambia abruptamente si los hay voy a tener tantos trazadores como puntos donde
                   la derivada cambie abruptamente para evitarlos y luego uno los trazadores. este metodo se usa cuando quieco
                   que la funcion copie bien una forma por ende la funcion que obtengo tiene que pasar por todos los puntos




                   cond de spline cubico:
                   la función tiene que cumplir cond de frontera:
                   frontera libre-> s´´(xo)=s´´(xn)=0 -> (segunda derivada cero en los extremos)
                   frontera sujeta-> s’(xo)=f’(xo) y s’(xn)=f’(xn) -> (la derivada en los extremos deben coincidir con la derivada de la
                   fun aprox)




                   Comentario:
                   1) correcto

                   2) faltan condiciones de los polinomios



    Pregunta 4     Si cuenta con una serie de 8 puntos (valores de x e y) indique cual o cuales de las siguientes afirmaciones es
    Parcialmente   correcta.
    correcta

    Puntúa 2,50    Seleccione una o más de una:
    sobre 5,00
                        a.   El polinomio obtenido por Lagrange no se puede calcular si los valores no son equiespaciados.

                       b. Un polinomio de grado 7 va a interpolar los valores dato.

                        c.   Los coeficientes indeterminados se obtienen con la resolución se un sistema lineal.

                        d. El polinomio obtenido por Newton ascendente tiene una expresión de error menor al obtenido por
                             Lagrange.

                        e.   Se puede obtener un polinomio aproximado de grado 6 eliminando un valor dato.



                   Respuesta parcialmente correcta.

                   Ha seleccionado correctamente 1.
                   Las respuestas correctas son: Un polinomio de grado 7 va a interpolar los valores dato., Los coeficientes
                   indeterminados se obtienen con la resolución se un sistema lineal.




file:///C:/Users/Usuario/Documents/Facultad/.Análisis%20Numérico/1er%20parcial/otr... 26/9/2021

---

<!-- Page 5 -->

GRUPO 2 (C5): Revisión del intento                                                                                                Page 5 of 7



    Pregunta 5      Al utilizar el método de Mínimos Cuadrados
    Correcta

    Puntúa 5,00     Seleccione una o más de una:
    sobre 5,00
                            a.   El RMS o error medio cuadrático aumenta a partir del grado optimo de la aproximación.

                            b. Si los valores tienen una tendencia clara, se pueden estimar valores dentro y fuera del intervalo de datos.

                           c.   El polinomio obtenido no pasa necesariamente por algún valor.

                            d. En la implementación del método se requiere resolver un sistema de ecuaciones lineales que es
                                 estrictamente diagonalmente dominante.

                            e.   El polinomio obtenido es de grado más alto cuanto mayor sea la cantidad de puntos dato.



                    Respuesta correcta
                    La respuesta correcta es: El polinomio obtenido no pasa necesariamente por algún valor.




                                                    Ir a...
       ◄ GRUPO 2 (C4)                                                                                                  GRUPO 2 (C6) ►
                                                     IR

                                                                                                                                            




file:///C:/Users/Usuario/Documents/Facultad/.Análisis%20Numérico/1er%20parcial/otr... 26/9/2021
