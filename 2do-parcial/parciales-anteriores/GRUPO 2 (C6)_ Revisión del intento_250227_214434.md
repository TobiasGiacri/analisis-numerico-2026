<!-- Source: GRUPO 2 (C6)_ Revisión del intento_250227_214434.pdf -->

<!-- Page 1 -->

6/7/2021                                                              GRUPO 2 (C6): Revisión del intento




   Área personal / Mis cursos / Análisis Numérico para Ingeniería / 1er. Cuatrimestre 2021 / GRUPO 2 (C6)


           Comenzado el viernes, 25 de junio de 2021, 16:07
                    Estado Finalizado
           Finalizado en      viernes, 25 de junio de 2021, 17:07
                   Tiempo 1 hora
                 empleado
                Calificación 24,00 de 35,00 (69%)


   Pregunta 1
   Finalizado

   Puntúa 6,00 sobre 6,00




     Señale cuales de las afirmaciones son verdaderas:

     Seleccione una o más de una:
           a.
                  Todos los métodos de aproximación de integrales pueden verificar un cierto error si se reduce lo suficiente el paso h.



           b. ⅓ simpson obtiene el valor de la integral integrando un polinomio de 2do grado obtenido por mínimos cuadrados.



           c.
                  ⅜ simpson obtiene el valor de la integral integrando un polinomio de 3do grado obtenido por mínimos cuadrados.



           d. ⅓ simpson y ⅜ simpson pueden ser inestables con h grande porque se pierde la estabilidad de la aproximación de cada intervalo.



           e.     Romberg requiere que la cantidad de intervalos sea potencia de 2.




     Respuesta correcta
     Las respuestas correctas son: Todos los métodos de aproximación de integrales pueden verificar un cierto error si se reduce lo suficiente el
     paso h., Romberg requiere que la cantidad de intervalos sea potencia de 2.




campus.fi.mdp.edu.ar/mod/quiz/review.php?attempt=84192&cmid=37069                                                                                   1/5

---

<!-- Page 2 -->

6/7/2021                                                           GRUPO 2 (C6): Revisión del intento

   Pregunta 2

   Finalizado

   Puntúa 6,00 sobre 6,00




     Señale cuales de las afirmaciones son verdaderas:



     Seleccione una o más de una:
           a.   Los métodos de Newton-Cotes se basan en la suma de áreas discretas y aproximadas.

           b. ⅓ simpson compuesto es una mejora respecto de trapecios compuesto.

           c.   ⅜ simpson compuesto es una mejora respecto de ⅓ simpson



           d. Romberg no puede ser usado si tiene como dato una función. Se requiere tener 2^n puntos.



           e.
                No es recomendable sumar resultados obtenidos por diferentes métodos, ya que tienen diferente orden de error.

           f.   No todos los métodos de aproximación de integrales pueden verificar un cierto error, el método de trapecios siempre tendrá error
                diferente de 0 por su aproximación lineal.

           g. Aplicando el método de Romberg con suficientes datos, se obtienen resultados mejores que con 1/3 Simpson



     Respuesta correcta
     Las respuestas correctas son:
     Los métodos de Newton-Cotes se basan en la suma de áreas discretas y aproximadas.,
     ⅓ simpson compuesto es una mejora respecto de trapecios compuesto., Aplicando el método de Romberg con suficientes datos, se
     obtienen resultados mejores que con 1/3 Simpson




campus.fi.mdp.edu.ar/mod/quiz/review.php?attempt=84192&cmid=37069                                                                                  2/5

---

<!-- Page 3 -->

