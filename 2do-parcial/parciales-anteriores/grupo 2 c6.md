<!-- Source: grupo 2 c6.pdf -->

<!-- Page 1 -->

GRUPO 2 (C6): Revisión del intento                                                                                                   Page 1 of 5




   Área personal / Mis cursos / Análisis Numérico para Ingeniería / 1er. Parcial 2do. Cuatrimestre 2020 / GRUPO 2 (C6)




          Comenzado el viernes, 11 de diciembre de 2020, 20:52
                    Estado    Finalizado
           Finalizado en      viernes, 11 de diciembre de 2020, 21:41
                    Tiempo    49 minutos 31 segundos
                  empleado
             Calificación     17,83 de 30,00 (59%)

    Pregunta 1               Explique en detalle, en que consiste el método de 1/3 Simpson, sus ventajas y desventajas respecto de otros
    Finalizado               métodos, y limitaciones.
    Puntúa 3,50
    sobre 5,00               El metodo 1/3 de Simpson nos permite obtener una integral, es decir, el area bajo la curva de un conjunto de
                             numeros. Con el, se obtienen arcos de parabolas mediante ternas de puntos ( la cantidad de puntos debe ser
                             impar), y asi se consigue una aproximacion de un polinomio de grado 2.
                             Este metodo como otros se utilizan porque poseen un mejor ajuste y menor error de rendodeo. (metodos de
                             newton-cotes)


                             Este metodo se caracteriza por tener un ERROR LOCAL de orden 5, comparandolo con el metodo de trapecios
                             (error de orden 3), por lo que el error es mas chico, por lo que 1/3 de simpson es mas exacto.
                             Tambien presenta un ERROR GLOBAL de orden 4, igual que el metodo de 3/8 de simpson, estos dos metodos no
                             presentan mejoria con respecto al otro. Pero al compararlo con el metodo de trapecios que es de orden 2, 1/3 de
                             simpson es mucho mas exacto.


                             Una ventaja que presenta es que se obtiene una mejor exactitud.


                             La limitacion o desventaja que presenta es que se deben usar puntos impares para poder calcularlo.

                             Con respecto a TRAPECIOS que puede usar cualquier cantidad de puntos, tanto par como impar.
                             Comparando con ROMBERG, este necesita la cantidad de trapecios y la cantidad de puntos. Por lo que es mas
                             accesible dependiendo de los puntos.



                             Comentario:
                             Es correcta la descripción.

                             La ventaja, incompleta.
                             Las desventajas un poco mejor.




file:///C:/Users/Usuario/Documents/Facultad/.Análisis%20Numérico/1er%20parcial/Pa... 26/9/2021

---

<!-- Page 2 -->

