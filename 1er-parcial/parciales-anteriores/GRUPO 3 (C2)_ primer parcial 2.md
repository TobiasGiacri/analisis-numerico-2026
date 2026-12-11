<!-- Source: GRUPO 3 (C2)_ primer parcial 2.pdf -->

<!-- Page 1 -->

21/10/21 17:50                                                      GRUPO 3 (C2): Revisión del intento




   Área personal / Mis cursos / Análisis Numérico para Ingeniería / Evaluaciones 2do. Cuatrimestre 2021 / GRUPO 3 (C2)


        Comenzado el miércoles, 29 de septiembre de 2021, 15:13
                 Estado Finalizado
         Finalizado en miércoles, 29 de septiembre de 2021, 16:13
              Tiempo 59 minutos 57 segundos
            empleado
           Calificación 13,25 de 35,00 (38%)




campus.fi.mdp.edu.ar/mod/quiz/review.php?attempt=96498&cmid=40575                                                        1/6

---

<!-- Page 2 -->

21/10/21 17:50                                                         GRUPO 3 (C2): Revisión del intento

   Pregunta 1

   Finalizado

   Puntúa 12,00 sobre 20,00




     Se tiene un Reactor Flujo Pistón Ideal Isotérmico en el cual se efectúa la síntesis de un compuesto C a partir de la siguiente reacción:
     A + 2B → C ⇌ D


     Los balances de masa de cada componente llevan al siguiente sistema de ecuaciones diferenciales:
                                 2
      ∂C A       −k1 ⋅C A ⋅C B
             =
      ∂V              ν0

                                     2
      ∂C B       −2⋅(k1 ⋅C A ⋅C B )
             =
      ∂V                   ν0

                                2
      ∂C C       [(k1 ⋅C A ⋅C B )−(k2 ⋅C C )+(k3 ⋅C D )])
             =
      ∂V                                 ν0


      ∂C D       [(k2 ⋅C C )−(k3 ⋅C D )]
             =
      ∂V                    ν0




     Donde las constantes de reacción son k1= 0.75, k2= 0.15 y k3= 0.025.

     Se busca determinar el perfil de concentraciones a lo largo de un reactor de volumen 100 l (es decir que 0≤V≤100), si las condiciones de
     operación son:
        Ingresan al reactor CA(0)=1.15 y CB(0)=0.9
        Se puede suponer que no entra nada de los productos C y D en la alimentación, puesto que se van a sintetizar dentro del reactor.
        El flujo a la entrada es v0=10

           1. Escriba la función FORTRAN que representa el modelo de ecuaciones.
           2. Simule con el método de Runge-Kutta con un paso h=5. Determine cuál sería el valor más grande de h necesario para obtener un
              resultado prácticamente con la misma exactitud pero con el método de Euler. Explique cómo hizo para determinar dicho paso.
           3. Grafique con Gnuplot las curvas de concentración de A, B, C y D obtenidas al aplicar el método de Euler.
           4. Grafique con Gnuplot las curvas de concentración de A, B, C y D obtenidas al aplicar el método de Runge-Kutta.

     Nota: Adjunte los archivos siguientes archivos arrastrando y tirando en la caja correspondiente (maximice su pantalla para verla). No se
     aceptarán archivos por otro medio.

        Código .f90 utilizado para representar el modelo.
        Archivos con los resultados obtenidos en el inciso 2.
        Gráficos con gnuplot solicitados en los puntos 3 y 4.




     1) Función v prima:
     FUNCTION vp(v)

     REAL(8), DIMENSION (0:n) :: v,vp
     real(8), parameter:: k1=0.75, k2=0.15, k3=0.025, v0=10


     vp(0)=1.
     vp(1)=-(k1*v(1)*v(2)**2)/v0

     vp(2)=-2*(k1*v(1)*v(2)**2)/v0
     vp(3)=((k1*v(1)*v(2)**2)-(k2*v(3))+(k3*v(4)))/v0
     vp(4)=((k2*v(3))-(k3*v(4)))/v0


     END FUNCTION


     2) el paso h se debe achicar para mejorar la funcion, utilizo un paso de h=1




campus.fi.mdp.edu.ar/mod/quiz/review.php?attempt=96498&cmid=40575                                                                               2/6

---

<!-- Page 3 -->

21/10/21 17:50                                                        GRUPO 3 (C2): Revisión del intento




          runge-kutta.jpeg

          datos-R-K.dat
          EulerSimple.txt

          euler simple.jpeg



     Comentario:
     No explica cómo obtiene el valor de h utilizado.




   Pregunta 2

   Finalizado

   Puntúa 0,42 sobre 5,00




     Con respecto a la resolución de EDO-Problemas de Valor Inicial

     Seleccione una o más de una:
          a.
                Para una EDO-PVI, en circunstancias particulares, podría obtener el mismo resultado y la misma cantidad de pasos con todos los
                métodos.

          b.
                Los métodos de Euler Modificado y Euler Mejorado tienen el mismo orden de error.

          c.    Los métodos numéricos utilizados se basan en que la derivada se modifica en un tramo del intervalo.

          d. La mejora en la precisión de los métodos para EDO-PVI se debe a la utilización del promedio pesado de más derivadas en diferentes
             puntos del intervalo.

          e.    La estrategia de paso 1 no se puede aplicar al resolver con el método de Runge-Kutta-Felhberg.



          f.    El método de Runge-Kutta de 4to orden tiene un error local de cuarto orden.

          g. El método de Euler Mejorado calcula el valor aproximado de la función en (xk + 1) utilizando Euler Simple.




     Respuesta parcialmente correcta.
     Ha seleccionado correctamente 1.
     Las respuestas correctas son:

     Para una EDO-PVI, en circunstancias particulares, podría obtener el mismo resultado y la misma cantidad de pasos con todos los métodos.,
     Los métodos de Euler Modificado y Euler Mejorado tienen el mismo orden de error.,
     La mejora en la precisión de los métodos para EDO-PVI se debe a la utilización del promedio pesado de más derivadas en diferentes puntos
     del intervalo.




