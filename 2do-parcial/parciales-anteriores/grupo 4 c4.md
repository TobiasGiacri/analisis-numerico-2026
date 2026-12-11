<!-- Source: grupo 4 c4.pdf -->

<!-- Page 1 -->

Área personal / Mis cursos / Análisis Numérico para Ingeniería / 1er. Cuatrimestre 2021 / GRUPO 4 (C4)




     Comenzado el lunes, 21 de junio de 2021, 15:48
            Estado    Finalizado
      Finalizado en   lunes, 21 de junio de 2021, 16:42
           Tiempo     53 minutos 35 segundos
         empleado

---

<!-- Page 2 -->

Pregunta 1    Se posee una barra de 1 m de longitud, la cual se encuentra inicialmente a una temperatura de 850°C. Considere
Finalizado    que la ecuación diferencial que modela la difusión de la temperatura para el hierro es:
Puntúa como
20,00




              a) Plantee una ecuación de discretización de la ecuación a derivadas parciales y obtenga un valor de Δx adecuado,
              considerando Δt=30 s. Indique el método utilizado, el valor de r y el valor de Δx. NO es necesario que transcriba
              el desarrollo para obtener dichos valores.

               b) La temperatura del borde izquierdo se reduce repentinamente y se fija en -25°C en t= 0 s, pero la
              temperatura del extremo derecho se mantiene en 850 °C. Determinar el tiempo para el cual el nodo que se
              encuentra a 0.35 m de la superficie de -25°C adquiere una temperatura menor a 500°C. Indicar el método elegido.

              c) La temperatura del borde izquierdo se reduce siguiendo la ecuación: Tiz=850./exp(t/100.)          (t: tiempo en
              segundos). La temperatura del extremo derecho se mantiene en 850°C. Determinar el tiempo para el cual el
              nodo que se encuentra a 0.35 m de la superficie izquierda adquiere una temperatura menor a 500°C. Indicar el
              método elegido.




              A)
              Utilizo el Metodo explicito, este metodo depende de los valores anteriores y es un metodo mas simple, para
              poder discretizar la ecuación diferencial se utiliza el método de diferencias finitas (reemplazo las derivadas
              parciales por aproximaciones finitas)
              La letra i indica la variable temporal (t) y la letra j indica la variable espacial (x)

              DU/Dt= T (i, j+1) - T(i,j) /Dt
              D^2U/dx^2 = T(i-1,j) - 2T(i,j) + T (i+1,j) / dx^2
              Reemplazo en la ecuacion de derivadas parciales y sabiendo que r es igual a:
              r=k.dt/c.p.dx^2

              nos queda:
              U(i,j)=r*(U(i-1,j+1)+U(i-1,j-1))+(1.-2.*r)*(U(i-1,j))

              notar que si r toma un valor de 0.5 la ecuación se simplifica quedando de la siguiente manera
              U(i,j)=0.5*(U(i-1,j+1)+U(i-1,j-1))

              para que r tome un valor de 0.5 en este caso, el dx tendra que tomar el valor de 0.036m




              B) Para este caso use el metodo explicito tomando un dt=30s y un dx=0.05m dando un r=0.2734, y como r<0.5
              no hay problemas de inestabilidad con este metodo.

              Con estas condiciones planteadas el tiempo que tarda el nodo a 0.35m en llegar a una temperatura menor que
              500ºC es de t=3780s y la temperatura fue de T=499.9ºC



              C) para las condiciones planteadas en este caso tome los mismo valores de dx=0.05, r=0.2734 y dt=30s, sigo
              usando el metodo explicito ya que no hay problemas de inestabilidad
              con estas nuevas condiciones de contorno el nodo a 0.35m de la superficie izquierda llega a una temperatura
              menor a 500ºC en un tiempo t=4110s y la temperatura fue T=499.12



              Comentario:
              a) El análisis es correcto.

              b y c) correctos.

---

<!-- Page 3 -->

Pregunta 2
                 Para un problema hiperbólico tipo
Finalizado

Puntúa como
                 selecciona la/las opciones correctas:
7,00


                 Seleccione una o más de una:
                                      a.    Es conveniente usar Gauss Seidel para minimizar el error por la resolución del sistema lineal.
                             
                                     b. La primera iteración es igual a los valores iniciales.                                 Depende de la
                                                                                                                               velocidad inicial.

                                      c.    dt y dx no estan relacionados.
                                 
                                     d. Se puede aplicar una discretización explícita de la ecuación excepto para la         No hay dos tipos de
                                           primera iteración.                                                                discretización.

                                    e.    La discretización de la ecuación tiene en cuenta valores de dos intervalos de tiempo atrás.         Correcto.




                 Respuesta parcialmente correcta.
                 Ha seleccionado demasiadas opciones.



Pregunta 3       De las siguientes afirmaciones seleccione las VERDADERAS
Finalizado

Puntúa como      Seleccione una o más de una:
8,00
                                      a.    Los problemas elípticos tienen como condición que dx y dy sean iguales.

                                      b. Una ecuación parabólica se puede resolver de forma implícita o explicita dependiendo de sus valores
                                            iniciales de los nodos.

                                      c.    Una ecuación parabólica se puede resolver de forma implícita o explicita dependiendo de sus condiciones
                                            físicas y geometría.

                                     d. Una ecuación parabólica se puede resolver de forma implícita o explicita en cualquier caso.

                                      e.    Una ecuación hiperbólica es siempre unidimensional.

                                     f.    Una ecuación hiperbólica puede ser bidimensional o tridimensional.

                                     g. La discretización de derivadas puede hacerse en cualquier ecuación diferencial.

                                      h. La discretización de derivadas se utiliza en el caso de las derivadas parciales unicamente.



                 Respuesta correcta




                                                                   Ir a...
    ◄ GRUPO 4 (C3)                                                                                                                  GRUPO 4 (C5) ►
                                                                    IR

                                                                                                                                                          
