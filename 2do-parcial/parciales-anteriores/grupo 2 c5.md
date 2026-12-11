<!-- Source: grupo 2 c5.pdf -->

<!-- Page 1 -->

GRUPO 2 (C5): Revisión del intento                                                                                  Page 1 of 7




   Área personal / Mis cursos / Análisis Numérico para Ingeniería / 1er. Parcial 2do. Cuatrimestre 2020 / GRUPO 2 (C5)




        Comenzado el miércoles, 9 de diciembre de 2020, 19:04
                Estado    Finalizado
         Finalizado en    miércoles, 9 de diciembre de 2020, 20:04
              Tiempo      59 minutos 24 segundos
            empleado
           Calificación   31,50 de 35,00 (90%)




file:///C:/Users/Usuario/Documents/Facultad/.Análisis%20Numérico/1er%20parcial/Pa... 26/9/2021

---

<!-- Page 2 -->

GRUPO 2 (C5): Revisión del intento                                                                                            Page 2 of 7



    Pregunta 1     Describa las características de los métodos de Lagrange, Newton Ascendente, Newton Descendente y Newton
    Finalizado     diferencias divididas. Que ventajas, desventajas y limitaciones tiene cada uno de ellos, en que caso usaría cada
    Puntúa 10,00   uno y en que caso no los usaría.
    sobre 10,00



                   METODO LAGRANGE
                   Este metodo se caracteriza por ser el cociente de dos polinomios, o mejor dicho de dos productorias.

                   Se puede utilizar para puntos dato equiespaciados como para puntos datos o nodos no equiespaciados.
                   El polinomio de lagrange se puede dividir en polinomios de grado n para cada punto. Por lo que el metodo es
                   mas simple.


                   Ventajas:
                   - Los coeficientes se obtienen de una forma simple.
                   - Se puede evaluar y obtener el valor de un punto intermedio sin tener que resolver todo el polinomio, es decir
                   no es necesario tener los coeficientes del polinomio final.

                   Desventajas:
                   - Su uso es restringido para las funciones donde sus derivadas tengan cotas conocidas, tales como las
                   trigonometricas o las logaritmicas.


                   METODO NEWTON ASCENDENTE Y METODO NEWTON DESCENDENTE
                   Estos metodos solo sirven para los puntos datos que son equiespaciados.

                   Entre estos dos metodos no hay diferencia a la hora de usarlos, ya que voy a obtener el mismo resultado.

                   Lo unico que obtiene cada uno es que el ascendente obtiene los primeros valores de la funcion, dependiendo del
                   orden. Mientras que el descendente obtiene los valores finales de la tabla.
                   Son metodos que sirven para calcular a mano, es decir, que son generados para interpolar, puedo encontrar valores
                   intermedios en forma manual. Se trabaja con pocos decimales

                   La unica diferencia que se obtiene es al calcularlo a mano, se ve una mayor variacion ya que es donde el error es
                   mayor y tengo menos decimales.


                   METODO DIFERENCIAS DIVIDAS

                   Este metodo se puede utilizar para los puntos datos equiespaciados como los no equiespaciados.

                   Se caracteriza por ser un cociente incremental. La diferencia va aumentando con el numero de orden.

                   Se suele usar para puntos dato no equiespaciados. Igual que el metodo de Lagrange.




                   Comentario:
                   Buenas descripciones.

                   "Su uso es restringido para las funciones donde sus derivadas tengan cotas conocidas, tales como las
                   trigonometricas o las logarítmicas"

                   No es restringido, pero facilita calculos de error.




file:///C:/Users/Usuario/Documents/Facultad/.Análisis%20Numérico/1er%20parcial/Pa... 26/9/2021

---

<!-- Page 3 -->