campus.fi.mdp.edu.ar/mod/quiz/review.php?attempt=96498&cmid=40575                                                                                3/6

---

<!-- Page 4 -->

21/10/21 17:50                                                         GRUPO 3 (C2): Revisión del intento

   Pregunta 3

   Finalizado

   Puntúa 0,00 sobre 5,00




     Marque los fragmentos de código que implementan correctamente los métodos

          a.    SUBROUTINE EulerModificado(v, h, n )
                REAL(8), DIMENSION(0:n) :: vp, v
                INTEGER n
                REAL(8) h
                   vp = v_prima(v)
                   v = v + h*v_prima(v+vp*h/2)
                END SUBROUTINE



          b.
                SUBROUTINE EulerMejorado(v, h, n )
                REAL(8), DIMENSION(0:n) :: vp, v
                INTEGER n
                REAL(8) h
                   vp = v_prima(v)
                   v = v + h*(vp + v_prima(v + h*vp))/2.0
                END SUBROUTINE



          c.
                SUBROUTINE Euler(v, h, n )
                REAL(8), DIMENSION(0:n) :: vp, v
                INTEGER n
                REAL(8) h
                   v = v + h*v_prima(v)
                END SUBROUTINE

          d.
                SUBROUTINE EulerModificado(v, h, n )
                REAL(8), DIMENSION(0:n) :: v
                INTEGER n
                REAL(8) h
                   v = v + h*(v_prima(v) + v_prima(v + h*v_prima(v)))/2.0
                END SUBROUTINE



          e.
                SUBROUTINE EulerMejorado(v, h, n )
                REAL(8), DIMENSION(0:n) :: vp, v
                INTEGER n
                REAL(8) h
                   vp = v_prima(v)
                   v = v + h*v_prima(v+vp*h/2)
                END SUBROUTINE




     Respuesta incorrecta.
     Las respuestas correctas son:

     SUBROUTINE Euler(v, h, n )
     REAL(8), DIMENSION(0:n) :: vp, v
     INTEGER n
     REAL(8) h
        v = v + h*v_prima(v)
     END SUBROUTINE
     ,

     SUBROUTINE EulerModificado(v, h, n )
     REAL(8), DIMENSION(0:n) :: v
     INTEGER n

campus.fi.mdp.edu.ar/mod/quiz/review.php?attempt=96498&cmid=40575                                           4/6

---

<!-- Page 5 -->

21/10/21 17:50                                                            GRUPO 3 (C2): Revisión del intento

     REAL(8) h
        v = v + h*(v_prima(v) + v_prima(v + h*v_prima(v)))/2.0
     END SUBROUTINE
     ,

     SUBROUTINE EulerMejorado(v, h, n )
     REAL(8), DIMENSION(0:n) :: vp, v
     INTEGER n
     REAL(8) h
        vp = v_prima(v)
        v = v + h*v_prima(v+vp*h/2)
     END SUBROUTINE




   Pregunta 4
   Finalizado

   Puntúa 0,83 sobre 5,00




     Dada la siguiente ecuación diferencial                        , se puede decir que:


             a.    Ajustando el paso es posible obtener la misma precisión independientemente del método.
             b. El resultado obtenido con el método RK4 ajustando el paso es más preciso que con método de Euler también con ajuste de paso.

             c.    Si implemento la Estrategia 1 de ajuste de paso h no puedo utilizar el método RKF.

             d. No se puede resolver por ningún método visto porque la ecuación diferencial tiene una derivada segunda.

             e.    Se puede transformar la ecuación en un sistema de ecuaciones de primer orden y resolverlo.



     Respuesta parcialmente correcta.

     Ha seleccionado correctamente 1.
     Las respuestas correctas son: Ajustando el paso es posible obtener la misma precisión independientemente del método.,
     Se puede transformar la ecuación en un sistema de ecuaciones de primer orden y resolverlo.




         ◄ GRUPO 3 (C1)

         Ir a...

                                                                                                                             GRUPO 3 (C3) ►




                                                 Facultad de Ingeniería - Universidad Nacional de Mar del Plata



campus.fi.mdp.edu.ar/mod/quiz/review.php?attempt=96498&cmid=40575                                                                              5/6

---

<!-- Page 6 -->

21/10/21 17:50                                                GRUPO 3 (C2): Revisión del intento

                                                                 INFO
                                                         Facultad de Ingeniería
                                                 Universidad Nacional de Mar del Plata


                                                          CONTÁCTANOS
                                                         Phone : (0223) 481-6600


                                                   Copyright © 2021 - DIFI - FI - UNMdP
Resumen de retención de datos
Descargar la app para dispositivos móviles




campus.fi.mdp.edu.ar/mod/quiz/review.php?attempt=96498&cmid=40575                                  6/6
