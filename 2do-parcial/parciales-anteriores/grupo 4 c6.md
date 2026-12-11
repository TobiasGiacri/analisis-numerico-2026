<!-- Source: grupo 4 c6.pdf -->

<!-- Page 1 -->

GRUPO 4 (C6): Revisión del intento                                                                                                       Page 1 of 5




   Área personal / Mis cursos / Análisis Numérico para Ingeniería / 1er. Cuatrimestre 2021 / GRUPO 4 (C6)




           Comenzado el viernes, 25 de junio de 2021, 16:45
                   Estado       Finalizado
           Finalizado en        viernes, 25 de junio de 2021, 17:44
                   Tiempo       59 minutos 3 segundos
                 empleado

    Pregunta 1              Con respecto a la Integración Numérica:
    Finalizado

    Puntúa como             Seleccione una o más de una:
    4,00                         a.   La integración numérica de Newton-Cotes tiene como fundamento teórico la integración definida de una
                                       función discreta.
                                  b. Una de las utilidades del método de Romberg es aproximar una integral definida sin importar la cantidad
                                       de datos de la muestra.
                                 c.   El método de Romberg se basa en estos dos conceptos: aproximaciones dadas por Trapecios
                                       Compuestos y la extrapolación de Richardson.

                                  d. El método de un 1/3 de Simpson es más preciso que 3/8 de Simpson porque el error de 3/8 de Simpson
                                       es 3 veces mayor que el de 1/3 de Simpson.

                                  e.   El error global en el método de los Trapecios es la suma de los errores de los trapecios extremos en
                                       Trapecios Compuestos.



                            Respuesta correcta




file:///C:/Users/Usuario/Documents/Facultad/.Análisis%20Numérico/1er%20parcial/pa... 26/9/2021

---

<!-- Page 2 -->

GRUPO 4 (C6): Revisión del intento                                                                                            Page 2 of 5



    Pregunta 2
                  Integre la siguiente función:
    Finalizado
                   b    1      2
    Puntúa como
                  ∫a        e−x /2 dx
                       √2⋅π
    10,00
                  entre los límites a=-1 y b=1, utilizando 6 intervalos.

                       1. Resuelva por el método de trapecios compuestos.
                       2. Resuelva por el método de 1/3 de Simpson.
                       3. Calcule la diferencia entre los resultados, compare y enuncie con sus palabras las conclusiones que obtiene.
                         ¿Qué haría para obtener una diferencia menor?


                  A)     El resultado obtenido por el método de trapecios compuestos es
                          Area= 0.965530
                  B) El resultado obtenido por el metodo de 1/3 simpson es:
                           Area=0.953460
                  C) La diferencia es : 0.965530-0.953460= 0.01207
                  el metodo que mejor aproxima es el de 1/3 simpson al aproximar por medio de un polinomio cuadratico y este
                  ajustar mejor que un trapecio la funcion dada


                  lo que podria hacer para obtener una diferencia menor seria aumentar la cantidad de intervalos, asi tambien
                  disminuyo el error que depende de la cantidad de intervalos




                  Comentario:
                  1 y 2- Resultados incorrectos. Debe tener un error en la función. Considero que los valores obtenidos son
                  coherentes entre sí.

                  3- Siempre es mejor obtener la diferencia absoluta y relativa al momento de comprar. En este caso, el error
                  relativo representa mejor la diferencia entre ambos métodos. Conclusiones correctas.




file:///C:/Users/Usuario/Documents/Facultad/.Análisis%20Numérico/1er%20parcial/pa... 26/9/2021

---

<!-- Page 3 -->

GRUPO 4 (C6): Revisión del intento                                                                                                   Page 3 of 5



    Pregunta 3
                    Dada la siguiente ecuación que tiene infinitas raíces:
    Finalizado

    Puntúa como
                    y = ln(x2 + 1) − ex/2 ⋅ cos(π ⋅ x)
    12,00                   1. Grafique en el intervalo [-5;6]. No es necesario que adjunte el gráfico.
                            2. Se quiere emplear el método de Bisección para encontrar una solución aproximada de la primera raíz para
                                  x>0, asegurando que |f(xi)|<1.10-5. Indique intervalo adoptado, cantidad de iteraciones para alcanzar
                                  la solución y error en la solución. Muestre que se verifica la condición de aplicación del método.
                            3. Ahora aproxime la misma raíz mediante el método de Punto Fijo sistemático, asegurando que
                                  |xi-xi-1|<1.10-5. Indique valor inicial, cantidad de iteraciones y error.
                            4. ¿Son comparables los resultados obtenidos? En pocas palabras enuncie sus conclusiones.


                    1) pongo el grafico en drive ya que no me deja subirlo al campus
                    https://drive.google.com/file/d/1UHCqRwU0rbw2aAFNEBJCgGvllbXrXoU3/view?usp=sharing


                    2) el intervalo adoptado fue [0;1] , la cantidad de iteraciones para encontrar la raiz fue 18 y el erro fue 3.8E-6
                    la raiz esta en : 0.45253372
                    se verifica ya que que F(0) es positiva y en F(1) es negativa siendo condicion para encontrar una raiz en el
                    intervalo
                    3)
                    Tomo por valor iniciar 0.5 , cantidad de iteraciones 4 y un error de 3.5E-6

                        la raiz esta en : 0.452531
                    4) si son comparables ya que, los dos tienen el mismo orden de error y aproximan muy bien, la diferencia entre
                    los metodos radica en la cantidad de iteraciones




                    Comentario:
                    4- Incorrecto. No son comparables debido a que en ambos casos el error se mide de manera diferente. El primero
                    se evalúa sobre f(x) o "y" y el segundo sobre el eje x.




    Pregunta 4
                    Señale cuales de las afirmaciones son verdaderas
    Finalizado

    Puntúa como
    4,00
                    Seleccione una o más de una:
                             a.     Newton converge cuando la ecuación permite encontrar una f’(x) tal que |f’(x)|<1.

                             b. Punto fijo requiere que la f’’(x) mantenga el signo positivo o negativo.

                             c.     Bisección converge si la distancia entre los valores iniciales no es muy grande.

                            d. Punto fijo converge si la ecuación permite encontrar una g(x) tal que |g’(x)|<1.

                             e.     Newton converge si se puede encontrar una f’(x) mayor a 1.

                            f.     Bisección requiere que exista solo una raíz dentro de un intervalo.




                    Respuesta correcta




                                                        Ir a...
       ◄ GRUPO 4 (C5)                                                                                         Resultados 1er. Parcial 2021 ►
                                                          IR

                                                                                                                                              




file:///C:/Users/Usuario/Documents/Facultad/.Análisis%20Numérico/1er%20parcial/pa... 26/9/2021
