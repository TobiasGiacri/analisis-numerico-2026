<!-- Source: primer parcial 2.pdf -->

<!-- Page 1 -->

GRUPO 3 (C2): Revisión del intento                                                        http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...




         Área personal / Mis cursos / Análisis Numérico para Ingeniería / 1er. Parcial 2do. Cuatrimestre 2020 / GRUPO 3 (C2)




               Comenzado el        jueves, 22 de octubre de 2020, 15:43
                        Estado     Finalizado
                 Finalizado en     jueves, 22 de octubre de 2020, 16:43
           Tiempo empleado         1 hora
                   Calificación    24,66 de 35,00 (70%)


          Pregunta 1

          Finalizado

          Puntúa 3,33 sobre 5,00




            Suponga que está resolviendo numéricamente un sistema de ecuaciones diferenciales ordinarias.
            Responda brevemente qué haría si le sucede lo siguiente :
                1. La solución por Runge-Kutta de 4to. orden comienza a crecer de una manera descontrolada.
                2. En el método de Runge-Kutta-Fehlberg desea controlar que el error de una de las variables se mantenga debajo de una
                   tolerancia.
                3. Al utilizar el método de Runge-Kutta-Fehlberg desea obtener la solución en un punto exacto.

            1. Si la solución de RK4 comienza a crecer de forma descontrolada se debe al fenómeno llamado "inestabilidad". Esto se debe a que
            la acumulación del error local a medida que la solución se aleja del valor inicial. Lo que haría para resolver esta situación seria re-
            calcular la solución para h de menor valor con el fin de que el error local se acumule de manera mas lenta en el intervalo en el que
            quiero calcular la solución



            2. Aprovechando que este método posee formula propia para el error, la usaría y con ello calcularía el nuevo h, el cual seria a partir
            de la estrategia 2: h = hactua* l tol/ERROR | ^ alfa donde

            alfa= 0.2 si tol>ERROR
            alfa= 0.22 en caso contrario

            tol a su vez seria la tolerancia al error
            Ese nuevo h seria utilizado en la próxima iteración del programa, y evaluado nuevamente para continuar con su refinamiento


            3. Para calcular la solución en un punto exacto primero ejecutaría el programa con un h de algún divisor del numero o que al
            multiplicar mi h por algún x, resulte en donde deseo calcular la solución (por ejemplo, si quisiera saber la solución en 10 comenzando
            desde el 0, comenzaría con un h=1 o 0.1), ya que de esta forma me aseguro de que va a realizar el calculo justo en ese punto
            (continuando con el ejemplo habiendo usado un h=0.1, calculara en 9.8, en 9.9 y al finalizar en 10). Si con el valor de h elegido no es
            el que mejor se acopla al problema (debido a la naturaleza del problema en si), lo reduciría pero siempre procurando que pueda
            calcular el valor exacto en mi punto de interés (es decir que si quisiera calcularlo en 10, utilizaría 0.05, 0.02, 0.01, y así, pero siempre
            procurando que pueda llegar al numero de interés)



            Comentario:
                1. Correcto.
                2. No es correcto.
                3. Correcto.




1 of 8                                                                                                                                    1/15/21, 12:31 PM

---

<!-- Page 2 -->

GRUPO 3 (C2): Revisión del intento                                                        http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...

         Pregunta 2

         Parcialmente correcta

         Puntúa 3,33 sobre 5,00




           Con respecto a la resolución de EDO-Problemas de Valor Inicial

           Seleccione una o más de una:
                a.
               El método de Runge-Kutta de cuarto orden calcula cada nuevo valor de la función desconocida, en base a un promedio pesado de las
               derivadas de dicha función. 

                b.


               Es posible obtener el mismo resultado en la misma cantidad de pasos con todos los métodos, en ciertas circunstancias particulares.

                c.
               Los valores k1, k2, k3 y k4 correspondiente a una EDO-PVI de orden tres, son escalares. 

                d.
               La estrategia de paso 1 no es aplicable al utilizar el método de Runge-Kutta-Felhberg.

                e.
               Los métodos de Euler Modificado y Euler Mejorado tienen el mismo orden de error. 




           Respuesta parcialmente correcta.

           Ha seleccionado demasiadas opciones.




2 of 8                                                                                                                                   1/15/21, 12:31 PM

---

<!-- Page 3 -->

