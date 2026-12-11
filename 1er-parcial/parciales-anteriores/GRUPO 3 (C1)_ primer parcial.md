<!-- Source: GRUPO 3 (C1)_ primer parcial.pdf -->

<!-- Page 1 -->

21/10/21 17:46                                                  GRUPO 3 (C1): Revisión del intento




   Área personal / Mis cursos / Análisis Numérico para Ingeniería / Evaluaciones 2do. Cuatrimestre 2021 / GRUPO 3 (C1)


        Comenzado el lunes, 27 de septiembre de 2021, 15:14
                 Estado Finalizado
         Finalizado en lunes, 27 de septiembre de 2021, 16:14
              Tiempo 59 minutos 58 segundos
            empleado
           Calificación 20,00 de 30,00 (67%)




campus.fi.mdp.edu.ar/mod/quiz/review.php?attempt=95254&cmid=40574                                                        1/5

---

<!-- Page 2 -->

21/10/21 17:46                                                            GRUPO 3 (C1): Revisión del intento

   Pregunta 1

   Finalizado

   Puntúa 7,00 sobre 12,00




         1. Escriba un programa FORTRAN que permita calcular n valores de la función x.e(x/2)-sen(3.x) desde un valor inicial x0 hasta un valor
            final xf, los grabe en un archivo y los grafique por medio de gnuplot. Transcriba el código.
         2. Explique con sus propias palabras qué hace cada línea del código.

     Obtendrá puntaje extra si utiliza función FORTRAN y escribe el script de gnuplot

     PROGRAM parcial


     IMPLICIT NONE


     INTEGER Max_iter


     REAL(8) x, y
     x=0 !valor inicial de x0

     Max_iter=10 ! valor de mi xf


         OPEN(Unit=10,File='resultados.txt',Status='Replace') !abro archivo para guardar los datos

         do while (x<Max_iter)
          x=x+0.5

          y=x*exp(x/2)-sin(3*x) !funcion y(x)
            WRITE (*, '(2F15.2)') x, y !escribe en pantalla los resultados x y(x)
            WRITE (10, '(2F15.2)') x, y !escribe en archivo resultados.txt los resultados x y(x)

         END DO
         Close(10)


         CALL SYSTEM(" C:\gnuplot\bin\gnuplot.exe -persist script.p ")
     END PROGRAM

     script.p
     set autoscale                   # Escala los ejes automáticamente
     unset log                      # Quita la escala logarítmica (si la hubiera)

     unset label                    # Quita los títulos anteriores
     set xtic auto                  # Establece automáticamente las divisiones del eje x

     set ytic auto                  # Establece automáticamente las divisiones del eje y
     set grid
     set xlabel "x"                 # establece nombre a eje x

     set ylabel "y"                 # establece nombre a eje y
     set xrange [0:10]              #establece el rango que aparece en pantalla x0=0 y xf=10


     set title "Solución "
     plot "resultados.txt" using 1:2 title 'y=x.e^(x/2)-sen(3.x)' with lines




     Comentario:
     Resuelve correctamente pero no utiliza función FORTRAN, ni le permite al usuario ingresar parámetros y fija el valor de h en lugar da cantidad
     de puntos (n). Guarda en archivo y grafica con script. La explicación de lo que hace cada línea de código es muy pobre o inexistente.




campus.fi.mdp.edu.ar/mod/quiz/review.php?attempt=95254&cmid=40574                                                                                     2/5

---

<!-- Page 3 -->

21/10/21 17:46                                                         GRUPO 3 (C1): Revisión del intento

   Pregunta 2

   Finalizado

   Puntúa 8,00 sobre 8,00




     Dada la representación del número 1 10010010 10111010010110000000000 en formato IEEE-754 de 32 bits, calcule paso a paso y exprese
     en decimal los valores de signo, mantisa y exponente y finalmente calcule su valor decimal.

     Nota: Escriba a continuación todos los resultados parciales para llegar al resultado final



     signo=1

     (-1)^signo=-1
     mantisa:1.1011101001011 (lo corto porque son las cifras significativas)
     1*2^0+1*2^-1+0*2^-2+1*2^-3+1*2^-4+1*2^-5+0*2^-6+1*2^-7+0*2^-8+0*2^-9+1*2^-10+0*2^-11+1*2^-12+1*2^-13= 1.7279

     exponente: (10010010)2 = 146
     1*2^7+0*2^6+0*2^5+1*2^4+0*2^3+0*2^2+1*2^1+0*2^0=146

     (-1)^signo x (1.mantisa)2 x 2^(exp-127) =
     (-1) x 1.7279 x 2^(19)=
     -905917.2352




     Comentario:



   Pregunta 3

   Finalizado

   Puntúa 5,00 sobre 5,00




     Con respecto a la Representación de Números Reales en Computadora

          a.    Es discontínua y equiespaciada

          b. No es posible representar en forma exacta el valor 2(-0.5)
          c.    El valor binario 0.0000000000011001011011100110100101 se puede representar en forma exacta en una variable REAL(4) o sea
                (32 bits).
          d. Es posible representar en un REAL(4) cualquier valor positivo siempre que se encuentre entre 1.1754944E-38 y 3.4028235E38

          e.    Si la representación de un número en base 10 posee una cantidad finita de dígitos, su representación en el formato IEEE-754
                siempre será exacta.




     Respuesta correcta

     Las respuestas correctas son: No es posible representar en forma exacta el valor 2(-0.5), El valor binario
     0.0000000000011001011011100110100101 se puede representar en forma exacta en una variable REAL(4) o sea (32 bits).




campus.fi.mdp.edu.ar/mod/quiz/review.php?attempt=95254&cmid=40574                                                                             3/5

---

<!-- Page 4 -->

21/10/21 17:46                                                        GRUPO 3 (C1): Revisión del intento

   Pregunta 4

   Finalizado

   Puntúa 0,00 sobre 5,00




     Los errores numéricos tienden a incrementarse :

          a.    Si el numerador de un cociente es un número muy pequeño.

          b. Si la derivada de la función en el entorno de aplicación es muy grande.

          c.    Al calcular una potencia de gran magnitud.

          d. Al calcular el logaritmo de una valor menor que 1.

          e.    Al multiplicar por un valor muy grande.

          f.    Al dividir por un valor muy grande.

          g. Al sustraer dos valores casi iguales.

          h. Al sustraer un valor por otro mucho mayor.




     Respuesta incorrecta.
     Las respuestas correctas son:
     Si la derivada de la función en el entorno de aplicación es muy grande.,
     Al calcular una potencia de gran magnitud.,

     Al multiplicar por un valor muy grande.,
     Al sustraer dos valores casi iguales.




      ◄ Ejercicios Resueltos y otros recursos

      Ir a...

                                                                                                           GRUPO 3 (C2) ►




campus.fi.mdp.edu.ar/mod/quiz/review.php?attempt=95254&cmid=40574                                                           4/5

---

<!-- Page 5 -->

21/10/21 17:46                                                       GRUPO 3 (C1): Revisión del intento




                                             Facultad de Ingeniería - Universidad Nacional de Mar del Plata


                                                                        INFO

                                                                Facultad de Ingeniería
                                                       Universidad Nacional de Mar del Plata


                                                                 CONTÁCTANOS

                                                               Phone : (0223) 481-6600


                                                         Copyright © 2021 - DIFI - FI - UNMdP
Resumen de retención de datos
Descargar la app para dispositivos móviles




campus.fi.mdp.edu.ar/mod/quiz/review.php?attempt=95254&cmid=40574                                             5/5
