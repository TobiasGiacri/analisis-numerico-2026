<!-- Source: primer parcial 1.pdf -->

<!-- Page 1 -->

GRUPO 3 (C1): Revisión del intento                                         http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...




         Área personal / Mis cursos / Análisis Numérico para Ingeniería / 1er. Parcial 2do. Cuatrimestre 2020 / GRUPO 3 (C1)




              Comenzado el     martes, 20 de octubre de 2020, 19:31
                     Estado    Finalizado
               Finalizado en   martes, 20 de octubre de 2020, 20:09
          Tiempo empleado      38 minutos 30 segundos
                Calificación   29,00 de 30,00 (97%)




1 of 9                                                                                                             1/15/21, 12:29 PM

---

<!-- Page 2 -->

GRUPO 3 (C1): Revisión del intento                                                   http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...

         Pregunta 1

         Finalizado

         Puntúa 10,00 sobre 10,00




           Escriba un programa que permita calcular n valores de la expresión x2*sin(x) desde un valor inicial x0 hasta un valor final xf, los
           grabe en un archivo y los grafique por medio de gnuplot.
           Obtendrá un puntaje extra :
           Si escribe la función en un módulo.

           Si escribe el script de gnuplot


           Programa principal:


           program primer_parcial
             use funciones
              implicit none
              integer n, i
              real x1, x2
              real, dimension( : , : ), allocatable :: v


              open(UNIT=2, FILE='dato.dat');
              write(*,*) "Ingrese el valor inicial de su interevalo"
              read *, x1
              write(*,*) "Ingrese el valor final de su interevalo"
              read *, x2
              write(*,*) "Ingrese la cantidad de divisiones de su interevalo"
              read *, n
              allocate(v(0:n-1, 1:2))
              v=CalculaValores(v, n, x1, x2)
              do i=0, n-1
                 write(2, '(2F15.5)') v(i,1), v(i,2)
              end do
              close(2)
              deallocate(v)
              call system(" gnuplot -persist 'prueba.p' ")

           end program



           Modulo:



           MODULE funciones

           implicit none

           contains


           function CalculaValores(v, n, x1, x2)
             real, dimension(0:n-1,1:2) :: CalculaValores, v
              integer n, i
              real x1, x2, x, h


              h=(x2-x1)/n
              do i=0, n-1
                 x=x1+i*h
                 v(i, 1)=x
                 v(i, 2)=x**2*sin(x)
              end do
              CalculaValores=v


           end function

2 of 9                                                                                                                             1/15/21, 12:29 PM

---

<!-- Page 3 -->

GRUPO 3 (C1): Revisión del intento                                                          http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...

           end MODULE


           Script:



           set autoscale # escala los ejes automaticamente
           unset log # quita la escala logaritmica
           unset label # quita los titulos anteriores
           set xtic auto # establece las divisiones del eje x
           set ytic auto # establece las divisiones del eje y
           set title "Grafico de Funcion"
           set xlabel "x"
           set ylabel "f(x)"
           plot "dato.dat" using 1:2 title 'Y1' with lines



           Comentario:
           No era necesario usar arreglo para guardar el calculo de la función, ya que invierte espacio de almacenamiento en guardar variables
           que calcula e imprime en un archivo. Igualmente, la resolución es correcta ya que calcula todo lo pedido utilizando las variables
           dadas.




         Pregunta 2

         Correcta

         Puntúa 5,00 sobre 5,00




           El Error de Truncamiento es :

           Seleccione una o más de una:
                a. Consiste en la diferencia entre un nro. x y otro en el que se reemplazaron por cero a todos dígitos a la derecha del dígito
               correspondiente a 10-d 

                b. Generalmente no tiene diferencia con respecto al Error de Redondeo

                c. Generalmente mayor que el Error de Redondeo 

                d. Generalmente menor o igual que el Error de Redondeo

                e. Consiste en truncar el valor x + 0.5 *10-d




           Respuesta correcta




         Pregunta 3

         Parcialmente correcta

         Puntúa 4,00 sobre 5,00




           Dada la representación del número 1 10000011 10110110011110111011001 en formato IEEE-754 de 32 bits, exprese su valor en
           formato decimal (base 10).




           Respuesta: -27,4051990509                                     




           Comentario:
           No es necesario informar tantos decimales.



3 of 9                                                                                                                                           1/15/21, 12:29 PM

