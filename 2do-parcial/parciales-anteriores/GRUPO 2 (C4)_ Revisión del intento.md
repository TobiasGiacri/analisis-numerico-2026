<!-- Source: GRUPO 2 (C4)_ Revisión del intento.pdf -->

<!-- Page 1 -->

6/7/2021                                                             GRUPO 2 (C4): Revisión del intento




   Área personal / Mis cursos / Análisis Numérico para Ingeniería / 1er. Cuatrimestre 2021 / GRUPO 2 (C4)


           Comenzado el lunes, 21 de junio de 2021, 15:35
                    Estado Finalizado
           Finalizado en      lunes, 21 de junio de 2021, 16:29
                   Tiempo 54 minutos 44 segundos
                 empleado
                Calificación 26,67 de 30,00 (89%)


   Pregunta 1
   Finalizado

   Puntúa 5,00 sobre 5,00




     De las siguientes afirmaciones seleccione las VERDADERAS

     Seleccione una o más de una:
           a.     Los problemas elípticos tienen como condición que dx y dy sean iguales. No importa su valor.

           b. Una ecuación parabólica se puede resolver de forma implícita o explicita dependiendo de sus valores iniciales de los nodos.

           c.     Una ecuación parabólica se puede resolver de forma implícita o explicita dependiendo de sus condiciones físicas y geometría.

           d. Una ecuación parabólica se puede resolver de forma implícita o explicita en cualquier caso.

           e.     Una ecuación hiperbólica es siempre unidimensional.

           f.     Una ecuación hiperbólica puede ser bidimensional o tridimensional.

           g. La discretización de derivadas puede hacerse en cualquier ecuación diferencial.

           h. La discretización de derivadas se utiliza en el caso de las derivadas parciales unicamente.



     Respuesta correcta
     Las respuestas correctas son: Una ecuación parabólica se puede resolver de forma implícita o explicita en cualquier caso., Una ecuación
     hiperbólica puede ser bidimensional o tridimensional., La discretización de derivadas puede hacerse en cualquier ecuación diferencial.




campus.fi.mdp.edu.ar/mod/quiz/review.php?attempt=82786&cmid=36801                                                                                1/6

---

<!-- Page 2 -->

6/7/2021                                                             GRUPO 2 (C4): Revisión del intento

   Pregunta 2

   Finalizado

   Puntúa 3,33 sobre 5,00




     Si tiene una derivada parcial de primero orden del tipo


     Seleccione una o más de una:
           a.
                El orden de error de la discretización depende de la forma de discretizarla.

           b.
                Se la puede discretizar tanto de forma ascendente como centrada.

           c.
                Siempre se la discretiza de forma ascendente.

           d. El error de discretización es muy pequeño, y no afecta a la estabilidad de ningún método.

           e.   La discretización centrada requiere siempre dividir el paso dt.



     Respuesta parcialmente correcta.

     Ha seleccionado demasiadas opciones.
     Las respuestas correctas son: El orden de error de la discretización depende de la forma de discretizarla.,
     Se la puede discretizar tanto de forma ascendente como centrada.



   Pregunta 3

   Finalizado

   Puntúa 5,00 sobre 5,00




     Si tiene un problema parabólico del tipo




     Seleccione una o más de una:
           a.   La resolución se obtiene siempre resolviendo el sistema de ecuaciones lineales que plantea la discretización.



           b. Jacobi o Gauss Seidel permiten resolver cualquier problema parabólico implícito.



           c.
                El método explícito permite obtener una aproximación pero no un resultado final.



           d. El intervalo de tiempo (dt) no tiene mayor incidencia en la estabilidad del método.



           e.
                Con r<0,5 se puede utilizar tanto el método implícito como el explícito.




     Respuesta correcta
     Las respuestas correctas son: Jacobi o Gauss Seidel permiten resolver cualquier problema parabólico implícito.,
     Con r<0,5 se puede utilizar tanto el método implícito como el explícito.




campus.fi.mdp.edu.ar/mod/quiz/review.php?attempt=82786&cmid=36801                                                               2/6

---

<!-- Page 3 -->

