<!-- Source: segundo parcial 3.pdf -->

<!-- Page 1 -->

GRUPO 3 (C6): Revisión del intento                                                        http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...




         Área personal / Mis cursos / Análisis Numérico para Ingeniería / 1er. Parcial 2do. Cuatrimestre 2020 / GRUPO 3 (C6)




                  Comenzado el       viernes, 11 de diciembre de 2020, 17:52
                         Estado      Finalizado
                  Finalizado en      viernes, 11 de diciembre de 2020, 18:51
           Tiempo empleado           59 minutos 5 segundos
                    Calificación     25,00 de 35,00 (71%)


          Pregunta 1

          Finalizado

          Puntúa 12,00 sobre 12,00




            Integre la siguiente función:
              b 1          2
            ∫a √2⋅π e−x /2 dx
            entre los límites a=-1 y b=1, utilizando 6 intervalos.
                  1. Resuelva por el método de trapecios compuestos.
                  2. Resuelva por el método de 1/3 de Simpson.
                  3. Resuelva por el método de 3/8 de Simpson.
                  4. Calcule la diferencia entre los resultados, compare y enuncie con sus palabras las conclusiones que obtiene. Qué haría para
                     obtener una diferencia menor entre los resultados de 1 y 2?

            Para todas las resoluciones utilice un h=1/3 (aprox 0.33333) (ya que el intervalo es de longitud 2 y habia que usar 6 intervalos)


            1) Resuelto por trapecios obtuve 0.6781870727

            2) Resuelto por 1/3 de Simpson obtuve 0.6827537708
            3) Resuelto por 3/8 de Simpson obtuve 0.6828468302



            4) La diferencia entre trapecios y 1/3 de Simpson es: −0,004566698
            La diferencia entre trapecios y 3/8 de Simpson es: −0,004659757

            La diferencia entre 1/3 y 3/8 de Simpson es: −0,000093059




            Es lógico que entre los métodos de los trapecios y ambos de Simpson se obtuvo una diferencia del orden de 0.001 aprox ya que el
            orden de error de trapecios es de h2 mientras que ambos de Simpson son de orden h4 lo cual también se evidencia en la diferencia
            entre ambos de Simpson.
            A su vez, el resultado obtenido por 1/3 de Simpson es mas exacto que el de 3/8 ya que si bien ambos tienen orden de error de h4, en
            el caso de 1/3 ese factor esta dividido por 180 mientras que en 3/8 lo esta por 80.



            Para disminuir la diferencia entre lo obtenido por trapecios y lo obtenido por 1/3 de Simpson seria utilizar mas trapecios, los cual se
            traduciría en un h mas pequeño, aunque 1/3 de Simpson también se vería beneficiado ya que aumentaría la cantidad de arcos de
            parábola utilizados para el calculo de la integral, pero a fin de cuenta, su diferencia disminuiría




            Comentario:
            Correcto



1 of 3                                                                                                                                 1/15/21, 12:33 PM

---

<!-- Page 2 -->

