<!-- Source: grupo 2 c6 (1).pdf -->

<!-- Page 1 -->

GRUPO 2 (C6): Revisión del intento                                                                                                       Page 1 of 5




   Área personal / Mis cursos / Análisis Numérico para Ingeniería / 1er. Parcial 2do. Cuatrimestre 2020 / GRUPO 2 (C6)




          Comenzado el viernes, 11 de diciembre de 2020, 21:13
                    Estado    Finalizado
           Finalizado en      viernes, 11 de diciembre de 2020, 21:37
                    Tiempo    23 minutos 59 segundos
                  empleado
             Calificación     14,00 de 30,00 (47%)

    Pregunta 1               Explique en detalle, en que consiste el método de 1/3 Simpson, sus ventajas y desventajas respecto de otros
    Finalizado               métodos, y limitaciones.
    Puntúa 1,00
    sobre 5,00               método de ⅓ simpson:
                             Este método sirve para calcular integrales definidas donde se conectan grupos sucesivos de tres puntos
                             sobre la curva mediante parábolas de segundo grado, la formula que resulta de calcular dicha integral bajo
                             estos polinomios se la denomina regla de simpson


                             abf(x)dxh3*[yo+4*y1+y2] con h=b-a2

                             se genera error de truncamiento al aplicar la regla y la formula del error de truncamiento local -> Ex= -h590*f(4)()
                             ventajas:Una ventaja del método es que es directo, es decir, que no necesita iteraciones para llegar a su
                             resultado.Para la identificación de datos correctos en la integral aproximada se efectúa por lo menos
                             integraciones con distinto número de sub-intervalos.
                             desventajas:El método se aplica si y solo si cumple con las condiciones específicas que este requiere, de lo
                             contrario en las funciones que no cumplan con las mismas, no se podrán realizar.Trabaja con dos grandes
                             secciones, y a su vez con dos márgenes de acotación.
                             una limitacion es que en el caso de que el intervalo [a,b] no sea lo sufucientemente pequeño el error cuando
                             calculo la integral puede ser muy grande por eso en este metodo divido el intervalo en n sibintervalos.




                             Comentario:
                             No queda claro las características del método, salvo la descripción general marcada con negrita.




file:///C:/Users/Usuario/Documents/Facultad/.Análisis%20Numérico/1er%20parcial/otr... 26/9/2021

---

<!-- Page 2 -->

GRUPO 2 (C6): Revisión del intento                                                                                           Page 2 of 5



    Pregunta 2
                  Para realizar el corte de una pieza se tienen las siguientes dos ecuaciones que representan la curva inferior y
    Finalizado
                  superior (respectivamente) de la pieza en cuestión.
    Puntúa 8,00
    sobre 20,00   y=sen(x^2)

                  y=2-cosh(x)
                  Réstelas para obtener una única expresión.

                      a. Obtenga las intersecciones de la x positiva y negativa por alguno de los métodos estudiados iterando hasta
                         asegurar que el error <= 10^-6. Indique valores obtenidos, error, método utilizado y justifique su elección
                      b. Grafíque la función resultante y adjúntela.
                      c. Con los límites obtenidos en a. integre la ecuación por el método de trapecios calculando 9 puntos entre
                         cada extremo. Si no obtuvo los resultados utilice el intervalo [-0.8:0.8]
                      d. Aplique el método de Romberg con los puntos usados en c. ¿Mejora el resultado?, ¿por qué lo sabe?.




                  a) el método que use es bisección ya que es el mas sencillo de usar me garantiza que siempre va a converger lo
                  único malo es que va a tener un numero alto de iteraciones
                  raíz 1 en x<0 es -0.8298096

                  error en x=0.0000244
                  error en y=-0.0000484
                  raiz 2 en x>0 es 0.8298096

                  error en x=0.0000244

                  error en y=-0.0000484




                  (use un graficador online porque no me anda el gnuplot )
                  c

                  el valor aproximado de la integral por el meodo de trapecio es: 1.078
                  d

                  el valor aproximado por el metodo de romberg es: 1.094

                  es una mejor aproximacion ya que el metodo de romberg se inicia con valores obtenidos por trapecios y el error
                  de integracion es muy pequeño y el metodo de trapecios no integra con mucha exctitud a menos que la
                  dictancia entre los puntos sea muy pequeña




                  Comentario:
                  a) los resultados no verifican el error

                  b) no hay grafico

                  c) correcto

                  d) correcto el resultado, la justificación es incompleta.




file:///C:/Users/Usuario/Documents/Facultad/.Análisis%20Numérico/1er%20parcial/otr... 26/9/2021

---

<!-- Page 3 -->

GRUPO 2 (C6): Revisión del intento                                                                                                 Page 3 of 5



    Pregunta 3
                    Señale cuales de las afirmaciones son verdaderas:
    Correcta

    Puntúa 5,00
    sobre 5,00
                    Seleccione una o más de una:
                            a.   No todos los métodos de aproximación de integrales pueden verificar un cierto error, el método de
                                 trapecios siempre tendrá error diferente de 0 por su aproximación lineal.

                            b. Romberg no puede ser usado si tiene como dato una función. Se requiere tener 2^n puntos.



                           c.   Los métodos de Newton-Cotes se basan en la suma de áreas discretas y aproximadas.

                           d. Aplicando el método de Romberg con suficientes datos, se obtienen resultados mejores que con 1/3
                                 Simpson

                           e.   ⅓ simpson compuesto es una mejora respecto de trapecios compuesto.

                            f.   ⅜ simpson compuesto es una mejora respecto de ⅓ simpson



                            g. No es recomendable sumar resultados obtenidos por diferentes métodos, ya que tienen diferente orden
                                 de error.



                    Respuesta correcta

                    Las respuestas correctas son:
                    Los métodos de Newton-Cotes se basan en la suma de áreas discretas y aproximadas.,
                    ⅓ simpson compuesto es una mejora respecto de trapecios compuesto., Aplicando el método de Romberg con
                    suficientes datos, se obtienen resultados mejores que con 1/3 Simpson




                                                     Ir a...                                           Inscripción 2do. Parcial - 2do.
       ◄ GRUPO 2 (C5)
                                                      IR                                                     Cuatrimestre 2020 ►

                                                                                                                                        




file:///C:/Users/Usuario/Documents/Facultad/.Análisis%20Numérico/1er%20parcial/otr... 26/9/2021