6/7/2021                                                               GRUPO 2 (C4): Revisión del intento

   Pregunta 4

   Finalizado

   Puntúa 3,33 sobre 5,00




     Si tiene un problema hiperbólico tipo



     Seleccione una o más de una:
           a.   La discretización de la ecuación tiene en cuenta valores de dos intervalos de tiempo atrás.

           b. La primera iteración es igual a los valores iniciales.

           c.   Es conveniente usar Gauss Seidel para minimizar el error por la resolución del sistema lineal.

           d. Se puede aplicar una discretización explícita de la ecuación excepto para la primera iteración.

           e.
                Con valores adecuados de dt y dx se puede resolver de forma implícita y explícita.



     Respuesta parcialmente correcta.
     Ha seleccionado demasiadas opciones.
     Las respuestas correctas son:
     La discretización de la ecuación tiene en cuenta valores de dos intervalos de tiempo atrás.,
     Se puede aplicar una discretización explícita de la ecuación excepto para la primera iteración.




campus.fi.mdp.edu.ar/mod/quiz/review.php?attempt=82786&cmid=36801                                                3/6

---

<!-- Page 4 -->

6/7/2021                                                          GRUPO 2 (C4): Revisión del intento

   Pregunta 5

   Finalizado

   Puntúa 10,00 sobre 10,00




     Una barra de aluminio de 4 m es calentada en un horno hasta obtener una distribución de temperaturas de acuerdo a la siguiente ecuación:
                                                                 T0=50 x2 - 200 x +250

     Considere que la ecuación diferencial que modela la difusión de la temperatura para el aluminio es(las unidades dan m y s):




                                                                        c = 907
                                                                       ρ = 2700

                                                                        k = 217
     a) Plantee una ecuación de discretización de la ecuación a derivadas parciales considerando una aproximación con Δx=0,50 m, obtenga un
     valor de Δt adecuado y obtenga el tiempo en el cual la temperatura del nodo central (x=2 m) es mayor a 200º C.

     b) Qué modificaciones deberá hacer a la ecuación si debe utilizar Δt=100 seg y Δx=0,25 m. Reescriba la ecuación y calcule nuevamente el
     tiempo en el cual la temperatura de nodo x=2 m es mayor a 200º C.
     c) Si el extremo x=4 m, en lugar de ser un valor fijo fuera una función T=250 – t/1000, cuanto tarda el nodo central x=2 m, llegar a 200º C.
     Indique método utilizado, tiempo y temperatura anterior y posterior.




campus.fi.mdp.edu.ar/mod/quiz/review.php?attempt=82786&cmid=36801                                                                                   4/6

---

<!-- Page 5 -->

6/7/2021                                                          GRUPO 2 (C4): Revisión del intento

     a) el planteo de la ecuación de discretizacion lo adjunto en una imagen.




                                                                                                                               Entonces




     utilizando el delta t =1399s, el tiempo para que la temperatura del nodo central x=2m sea mayor a 200°C fue de t=25195 segudos y la
     temperatura fue de T(2)=200,4°C




campus.fi.mdp.edu.ar/mod/quiz/review.php?attempt=82786&cmid=36801                                                                          5/6

---

<!-- Page 6 -->

6/7/2021                                                          GRUPO 2 (C4): Revisión del intento

     b) Con esos delta t y delta x obtuve un r=0,14288 por lo cual puede seguir utilizando el método explicito sin que se produzca ninguna
     inestabilidad , lo único que cambia del planteo hecho en la imagen es que no se simplifica el termino (1-2r), ya que r no es igual a 0,5.
     Para estas condiciones de delta t y delta x obtuve que el tiempo para que el nodo x=2m sea mayor a 200°C fue de t=25800 segundos
     obteniendo una temperatura de T(2)=200.1°C




     c) Para estas condiciones el tiempo para que el nodo a x=2m alcance los 200°C fue de t= 27800 seg con una temperatura de T(2)=200.1°C.
     Las temperaturas de los puntos anteriores y posteriores fueron de T(1.75)=202.1°C y T(2.25)= 199.5°C. Esto fue calculado tomando mismo
     delta t y delta x que en el caso b) y mismo método.



     Comentario:
     a) correcto si bien el deltaT= 1410 aproximadamente.

     b) correcto
     c) correcto




      ◄ GRUPO 2 (C3)

      Ir a...

                                                                                                                                GRUPO 2 (C5) ►




                                             Facultad de Ingeniería - Universidad Nacional de Mar del Plata


                                                                        INFO
                                                                Facultad de Ingeniería
                                                       Universidad Nacional de Mar del Plata


                                                                 CONTÁCTANOS
                                                               Phone : (0223) 481-6600


                                                         Copyright © 2021 - DIFI - FI - UNMdP
Resumen de retención de datos
Descargar la app para dispositivos móviles




campus.fi.mdp.edu.ar/mod/quiz/review.php?attempt=82786&cmid=36801                                                                                6/6