GRUPO 3 (C6): Revisión del intento                                                          http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...

         Pregunta 2

         Finalizado

         Puntúa 5,00 sobre 13,00




           Dada la siguiente ecuación que tiene infinitas raíces:

           y = ln(x2 + 1) − ex/2 ⋅ cos(π ⋅ x)
               1. Grafique en el intervalo [-5;6].
               2. Se quiere emplear el método de Bisección para encontrar una solución aproximada de la primera raíz para x>0, asegurando
                  que |f(xi)|<1.10-5. Indique intervalo, cantidad de iteraciones y error. Muestre que se verifica la condición de aplicación del
                  método.
               3. Ahora aproxime la misma raíz mediante el método de Newton-Raphson, asegurando que |xi-xi-1|<1.10-5. Indique valor
                  inicial, cantidad de iteraciones y error.
               4. Son comparables los resultados obtenidos? En pocas palabras enuncie sus conclusiones.

           1) Imagen adjunta

           2)El intervalo inicial fue de [0;1] y el final fue de [ 0.4525299; 0.4525452 ]
           Se realizaron 17 iteraciones.
           El error en x es:        0.0000076
           El error en y es:        0.0000295
           Cumple la condicion de corte ya que el valor de y en el punto medio del intervalo final es menor a 0.00001.

           3) El valor inicial utilizado fue x=0.5, realizo 2 iteraciones y el error en y fue 0.0000058 y el error en x : 0.0013053


           4) Si bien sus resultados si son comparables, sus formas de llegar al resultado no lo son. Ambos métodos realizaron una
           aproximación muy buena, pero eso fue debido a la pequeña tolerancia aceptada.

           Como dije anteriormente, sus formas de llegar al resultado no son comparables: mientras que por bisección tomo 17 iteraciones
           llegar al valor deseado, con Newton en un valor inicial mas o menos cercano, tomo solamente 2 iteraciones. Igualmente, no tienen
           tampoco el mismo valor computacional, ya que para Newton hay que calcular en todas las iteraciones el valor de la derivada y de la
           función, mientras que en bisección solamente la función (sin tener en cuenta que encima al ser una función compleja, no es fácil de
           derivar).
           También podemos decir que las condiciones para aplicar bisección son mucho mas simples que los de Newton: para aplicar
           bisección solamente debe cumplirse el teorema de Bolzano, mientras que en Newton se debe cumplir varias condiciones tanto para
           la función en si, como para sus derivadas tanto primera como segunda (por ejemplo, debe mantener su concavidad en todo el
           intervalo analizado).
                funcion.png



           Comentario:
           1- Correcto.
           2- Ojo que el error en y no se verifica.
           3- El valor de la raíz? Mal
           4- Incorrecto.




2 of 3                                                                                                                                1/15/21, 12:33 PM

---

<!-- Page 3 -->

GRUPO 3 (C6): Revisión del intento                                                    http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...

         Pregunta 3

         Finalizado

         Puntúa 8,00 sobre 10,00




           Indique si el enunciado es verdadero o falso. Justifique en pocas palabras su respuesta acerca de aquellos enunciados que
           considere falsos:
           1.- El método de Bisección no permite el cálculo de raíces reales múltiples.
           2.- Perturbar los coeficientes de un polinomio puede afectar el valor y la cantidad de raíces reales del mismo.

           3.- Una de las utilidades del método de Romberg es aproximar una integral definida sin importar la cantidad de datos de la muestra.
           4.- La cantidad de iteraciones necesarias para obtener la solución de una ecuación no lineal a partir del mismo valor inicial, por
           medio del método de Newton-Raphson es menor que si se utiliza el método de Punto Fijo Sistemático.
           5.- El error global en el método de los Trapecios es la suma de los errores de los trapecios extremos en Trapecios Compuestos.




           1) VERDADERO

           2) VERDADERO
           3) FALSA. Para poder aplicar el método de Romberg hace falta tener una cantidad de datos igual a 2 N siendo N un numero natural.

           4)VERDADERO
           5)FALSO. Principalmente ya que el error global por trapecios es mayor que el de trapecios compuestos, si el enunciado fuese
           verdadero, esto seria al revés. El error global en trapecios compuestos es en realidad la suma de los errores locales de los trapecios
           que lo componen. A su vez, el error global de trapecios es del orden de h, mientras que en trapecios compuestos de h 2 , por lo que
           el error por trapecios compuestos es menor que el de trapecios




           Comentario:
           1- Incorrecto.
           2- Correcto.

           3- Correcto                          Facultad de Ingeniería - Universidad Nacional de Mar del Plata
           4- Correcto.
           5- COrrecto.                                                    INFO
                                                                   Facultad de Ingeniería
                                                          Universidad Nacional de Mar del Plata

          ◄ GRUPO 3 (C5)
                                                                    CONTÁCTANOS
          Ir a...
                                                                  Phone : (0223) 481-6600
                                                                                         Inscripción 2do. Parcial - 2do. Cuatrimestre 2020 ►


   Resumen de retención de datos
   Descargar la app para dispositivos móviles




3 of 3                                                                                                                               1/15/21, 12:33 PM