GRUPO 2 (C5): Revisión del intento                                                                                              Page 3 of 7



    Pregunta 2    Una señal eléctrica (senoidal) presenta los siguientes datos:
    Finalizado
                             0,10            224,3280
    Puntúa 6,00
                             0,40            277,1652
    sobre 7,00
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


                  C) El metodo que mas se aproxima es el de SPLINE CUBICO, ya que al tratarse de una funcion senoidal, se conoce
                  la trayectoria que debe tener la funcion, ademas cumple que todos los puntos pasen por la misma.

                  Y este metodo lo que hace es copiar la forma que se desea, en este caso la funcion seno. Ademas de que puedo
                  obtener los valores intermedios en los intervalos, lo que hizo que mi funcion se acercara mas a la deseada.

                  Al no tener un punto donde cambiara la pendiente o marcara una diferencia en el grafico, se pudo calcular un
                  solo polinomio y de manera mas simple.

                  Con respecto al metodos de MINIMOS CUADRADOS, este no se acerco a la funcion final o esperada. ya que al
                  tratarse de diferencias entre el valor dato y el polinomio aproximante, el error que se obtiene es minimo pero los
                  puntos no coinciden con la funcion. por lo que no se aproxima a la funcion seno.

                  Se obtuvo un polinomio de grado 5 (el de la figura), con la minima varianza posible. Cuando se calculo el
                  polinomio de grado 6, la funcion se acercaba a la deseada pero la varianza tendia a infinito.

                  Y por esa condicion se descarto este metodo.



                      Minimoscuadrados.png
                      SPLINE.png



                  Comentario:
                  correcto a y b)

                  c) es correcta la conclusión sin embargo el polinomio MC de grado 6 es un polinomio interpolante (son 7 puntos).




file:///C:/Users/Usuario/Documents/Facultad/.Análisis%20Numérico/1er%20parcial/Pa... 26/9/2021

---

<!-- Page 4 -->

GRUPO 2 (C5): Revisión del intento                                                                                               Page 4 of 7



    Pregunta 3    1) Indique y describa brevemente un problema en el que utilizaría el método de Spline Cúbico (cantidad y
    Finalizado    características de datos, resultado, restricciones).
    Puntúa 8,00
                  2) Enumere las condiciones que cumplen los polinomios de Spline Cúbico y explique en que consiste cada una de
    sobre 8,00
                  ellas. Describa como es una frontera libre y una frontera sujeta.


                  1) Utilizaria este metodo para algun problema de dibujo como el visto en la clase de teoria o para alguno de
                  sistema CAD, ya que las funciones de interpolacion pasan por los puntos datos y ademas siguen una forma
                  especifica.
                  En este metodo, se pueden usar pocos puntos y se puede obtener perfectamente la forma deseada. Se caracteriza
                  por ser una interpolacion por tramos o segmentada, esto significa que se divide el intervalo y se obtienen
                  polinomios diferentes en cada uno de estos, que luego se grafican, los tres intervalos y donde quedan conectadas
                  o anexadas las funciones. y se obtiene el resultado final.
                  Del ejemplo de la teoria, se dividio en 3 intervalos todo el sistema por lo que se obtienen 3 polinomios distintos,
                  estos tramos se debieron a los puntos que no cumplian con las condiciones de SPLINE, pero tampoco se podian
                  excluir ya que son parte de la figura.
                  Una vez que se obtuvieron los 3 trazadores, se grafican todos juntos y se logro el dibujo final.
                  No se necesitaron muchos puntos para cada intervalo, entre 2( minimo) y 10 datos aproximadamente,
                  dependiendo de cada tramo. No necesariamente tienen que ser tan pocos puntos.
                  Con respecto a los datos, se consideraron los datos tipo real debido a las cuentas que se realizan para conseguir
                  los coeficientes y ademas los datos pueden ser tanto equiespaciados como no equiespaciados.

                  Como resultado, la funcion pasa por todos los puntos dato de la funcion.
                  La unica limitacion que hubo, que ya nombre arriba, es que en los puntos donde no eran iguales los polinomios,
                  estos no se podian omitir, ya que limitaban una parte del dibujo.
                  No encuentro restricciones para la cantidad de puntos, ni para el calculo de los coeficientes.
                  2) Para una funcion f debe satisfacer las siguiente condiciones:

                  a) S es un polinomio cubico, denotado Si, en el intervalo [xi, xi+1] para cada i= 0,1,...,n-1
                  Existe un polinomio de grado 3 que lo llamo Si, para un cierto subintervalo (cada 2 puntos hay un subintervalo)

                  b) S( xi)= f(xi) para cada j=0,1,...n-2
                  Se refiere a que el polinomio pasa por el punto [xi, f(xi)] (interpolacion)

                  c) Si+1(xi+1)=Si(xi+1) para cada i=0,1,....,n-2

                  El polinomio en el que estamos "parado" comparte un punto con el polinomio siguiente. Ej: S0 esta en el intervalo
                  (xo,yo) y (x1,y1) y S1 en (x1,y1) y (x2,y2). Ambos polinomios pasan por el mismo punto que seria (x1,y1) y asi
                  sucesivamente con cada polinomio.

                  d) S’i+1(xi+1)=S’i(xi+1) para cada i=0,1,....,n-2

                  Ya que ambos polinomios pasan por el mismo punto, sus derivadas primeras tambien pasan y son iguales. En un
                  cierto punto (xi,yi) tengo la misma pendiente para ambos polinomios.

                  e) S”i+1(xi+1)=S”i(xi+1) para cada i=0,1,....,n-2

                  Las derivada segunda de ambos polinomios son iguales en el punto (xi,yi) es decir el que comparten.

                  (Lo deje generico al resto de las explicaciones)

                  En conclusion, tanto el polinomio donde estoy y el siguiente a este, en el mismo punto, van a tener misma
                  pendiente y misma concavidad

                  f) Se satisface una del siguiente conjunto de condiciones de frontera:

                         i) (frontera natural): S0’’(x0)=Sn-1’’(xn)=0: Derivada segunda igual a cero en los extremos (derivada
                  primera constante)

                  Como no conozco las funciones en los extremos, por lo que fijo un valor, en este caso cero, para poder resolver el
                  sistema de ecuaciones y obtener los coeficientes.

                         ii) (frontera sujeta): S'(xo)= f'(xo)

                                               S'f(xn)= f'(xn)

                          La derivada primera en los extremos del polinomio es igual a la funcion que estoy ajustando o que quiero
                  conocer, resulta muy dificil implementar esta condicion.




                  Comentario:




