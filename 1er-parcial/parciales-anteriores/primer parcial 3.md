<!-- Source: primer parcial 3.pdf -->

<!-- Page 1 -->

GRUPO 3 (C3): Revisión del intento                                         http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...




         Área personal / Mis cursos / Análisis Numérico para Ingeniería / 1er. Parcial 2do. Cuatrimestre 2020 / GRUPO 3 (C3)




              Comenzado el     sábado, 24 de octubre de 2020, 11:53
                     Estado    Finalizado
               Finalizado en   sábado, 24 de octubre de 2020, 12:41
          Tiempo empleado      48 minutos 46 segundos
                Calificación   32,83 de 35,00 (94%)




1 of 9                                                                                                             1/15/21, 12:31 PM

---

<!-- Page 2 -->

GRUPO 3 (C3): Revisión del intento                                                       http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...

         Pregunta 1

         Finalizado

         Puntúa 15,00 sobre 15,00




           Dada la siguiente matriz A




           Se necesita conocer los valores de la 2da. columna de su inversa.
           Escriba sobre cada uno de los siguientes incisos
                      1. Elija el método más rápido y sencillo para hallarla. Justifique su elección.
                      2. Explique en qué consiste el procedimiento realizado.
                      3. Exprese el resultado obtenido.
                      4. Explique brevemente como haría para verificar si el resultado obtenido es correcto.




           1. Utilizaría el método de Gauss - Jordan ya que es el mas sencillo de implementar ademas de no necesitar calcular toda la matriz
           inversa para saber una sus columnas.
           2. En el método de Gauss - Jordan se realizan operaciones entre filas sobre la matriz ampliada hasta hacer 0 los valores por debajo
           y por encima de la diagonal de la matriz original, resultando la solución del sistema la columna de los términos independientes. Asi
           se pueden calcular n sistemas simultáneamente agregando n vectores de términos independientes a la matriz ampliada.

           En este caso como nos interesa solamente encontrar la segunda columna para obtener su inversa solo agregaría la columna 2 de la
           matriz identidad (la cual va a ser del orden de la matriz) y aplicaría el método.

           3. La segunda columna de la matriz inversa (expresada con la misma cantidad de decimales que la matriz original y aplicando
           redondeo) es
           [-0.07; -0.1 ; 0.19; 0.12]
           4. Bastaría con verificar si el producto de A por la columna inversa calculada en el punto 3 es igual al segundo versor (es decir [0 ; 1;
           0; 0]




           Comentario:
             1. Correcto.
             2. Correcto.
               3. Correcto.
2 of 9                                                                                                                                 1/15/21, 12:31 PM

---

<!-- Page 3 -->

GRUPO 3 (C3): Revisión del intento                                                          http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...
               4. Correcto.




         Pregunta 2

         Parcialmente correcta

         Puntúa 3,33 sobre 5,00




           Dado el siguiente sistema de ecuaciones lineales




           Podemos decir que:


           Seleccione una o más de una:
                a. La solución es: [-1;2;7;-1;-2] 

                b. El sistema no tiene solución por no ser estrictamente diagonalmente dominante

                c. La solución que obtengo utilizando Gauss-Seidel es mas exacta.

                d. Si aseguro que el residuo sea menor a 1, la solución es: [-1.02;1.98;6.98;-0.98;-1.99;]

                e. Puedo intercambiar filas para que la matriz sea estrictamente diagonalmente dominante. 




           Respuesta parcialmente correcta.
           Ha seleccionado correctamente 2.




         Pregunta 3

         Correcta

         Puntúa 5,00 sobre 5,00




           En la resolución de Sistemas de Ecuaciones Lineales por un Método Indirecto, ¿cómo determinaría el error en cada iteración para
           finalizar las iteraciones al compararlo con una determinada tolerancia ?
           Considerando:
           tol = tolerancia
           x = valor actual
           x_ant = valor obtenido en la iteración anterior
           A = matriz del sistema

           b = vector de términos independientes



           Seleccione una o más de una:
                a. error = || MATMUL( A, x ) - b || 

                b. error = x_ant - x

                c. error = ( x_ant - x ) / x

                d. error = || x_ant - x || / || x || 

                e. error = || x_ant - x || 

                f. error = || x_ant || - || x ||




           Respuesta correcta
3 of 9                                                                                                                          1/15/21, 12:31 PM

---

<!-- Page 4 -->

GRUPO 3 (C3): Revisión del intento                                                          http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...

         Pregunta 4

         Correcta

         Puntúa 5,00 sobre 5,00




           Los métodos de factorización :

           Seleccione una o más de una:
                a. Presentan la desventaja de que se necesita una matriz auxiliar calcular los valores las matrices L y U.

                b. Presentan como principal desventaja que se necesita el doble del espacio original para almacenar las matrices L y U.

                c. Permiten invertir más fácilmente una matriz. 

                d. El método de Crout no necesita almacenar los valores de la diagonal de la matriz U 

                e. Permiten transformar una matriz cuadrada en otra equivalente al producto de dos matrices tridiagonales.




           Respuesta correcta




                                                 Facultad de Ingeniería - Universidad Nacional de Mar del Plata


                                                                                INFO
                                                                       Facultad de Ingeniería
                                                             Universidad Nacional de Mar del Plata


                                                                        CONTÁCTANOS
                                                                     Phone : (0223) 481-6600




   Resumen de retención de
   Descargar la app para dis




4 of 9                                                                                                                                    1/15/21, 12:31 PM

---

<!-- Page 5 -->

GRUPO 3 (C3): Revisión del intento   http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...
         Pregunta
         5
         Finalizado

         Puntúa
         4,50
         sobre
         5,00




             Responda
             si
             la
             afirmación
             es
             verdadera
             o
             falsa.
             Justifique
             en
             pocas
             palabras
             su
             respuesta
             acerca
             de
             aquellas
             afirmaciones
             que
             considere
             falsas.


             Gauss
             y
             Gauss-
             Jordan
             son
             métodos
             sencillos
             que
             generalmente
             se
             aplican
             para
             resolver
             sistemas
             de
             ecuaciones
             lineales
             de
             orden
             bajo.
             2.-
             Para
             poder
             aplicar
             los
             métodos
             directos
             basta
             con
             asegurarse
             inicialmente
             que
             la
5 of 9                                                             1/15/21, 12:31 PM

---

<!-- Page 6 -->

GRUPO 3 (C3): Revisión del intento   http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...
         matriz
         no
         posea
         elementos
         nulos
         en
         la
         diagonal.
         3.-
         El
         método
         de
         Thomas
         es
         una
         adaptación
         particular
         del
         método
         de
         Gauss-
         Jordan.

         4.- El
         método
         del
         refinamiento
         iterativo
         se
         aplica
         para
         mejorar
         los
         resultados
         obtenidos
         por
         Gauss-
         Seidel.
         5.- El
         método
         de
         Jacobi
         no
         converge
         si
         la
         matriz
         no
         es
         estrictamente
         diagonalmente
         dominante.



         Verdadera.
         2-
         Falsa.
         Ya
         que
         uno
         puede
         realizar
         algún
         pivoteo
6 of 9                                                             1/15/21, 12:31 PM

---

<!-- Page 7 -->

GRUPO 3 (C3): Revisión del intento   http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...
         antes
         de
         resolver
         el
         sistema
         para
         asegurarse
         que
         no
         haya
         elementos
         nulos
         en
         la
         diagonal.
         3-
         Falso.
         Es
         una
         optimización
         del
         método
         de
         Gauss
         para
         resolver
         sistemas
         cuyas
         matrices
         son
         tri-
         diagonales.
         4-Falso.
         El
         método
         de
         refinamiento
         iterativo
         se
         aplica
         para
         mejorar
         los
         resultados
         obtenidos
         en
         Gauss
         y
         Gauss-
         Jordan.
         El
         método
         consiste
         en
         una
         vez
         resuelto
         el
         sistema
         A*x=B
         por
         Gauss
         o
         Gauss-
7 of 9                                                             1/15/21, 12:31 PM

---

<!-- Page 8 -->

GRUPO 3 (C3): Revisión del intento   http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...
         Jordan,
         obtener
         el
         residuo
         R
         haciendo
         A(X-
         X*)-
         B=R
         donde
         X*
         seria
         una
         solución
         aproximada
         de
         el
         sistema
         y
         X
         la
         solucion
         exacta.
         Si
         la
         norma
         de
         ese
         vector
         residuo
         R
         es
         menor
         que
         el
         error
         tolerado,
         se
         toma
         ese
         X*
         como
         la
         solución,
         caso
         contrario
         se
         lo
         continuara
         refinando.
         5-
         Falso.
         El
         hecho
         de
         que
         la
         matriz
         sea
         estrictamente
         diagonalmente
         dominante
         es
         condición
8 of 9                                                             1/15/21, 12:31 PM

---

<!-- Page 9 -->

GRUPO 3 (C3): Revisión del intento   http://campus.fi.mdp.edu.ar/mod/quiz/review.ph...
         suficiente
         pero
         no
         necesaria:
         esto
         quiere
         decir
         que
         si
         tenemos
         una
         matriz
         estrictamente
         diagonalmente
         dominante,
         el
         método
         convergerá.
         Caso
         contrario
         no
         podemos
         asegurar
         de
         que
         el
         método
         converja
         o
         no.



         Comentario:




         GRUPO
          3 (C2)

         Ir a...

GRUPO




9 of 9                                                             1/15/21, 12:31 PM
