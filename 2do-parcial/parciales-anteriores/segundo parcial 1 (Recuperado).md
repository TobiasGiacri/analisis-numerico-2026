<!-- Source: segundo parcial 1 (Recuperado).pdf -->

<!-- Page 1 -->

GRUPO 3 (C4): Revisión del intento                                         http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...




         Área personal / Mis cursos / Análisis Numérico para Ingeniería / 1er. Parcial 2do. Cuatrimestre 2020 / GRUPO 3 (C4)




              Comenzado el     lunes, 7 de diciembre de 2020, 20:27
                     Estado    Finalizado
               Finalizado en   lunes, 7 de diciembre de 2020, 21:27
          Tiempo empleado      59 minutos 44 segundos
                Calificación   21,83 de 30,00 (73%)




1 of 6                                                                                                             1/15/21, 12:33 PM

---

<!-- Page 2 -->

GRUPO 3 (C4): Revisión del intento                                                     http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...

         Pregunta 1

         Finalizado

         Puntúa 14,00 sobre 15,00




           Se realiza un tratamiento térmico a una barra de acero de 1 m de longitud, hasta obtener una temperatura homogénea de 500ºC.
           Considere que la ecuación diferencial que modela la difusión de la temperatura para este problema es:




           Donde c = 458, ρ = 7849 y k = 50. La unidad resultante es m²/s o s/m².
           Si se retira la barra del horno y se modifica abruptamente la temperatura en el extremo izquierdo y derecho a T=25º C en t=0:
           a) Discretice la ecuación que gobierna el sistema e indique Δt, r y método utilizado, considerando Δx=0.1 m. NO es necesario que
           transcriba el desarrollo realizado para obtener dichos valores.
           b) Determine el tiempo para el cual el nodo que se encuentra a 0.3 m del extremo izquierdo adquiere una temperatura menor a
           200°C. Indique método utilizado, tiempo y temperatura anterior y posterior.
           c) Si el extremo derecho, en lugar de ser un valor fijo fuera una función T=25 – t/10, cuánto tarda el nodo central x=0,50 m, para
           descender debajo de los 100º C. Indique método utilizado, tiempo y temperatura anterior y posterior.



           a) Utilizare el metodo directo, y utilizare un r=1/6 para minimizar el error de truncamiento. Por lo tanto nos queda

           Δt=(c * rho * r * deltaX **2)/k= 119.82807



           b) El tiempo para el cual el nodo que se encuentra a 0.3 m del extremo izquierdo adquiere una temperatura menor a 200°C es:
           7549.169 seg

           La temperatura en el tiempo anterior (7429.341 s) es: 200.0139

           La temperatura en el tiempo posterior (7668.997 s) es: 194.3486



           c) Utilizare el metodo explicito y las temperaturas resultaron:
           La temperatura en el tiempo anterior (8268.137 s) es: 104.6783
           La temperatura en el tiempo posterior (8507.793 s) es: 91.2817




           Comentario:
           a) Correcto.
           b) Correcto.
           c) Correcto. Y el tiempo al que se verifica?




2 of 6                                                                                                                            1/15/21, 12:33 PM

---

<!-- Page 3 -->

GRUPO 3 (C4): Revisión del intento                                                     http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...

         Pregunta 2

         Finalizado

         Puntúa 7,00 sobre 10,00




           Explique con sus propias palabras
                1. Las características principales de las EDDP Elípticas, Parabólicas e Hiperbólicas.
                2. El procedimiento para calcular el primer valor de la solución de una EDDP Hiperbólica.




           1)
           Las EDDP elípticas son aquellas que no dependen del tiempo, por lo cual solamente dependen de las condiciones geométricas del
           problema, y para discretizarlas simplemente se forma una malla por encima de del reciento R donde actuara la derivada. A su vez,
           esta solo poseen condiciones de borde.

           Las EDDP parabólicas por otro lado si dependen del tiempo, por ademas de discretizar la geometria a traves de diferencias finitas
           centradas, tendremos que discretizar el tiempo de forma ascendente (lo que resultara en el método explicito) o de forma centrada (lo
           que resultara en el método implícito). A su vez, estas ademas de tener condiciones de borde, al depender del tiempo también
           poseen condiciones iniciales.

           Las EDDP hiperbólicas es una ecuación de segundo orden con respecto a x y al tiempo. La solución debe satisfacer condiciones en
           la frontera de la región y condiciones iniciales en un t=0. Suelen tener un error pequeño ya que ambas variables estan discretizadas
           en forma centrada por lo cual no hay diferencia de orden en el error.


           2)
           Para hallar el primer valor de la solución habría que conocer lo que paso en t= - deltaT por lo que para calcular este valor recurrimos
                                                 Facultad
           a las velocidades en el momento inicial.   Una de
                                                          vezIngeniería
                                                               conocida -laUniversidad
                                                                            derivada deNacional  de Mar
                                                                                        la posición      del Plata
                                                                                                    (velocidad)  se la reemplaza en la formula
           original y se calcula el valor de x para t=0.

           ui1=u0i+1+u0i-1-ui1+2v(x)deltaT                                  INFO

           Luego, se continua utilizando la discretizacion general. Facultad de Ingeniería
           uij+1=uji+1+uji-1-uij-1                         Universidad Nacional de Mar del Plata


                                                                     CONTÁCTANOS
                                                                 Phone : (0223) 481-6600
           Comentario:
           1- Correcto, se esperaba más detalle. (por ejemplo, orden derivada y métodos resolución).
          2- Correcto, idem 1.
   Resumen de retención de
   Descargar la app para dis




3 of 6                                                                                                                               1/15/21, 12:33 PM