GRUPO 3 (C2): Revisión del intento                                                     http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...

         Pregunta 3

         Finalizado

         Puntúa 8,00 sobre 15,00




           El siguiente sistema de ecuaciones modela la cinética de una reacción química en serie del tipo                      :




           Donde las constantes de reacción son k1= 0.03 min-1 y k2= 0.06 min-1.

           Inicialmente el reactor contiene: Ca(0)=1.8, Cb(0)=0.02 y Cc(0)=0. El tiempo de simulación se corresponde al momento en que el
           reactivo A desapare casi totalmente.

           Elija un método de resolución y un paso h adecuado al mismo. Justifique su elección.
                1. Escriba el código FORTRAN que describa el modelo planteado.
                2. Calcule el momento en que se obtiene la máxima concentración del reactivo B. Transcriba también los valores de tiempo y
                   concentración anterior y posterior al mismo.
                3. Grafique las curvas de concentración y agréguelas al informe.
                4. ¿Qué porcentaje del producto C se ha obtenido en el máximo de B ?




           Utilizo el método Runge - Kutta de cuarto orden ya que es el método mas preciso, en relación a los recursos computacionales que
           requiere. Al correr el programa varias veces decidí que mi limite superior seria 150, por lo cual arranco con un h de 0.5 pero con
           estrategia 1 de ajuste de paso. Al finalizar el programa, termino con un h igual al inicial, por lo cual fue una buena eleccion de paso


           1)
           Module primas


           Implicit none

           INTEGER, PARAMETER :: CantEc = 3


           Contains

           Function v_prima(v)
             Real(8), Dimension (0:CantEc) :: v_prima, v


                v_prima(0)=1.0 !Le asignamos la derivada de x, la cual es siempre 1 (REAL)
                !Recordar que x=v(0), y=v(1)
                v_prima(1)= -0.03*v(1)
                v_prima(2)= 0.03*v(1)-0.06*v(2)
                v_prima(3)= 0.06*v(2)


           End function


           End module



           PROGRAM EDOs


           Use primas


           IMPLICIT NONE

           Real(8), Dimension (0:CantEc) :: v,E=0.
           Real(8):: h, Ls,tol
           Logical lastIteration
           Integer:: iter=0
           !>>>Paremetros<<<!
3 of 8                                                                                                                                1/15/21, 12:31 PM

---

<!-- Page 4 -->

GRUPO 3 (C2): Revisión del intento                                            http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...

           !Salto/Paso
            h=0.5


           !Limite Superior
            Ls=150.


           !Tolerancia
            tol=.001


           !Valores Iniciales!
            v(0)=0.0 !Limite inferior
            v(1)=1.8
            v(2)=0.02
            v(3)=0.0


         !>>>>>>><<<<<<<<!
         lastIteration = .false.
         Open(2, file='Datos.dat', status='replace')
         Do while ((v(0) < Ls) .or. (lastIteration .eqv. .false.))
            iter=iter+1
            write(*,'(a11 i6)') "Iteracion: ",iter

            if(v(0) >= Ls) then
              lastIteration = .true.
            end if


            Call Escribe(1,v) !Escribe en la pantalla
            Call Escribe(2,v) !Escribe en el archivo


            Call Nuevo_h(v,h,tol)
            Call RK4 (v,h)
           Write(*,*) "{----------------------<<>>-----------------------}"
         END DO


         Subroutine RK4(v,h)
         Real(8), Dimension (0:CantEc) :: v, k1, k2, k3, k4
         Real(8) h


         k1 = h*v_prima(v)

         k2 = h*v_prima(v+k1/2.0)


         k3 = h*v_prima(v+k2/2.0)

         k4 = h*v_prima(v+k3)

         v = v + (k1+2.0*k2+2.0*k3+k4)/6.0


         End Subroutine RK4



         SUBROUTINE Nuevo_h (v, h, tol)

         !Variables
         REAL(8), INTENT(INOUT) :: h
         REAL(8), INTENT(IN) :: tol
         REAL(8), DIMENSION (0:CantEc) :: v, VAux1, VAux2
         REAL(8) Error
         LOGICAL h_adecuado

            !Cuerpo
            VAux1 = v
4 of 8      VAux2 = v                                                                                       1/15/21, 12:31 PM

---

<!-- Page 5 -->