file:///C:/Users/Usuario/Documents/Facultad/.Análisis%20Numérico/1er%20parcial/Pa... 26/9/2021

---

<!-- Page 5 -->

GRUPO 2 (C5): Revisión del intento                                                                                                Page 5 of 7



    Pregunta 4      Si cuenta con una serie de 8 puntos (valores de x e y) indique cual o cuales de las siguientes afirmaciones es
    Parcialmente    correcta.
    correcta

    Puntúa 2,50     Seleccione una o más de una:
    sobre 5,00
                            a.   Los coeficientes indeterminados se obtienen con la resolución se un sistema lineal.

                           b. Un polinomio de grado 7 va a interpolar los valores dato.

                            c.   El polinomio obtenido por Newton ascendente tiene una expresión de error menor al obtenido por
                                 Lagrange.

                            d. El polinomio obtenido por Lagrange no se puede calcular si los valores no son equiespaciados.

                            e.   Se puede obtener un polinomio aproximado de grado 6 eliminando un valor dato.



                    Respuesta parcialmente correcta.
                    Ha seleccionado correctamente 1.
                    Las respuestas correctas son: Un polinomio de grado 7 va a interpolar los valores dato., Los coeficientes
                    indeterminados se obtienen con la resolución se un sistema lineal.



    Pregunta 5      Al utilizar el método de Mínimos Cuadrados
    Correcta

    Puntúa 5,00     Seleccione una o más de una:
    sobre 5,00
                            a.   El RMS o error medio cuadrático aumenta a partir del grado optimo de la aproximación.

                            b. Si los valores tienen una tendencia clara, se pueden estimar valores dentro y fuera del intervalo de datos.

                           c.   El polinomio obtenido no pasa necesariamente por algún valor.

                            d. El polinomio obtenido es de grado más alto cuanto mayor sea la cantidad de puntos dato.

                            e.   En la implementación del método se requiere resolver un sistema de ecuaciones lineales que es
                                 estrictamente diagonalmente dominante.



                    Respuesta correcta

                    La respuesta correcta es: El polinomio obtenido no pasa necesariamente por algún valor.




                                                     Ir a...
       ◄ GRUPO 2 (C4)                                                                                                  GRUPO 2 (C6) ►
                                                      IR

                                                                                                                                            




file:///C:/Users/Usuario/Documents/Facultad/.Análisis%20Numérico/1er%20parcial/Pa... 26/9/2021