6/7/2021                                                           GRUPO 2 (C6): Revisión del intento

   Pregunta 3

   Finalizado

   Puntúa 2,00 sobre 6,00




     Seleccionar el/los códigos que calculan el método de trapecios compuesto.

     Considere que:
     REAL y(n) , h

     h=paso
     y=valores de la función


           a.   trapecios=(h/2.)*(y(1)+2.*sum(y(2:n-1))+y(n))

           b. trapecios=(h/2.)*(2.*sum(y(1:n))-y(1)-y(n))

           c.   trapecios=(h*(y(1)+y(n))*0.5)+ h*sum(y(2:n-1))

           d. trapecios=(h*(y(1)+y(n))*0.5)+ h*0.5*sum(y(2:n-1))

           e.   trapecios=h*(y(1)/2.+sum(y(1:n))-y(n)/2.)

           f.   trapecios=(y(1)+ y(n) + sum(y(2:n-1)))*h*0.5



     Respuesta parcialmente correcta.
     Ha seleccionado correctamente 1.
     Las respuestas correctas son:
     trapecios=(h/2.)*(y(1)+2.*sum(y(2:n-1))+y(n)),

     trapecios=(h/2.)*(2.*sum(y(1:n))-y(1)-y(n)),
     trapecios=(h*(y(1)+y(n))*0.5)+ h*sum(y(2:n-1))




campus.fi.mdp.edu.ar/mod/quiz/review.php?attempt=84192&cmid=37069                                       3/5

---

<!-- Page 4 -->

6/7/2021                                                              GRUPO 2 (C6): Revisión del intento

   Pregunta 4

   Finalizado

   Puntúa 10,00 sobre 17,00




     Para realizar el corte de una pieza se tienen las siguientes dos ecuaciones que representan la curva inferior y superior (respectivamente) de
     la pieza en cuestión.
     y=sen(x^2)

     y=2-cosh(x)
     Réstelas para obtener una única expresión.

           a. Obtenga las intersecciones de la x positiva y negativa por alguno de los métodos estudiados iterando hasta asegurar que el error <=
              10^-6. Indique valores obtenidos, error, método utilizado y justifique su elección
           b. Grafíque la función resultante y adjúntela.

           c. Con los límites obtenidos en a. integre la ecuación por el método de trapecios calculando 9 puntos entre cada extremo. Si no obtuvo
              los resultados utilice el intervalo [-0.8:0.8]
           d. Aplique el método de Romberg con los puntos usados en c. ¿Mejora el resultado?, ¿por qué lo sabe?.




     A) El método que utilice fue biseccion.


     El valor de la raíz negativa fue de -0.829831, el error fue de 4.7 E-07, el intervalo utilizado fue de [-1,0] y las iteraciones necesarias fueron 21.

     El valor de la raiz positiva fue de 0.829831, el error fue de 4.7 E-07, el intervalo utilizado fue de [0,1] y las iteraciones necesarias fueron 21.


     Elegí este método ya que resulta mas simple a la hora de implementar, ya no que hay que hacer ninguna derivación y no hay problemas de
     convergencia en este caso.
     B)

     https://drive.google.com/file/d/1hrTB_Dg4H4N3E9vodBbQ2I6_aWyAt4RR/view?usp=sharing
     Lo subí a el drive ya que no me dejaba subir imágenes en este campo
     C) El valor de la integral fue de 1.084103


     D)El valor calculado con Romberg es de 1.096262

     El valor resultante del método de Romberg mejora el resultado ya que es un método que refina el resultado obtenido por el de trapecios.




     Comentario:
     a) correcto

     b) correcto
     c) no es el resultado que se obtiene con la cantidad de puntos indicada. Por la fundición los resultados son negativos

     d) No siempre mejora el resultado, debería indicar si se cumplen las condiciones para que eso suceda.




      ◄ GRUPO 2 (C5)

      Ir a...

                                                                                                                       Resultados 1er. Parcial 2021 ►




                                               Facultad de Ingeniería - Universidad Nacional de Mar del Plata


campus.fi.mdp.edu.ar/mod/quiz/review.php?attempt=84192&cmid=37069                                                                                            4/5

---

<!-- Page 5 -->

6/7/2021                                                    GRUPO 2 (C6): Revisión del intento

                                                                 INFO
                                                         Facultad de Ingeniería
                                                 Universidad Nacional de Mar del Plata


                                                          CONTÁCTANOS
                                                         Phone : (0223) 481-6600


                                                   Copyright © 2021 - DIFI - FI - UNMdP
Resumen de retención de datos
Descargar la app para dispositivos móviles




campus.fi.mdp.edu.ar/mod/quiz/review.php?attempt=84192&cmid=37069                                5/5