GRUPO 2 (C6): Revisión del intento                                                                                              Page 2 of 5



    Pregunta 2
                   Para realizar el corte de una pieza se tienen las siguientes dos ecuaciones que representan la curva inferior y
    Finalizado
                   superior (respectivamente) de la pieza en cuestión.
    Puntúa 11,00
    sobre 20,00    y=sen(x^2)

                   y=2-cosh(x)
                   Réstelas para obtener una única expresión.

                      a. Obtenga las intersecciones de la x positiva y negativa por alguno de los métodos estudiados iterando hasta
                         asegurar que el error <= 10^-6. Indique valores obtenidos, error, método utilizado y justifique su elección
                      b. Grafíque la función resultante y adjúntela.
                      c. Con los límites obtenidos en a. integre la ecuación por el método de trapecios calculando 9 puntos entre
                         cada extremo. Si no obtuvo los resultados utilice el intervalo [-0.8:0.8]
                      d. Aplique el método de Romberg con los puntos usados en c. ¿Mejora el resultado?, ¿por qué lo sabe?.




                   El metodo que utilice fue: Biseccion.
                   Los valores de las intersecciones o raices fueron: [- 0.829832 ; 0.829832]
                   Utilice este metodo, ya que resulta mas simple a la hora de implementarlo, ya que no tuve que hacer calculos
                   aparte y siempre la funcion converge, ademas conozco la cantidad de iteraciones y el esfuerzo computacional es
                   menor, aunque no es el metodo mas exacto.
                   Me dio un error de 2.81x10^-7
                   Comparandolo con Newton-Raphson, el unico inconveniente que hay es que se necesita calcular la primera
                   derivada.
                   El error que tuve para este metodo fue de 4.29 x 10^-8. Aunque es un error mucho mas chico al calculado con
                   biseccion (de mayor orden), tuve problema a la hora de calcular las iteraciones y la derivada. Ademas de no estar
                   segura de que la funcion cumpliera con todas las condiciones de convergencia.


                   Considerando las cantidad de decimales, no hubo mucha variacion en el resultado. Por lo que preferi elegir
                   biseccion.


                   c) La integral me dio: 1.07837009


                   d) El resultado por el metodo de Romberg es: 1.09426796
                   Como romberg es una mejora del metodo de trapecios, ya que encuentra la manera de refinar los valores de area
                   obtenidos por el numero de trapecios, en este caso 8, por lo que la integral es mas exacta.
                   La cantidad de puntos no puede ser cualquiera como en trapecios, en este caso la cantidad de puntos es :2^N+1
                   (N numero de trapecios)

                   Por lo que restringe el tamaño del intervalo a la hora de trabajar y lo vuelve mas exacto.



                   Comentario:
                   a) los resultados son correctos pero no informa interaciones ni intervalo inicial para verificar el error.

                   b) no hay gráfico

                   c) correcto

                   d) correcto, si bien la justificación no es completa.
                   ¿que significa esto? "restringe el tamaño del intervalo a la hora de trabajar y lo vuelve mas exacto"




file:///C:/Users/Usuario/Documents/Facultad/.Análisis%20Numérico/1er%20parcial/Pa... 26/9/2021

---

<!-- Page 3 -->

GRUPO 2 (C6): Revisión del intento                                                                                                 Page 3 of 5



    Pregunta 3
                    Señale cuales de las afirmaciones son verdaderas:
    Parcialmente
    correcta

    Puntúa 3,33
    sobre 5,00      Seleccione una o más de una:
                            a.   No es recomendable sumar resultados obtenidos por diferentes métodos, ya que tienen diferente orden
                                 de error.

                            b. Romberg no puede ser usado si tiene como dato una función. Se requiere tener 2^n puntos.



                           c.   Aplicando el método de Romberg con suficientes datos, se obtienen resultados mejores que con 1/3
                                 Simpson

                            d. No todos los métodos de aproximación de integrales pueden verificar un cierto error, el método de
                                 trapecios siempre tendrá error diferente de 0 por su aproximación lineal.

                            e.   ⅜ simpson compuesto es una mejora respecto de ⅓ simpson



                           f.   ⅓ simpson compuesto es una mejora respecto de trapecios compuesto.

                            g. Los métodos de Newton-Cotes se basan en la suma de áreas discretas y aproximadas.




                    Respuesta parcialmente correcta.

                    Ha seleccionado correctamente 2.
                    Las respuestas correctas son:
                    Los métodos de Newton-Cotes se basan en la suma de áreas discretas y aproximadas.,
                    ⅓ simpson compuesto es una mejora respecto de trapecios compuesto., Aplicando el método de Romberg con
                    suficientes datos, se obtienen resultados mejores que con 1/3 Simpson




                                                     Ir a...                                           Inscripción 2do. Parcial - 2do.
       ◄ GRUPO 2 (C5)
                                                      IR                                                     Cuatrimestre 2020 ►

                                                                                                                                        




file:///C:/Users/Usuario/Documents/Facultad/.Análisis%20Numérico/1er%20parcial/Pa... 26/9/2021