---

<!-- Page 4 -->

GRUPO 3 (C1): Revisión del intento                                                          http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...

         Pregunta 4

         Correcta

         Puntúa 5,00 sobre 5,00




           Un valor NaN

           Seleccione una o más de una:
                a. Es el resultado de una operación aritmética de un número válido con un valor NaN 

                b. Es el resultado de una división 0/0 

                c. Se puede representar como 0 11111111 10000100000000000000000 

                d. Es el resultado de una división ∞/∞ 

                e.
               Es un número que tiene infinitas cifras binarias y por ello no puede ser representado de forma finita




           Respuesta correcta




                                                 Facultad de Ingeniería - Universidad Nacional de Mar del Plata


                                                                                INFO
                                                                      Facultad de Ingeniería
                                                             Universidad Nacional de Mar del Plata


                                                                        CONTÁCTANOS
                                                                     Phone : (0223) 481-6600




   Resumen de retención de
   Descargar la app para dis




4 of 9                                                                                                                    1/15/21, 12:29 PM

---

<!-- Page 5 -->

GRUPO 3 (C1): Revisión del intento   http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...
         Pregunta
         5
         Finalizado

         Puntúa
         5,00
         sobre
         5,00




             Explique
             con
             sus
             palabras
             que
             hace
             cada
             línea
             del
             siguiente
             fragmento
             de
             código
             y
             que
             se
             obtiene
             como
             resultado
             en
             la
             variable
             nv:

             INTEGER
             i,n

             REAL(8)
             nv,
             v(0:n)
             nv=0

             DO
             i=0,
             n




             READ
             (2,
             '(F15.8)')
             v(i)


             IF
             (ABS(v(i)).GT.nv)
             nv=ABS(v(i))

             END
             DO

             En
             la
             linea

             define
             dos
             variables
             (i
5 of 9                                                             1/15/21, 12:29 PM

---

<!-- Page 6 -->

GRUPO 3 (C1): Revisión del intento   http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...
         y
         n)
         como
         variables
         enteras
         En
         la
         2
         define
         un
         vector
         real
         que
         cada
         elemento
         ocupara
         8
         bytes
         y
         los
         indices
         de
         dicho
         vector
         irán
         de
         0
         hasta
         n,
         y
         un
         numero
         real
         que
         tambien
         ocupara
         8
         bytes

         En
         la
         linea
         3
         le
         asigna
         0
         a
         nv
         En
         la
         linea
         4
         comienza
         un
         ciclo
         desde
         0
         hasta
         n
         con
         pasos
         de
         a

6 of 9                                                             1/15/21, 12:29 PM

---

<!-- Page 7 -->

GRUPO 3 (C1): Revisión del intento   http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...
         En
         la
         linea
         5
         lee
         desde
         la
         unidad
         2
         un
         valor
         en
         formato
         float
         de

         espacios
         de
         los
         cuales
         8
         son
         decimales
         y
         lo
         almacena
         en
         el
         vector

         En
         la
         linea
         6,
         plantea
         la
         estructura
         de
         control
         if
         la
         cual
         le
         asignara
         a
         nv
         el
         valor
         absoluto
         del
         elemento
         en
         el
         que
         se
         encuentra
         parado
         el
         ciclo
         del
         vector,
         solamente
         si
         el
         valor
7 of 9                                                             1/15/21, 12:29 PM

---

<!-- Page 8 -->

GRUPO 3 (C1): Revisión del intento   http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...
         absoluto
         de
         este
         elemento
         es
         mayor
         que
         nv
         En
         la
         linea
         7
         cierra
         el
         ciclo
         do



         Una
         vez
         finalizado
         el
         programa,
         nv
         tendrá
         almacenado
         la
         norma
         M
         del
         vector




         Comentario:

         Líneas:


         correcto
         2-
         correcto,
         v
         es
         un
         arreglo
         estático
         3-
         correcto
         4-
         correcto
         5-
         correcto

         6-
         correcto
         7-
         correcto

         Exacto!
         nv
         almacena
         la
         norma
         del
8 of 9                                                             1/15/21, 12:29 PM

---

<!-- Page 9 -->

GRUPO 3 (C1): Revisión del intento   http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...
         vector!




         Cursada 2do.
         Cuatrimestre



         Ir a...

GRUPO




9 of 9                                                             1/15/21, 12:29 PM