GRUPO 3 (C2): Revisión del intento                                                 http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...
           h_adecuado = .false.
           DO WHILE (h_adecuado .eqv. .false.)
             CALL RK4 (VAux1, h)
             CALL RK4 (VAux2, h / 2.0) !Llamo nuevamente para obtener el mismo Y*n+1 pero ahora con 2 pasos h/2
              CALL RK4 (VAux2, h / 2.0)
              Error = (abs(VAux1(1) )- abs(VAux2(1)))
              IF (abs(Error) > tol) THEN
                   h = h / 2.0
                 ELSE
                 h_adecuado = .true.
              END IF

              VAux1 = v !Vuelvo a dejar los vectores como estaban, para una posible nueva iteración del ciclo.
              VAux2 = v
           END DO
           write(*,'(A7 F10.4)') "Error :",Error
         END SUBROUTINE Nuevo_h

         END PROGRAM


         2) El maximo de concentracion se obtiene en el minuto 22.5 con una concentracion de 0.455033876967 aprox, y el calculo anterior
         fue realizado a los 22 con 0.454831548172 y la a 23 con una concentracion de 0.455027083940


         3) https://drive.google.com/file/d/1aHOpEQ7qiHtY9CVoffbRgiCsk3cJZqYU/view?usp=sharing
         Solo pude lograr esa forma de subirlo



         4) En el momento de máximo compuesto b se ha obtenido 0.448484527995 del compuesto c



         Comentario:
           1. No se pedía todo el código, sólo el fragmento del programa que representa el modelo.
           2. Coherente con eleción del método y h.
           3. Correcto.
           4. Se pedía el porcentaje obtenido de C cuando B es máximo.




5 of 8                                                                                                                       1/15/21, 12:31 PM

---

<!-- Page 6 -->

GRUPO 3 (C2): Revisión del intento                                             http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...

         Pregunta 4

         Correcta

         Puntúa 5,00 sobre 5,00




           Marque los fragmentos de código que implementan correctamente los métodos

           Seleccione una o más de una:
                a. SUBROUTINE EulerModificado(v, h, n )
               REAL(8), DIMENSION(0:n) :: vp, v
               INTEGER n
               REAL(8) h
                    vp = v_prima(v)
                    v = v + h*v_prima(v+vp*h/2)
               END SUBROUTINE

                b. SUBROUTINE EulerMejorado(v, h, n )
               REAL(8), DIMENSION(0:n) :: vp, v
               INTEGER n
               REAL(8) h
                    vp = v_prima(v)
                    v = v + h*v_prima(v+vp*h/2)
               END SUBROUTINE 

                c. SUBROUTINE EulerMejorado(v, h, n )
               REAL(8), DIMENSION(0:n) :: vp, v
               INTEGER n
               REAL(8) h
                    vp = v_prima(v)
                    v = v + h*(vp + v_prima(v + h*vp))/2.0
               END SUBROUTINE

                d. SUBROUTINE EulerModificado(v, h, n )
               REAL(8), DIMENSION(0:n) :: vp, v
               INTEGER n
               REAL(8) h
                    vp = v_prima(v)
                    v = v + h*(vp + v_prima(v + h*vp))/2.0
               END SUBROUTINE


               

                e. SUBROUTINE EulerModificado(v, h, n )
               REAL(8), DIMENSION(0:n) :: v
               INTEGER n
               REAL(8) h
                    v = v + h*(v_prima(v) + v_prima(v + h*v_prima(v)))/2.0
               END SUBROUTINE 




           Respuesta correcta




6 of 8                                                                                                       1/15/21, 12:31 PM

---

<!-- Page 7 -->

GRUPO 3 (C2): Revisión del intento                                                         http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...

         Pregunta 5

         Correcta

         Puntúa 5,00 sobre 5,00




           La ecuación A se transforma en B

           Seleccione una o más de una:
                a. El sistema de ecuaciones




                                                    Facultad de Ingeniería - Universidad Nacional de Mar del Plata

               se transforma en
                                                                                 INFO
               y'1 = v1                                                  Facultad de Ingeniería
                                                                  Universidad Nacional de Mar del Plata
               v'1 = (F1(t) - B1.v1 + B1.v2 - k1.y1 + k2.y2)/M1


                                                                          CONTÁCTANOS
               y'2 = v2
                                                                        Phone : (0223) 481-6600

               v'2 =(B1.v1 + k1.y1 - B1.v2 - k1.y2 - k2.y2)/M2 

   Resumen deb.retención de
   Descargar laElapp
                  sistema
                      para de
                           disecuaciones




               se transforma en


               y'1 = v1


               v'1 = (B1.v1 + k1.y1 - B1.v2 - k1.y2 - k2.y2)/M1



               y'2 = v2


               v'2 =(F1(t) - B1.v1 + B1.v2 - k1.y1 + k2.y2)/M2

                c.
               La ecuación




               se transforma en


               i' = q


               q'= E(t)/L - (R/L).i - q / (L.C)

                d.
               La ecuación




               se transforma en


               p' = i
               i'= E(t)/L - (R/L).i - p / (L.C) 
7 of 8                                                                                                                   1/15/21, 12:31 PM

---

<!-- Page 8 -->

GRUPO 3 (C2): Revisión del intento   http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...




         Respuesta
         correcta




         GRUPO
          3 (C1)

         Ir a...

GRUPO




8 of 8                                                             1/15/21, 12:31 PM
