<!-- Source: segundo parcial 2.pdf -->

<!-- Page 1 -->

GRUPO 3 (C5): Revisión del intento                                         http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...




         Área personal / Mis cursos / Análisis Numérico para Ingeniería / 1er. Parcial 2do. Cuatrimestre 2020 / GRUPO 3 (C5)




              Comenzado el     miércoles, 9 de diciembre de 2020, 16:40
                     Estado    Finalizado
               Finalizado en   miércoles, 9 de diciembre de 2020, 17:33
          Tiempo empleado      52 minutos 56 segundos
                Calificación   27,33 de 35,00 (78%)




1 of 9                                                                                                             1/15/21, 12:33 PM

---

<!-- Page 2 -->

GRUPO 3 (C5): Revisión del intento                                                     http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...

         Pregunta 1

         Finalizado

         Puntúa 14,00 sobre 15,00




           Un termómetro infrarrojo proporciona el siguiente perfil de temperaturas normalizadas, medidas a lo largo de una barra de
           aproximadamente 3 metros.

                  X        Temp.
            0.000000 0.002208
            0.261799 0.255457
            0.523599 0.501422
            0.785398 0.701554
            1.047198 0.871329
            1.308997 0.963868
            1.570796 0.997367
            1.832596 0.971275
            2.094395 0.862901
            2.356195 0.710969
            2.617994 0.494445
            2.879793 0.260842
            3.141593 0.005499
               1. Calcule los coeficientes del polinomio de mínimos cuadrados que mejor ajuste a los datos.
               2. Grafique los datos y el polinomio calculado en el inciso anterior.
               3. Analice y explique en sus palabras los resultados obtenidos.




           1) El polinomio que mejor se acopla a los datos es :

           0.039242898 x4 -         0.246049334 x3 +     0.077786851      x2   +   0.968440209   x   +   0.00205743


           2) Imagen adjunta.


           3) El polinomio elegido fue de grado 4 ya que este polinomio posee una varianza de 0.000020 y un RMS de 0.003484, para grados
           menores o mayores de estos ya presentaban varianzas mayores, y al aumentar los grados, si bien podría conseguir una varianza
           menor, crecería mucho el RMS, por lo que no es conveniente buscar un polinomio de grado mayor.

           Al ser la varianza tan pequeña, el polinomio pasa casi por encima de todos los puntos dato.




                grafico.png



           Comentario:
           1- Correcto.
           2- Correcto.
           3- Correcto, podría explayarse un poco más.




2 of 9                                                                                                                            1/15/21, 12:33 PM

---

<!-- Page 3 -->

GRUPO 3 (C5): Revisión del intento                                                            http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...

         Pregunta 2

         Parcialmente correcta

         Puntúa 1,33 sobre 5,00




           Para la utilización del método de Spline

           Seleccione una o más de una:
                a. Si la función presenta una discontinuidad, no es posible, de ninguna manera, utilizar este método. 

                b. El método requiere que, para un mismo trazador, haya continuidad de la función, la derivada primera y la derivada segunda. 

                c. No es posible utilizar un extremo con frontera libre y otro con frontera sujeta.

                d. Es un método útil para funciones suaves, sin variaciones abruptas.

                e. Siendo una aproximación con polinomios de grado 3, aproxima mejor los tramos lineales o cuadráticos.




           Respuesta parcialmente correcta.
           Ha seleccionado correctamente 1.
           Las respuestas correctas son: El método requiere que, para un mismo trazador, haya continuidad de la función, la derivada primera y
           la derivada segunda., Es un método útil para funciones suaves, sin variaciones abruptas.




3 of 9                                                                                                                                   1/15/21, 12:33 PM

---

<!-- Page 4 -->

GRUPO 3 (C5): Revisión del intento                                                  http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...

         Pregunta 3

         Finalizado

         Puntúa 5,00 sobre 5,00




           Considere la función S(x) definida a continuación:
           S0 (x) = 2 ⋅ x3 + x2 − 22 ⋅ x + 26; 0 ≤ x ≤ 1
           S1 (x) = 7 ⋅ x2 − 28 ⋅ x + 28; 1 ≤ x ≤ 3
           S (x) = −3 ⋅ x3 + 34 ⋅ x2 − 109 ⋅ x + 271; 3 ≤ x ≤ 4
           Demuestre a partir de los valores de la siguiente tabla, cuáles propiedades cumple y cuáles no cumple S(x), para ser considerada
           una interpolación segmentada de splines cúbicos.

            x 0 1 3 4
            y 26 7 7 187



           Las condiciones del método de Spline son:

              S(x j ) = f(x j ), para cada todo valor de j.
              S j+1 (x j+1 ) = S j (x j+1 ),
              S' j+1 (x j+1 ) = S' j (x j+1 ),
              S'' j+1 (x j+1 ) = S'' j (x j+1 )

           El polinomio solamente cumple la tercera y cuarta condición.

           Incumplimiento de la primer condición:
           s(3)= -3*27+34*9-109*3+271=169 != 7 (valor que toma en la tabla)

           Incumplimiento de la segunda condición:
           s1(3)=7*9-28*3+28=7
           s(3)= -3*27+34*9-109*3+271=169

           7!=169, no cumple la condición


           Cumplimiento de la tercer condición:
           s'1(x)=14x-28               s'(x)=-9x**2+68x-109
           Reemplazando ambas en el punto x=3
           s'1(3)=14              s'(3)=14

           Por lo tanto, la derivada es continua.


           Cumplimiento de la cuarta condición:
           s''1(x)=14   s''(x)=-18x+68
           Reemplazando ambas en el punto x=3
           s''1(3)=14          s''(3)=14

           Por lo tanto, la derivada segunda es continua.



           Comentario:
           Correcto.




4 of 9                                                                                                                           1/15/21, 12:33 PM
