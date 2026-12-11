<!-- Source: GRUPO 3 (C3)_ primer parcial 3.pdf -->

<!-- Page 1 -->

21/10/21 17:52                                                GRUPO 3 (C3): Revisión del intento




   Área personal / Mis cursos / Análisis Numérico para Ingeniería / Evaluaciones 2do. Cuatrimestre 2021 / GRUPO 3 (C3)


        Comenzado el viernes, 1 de octubre de 2021, 14:23
                 Estado Finalizado
         Finalizado en viernes, 1 de octubre de 2021, 15:23
              Tiempo 59 minutos 59 segundos
            empleado
           Calificación 23,67 de 35,00 (68%)




campus.fi.mdp.edu.ar/mod/quiz/review.php?attempt=97224&cmid=40576                                                        1/5

---

<!-- Page 2 -->

21/10/21 17:52                                                               GRUPO 3 (C3): Revisión del intento

   Pregunta 1

   Finalizado

   Puntúa 15,75 sobre 20,00




     Dado el siguiente sistema de ecuaciones lineales:

     0.30 x1 + 0.80 x2 + 0.40 x3 = 0.77
     0.50 x1 + 0.25 x2 = 0.32
     1.00 x3 - 3.00 x4 = -2.00

     0.20 x2 + 1.00 x3 + 0.60 x4 = -0.60
     Obtenga el vector solución x del mismo:

                   1. Utilizando un método directo y explique brevemente el procedimiento realizado.
                   2. Utilizando un método indirecto y explique brevemente el procedimiento realizado. Calcule el error como la norma M de
                      diferencias sucesivas.
                   3. Repita el inciso 2 utilizando otro método indirecto.

                   4. ¿Qué diferencias observa en los resultados de los incisos anteriores ? ¿A qué se deben ?
                   5. Explique brevemente como haría para verificar si el resultado obtenido es correcto. ¿Cómo lo implementaría en unas pocas líneas
                      de código FORTRAN?

     Nota: En todos los casos utilice como valor inicial el vector nulo. Considere una tolerancia de 10 -4 . Exprese el resultado obtenido
     indicando cantidad de iteraciones necesarias, el vector x y el error obtenido de las últimas tres iteraciones.

     1) Utilicé Gauss-Jordan

     En el método se realizan operaciones entre filas sobre la matriz ampliada hasta hacer 0 los valores por debajo
     y por encima de la diagonal de la matriz original, resultando la solución del sistema la columna de los términos independientes. Así se
     pueden calcular n sistemas simultáneamente agregando n vectores de términos independientes a la matriz ampliada.


     La solución del sistema de ecuaciones es:

     X1=        -0.14114286
     X2=        1.56228571
     X3=        -1.09371429

     X4=        0.30209524


     2) Utilizo Gauss-Seidel
     Es un método que parte de la base de el método de Jacobi el cual mejora su eficiencia utilizando el valor obtenido en x(k) y lo utiliza para
     hallar el valor de x(k+1)
     Primero debí preparar la matriz intercambiando filas para transformar la matriz en diagonal dominante.


     La solución del sistema de ecuaciones es:
     X1= -0.14

     X2=        1.56
     X3= -1.09

     X4=        0.30
     El máximo número de iteraciones que se realizaron fue: 8


     3) Utilizando el método Jacobi
     La solución del sistema de ecuaciones es:

     X1= -0.14
     X2=        1.56
     X3= -1.09

     X4=        0.30
     El máximo número de iteraciones que se realizaron fue: 14


campus.fi.mdp.edu.ar/mod/quiz/review.php?attempt=97224&cmid=40576                                                                                       2/5

---

<!-- Page 3 -->

21/10/21 17:52                                                                  GRUPO 3 (C3): Revisión del intento

     4) Los métodos directos son aquellos que determinan la solución en un numero determinado de pasos.
     Por otra parte los métodos indirectos no finalizan luego de una secuencia finita de pasos sino que terminan cuando es alcanzada la exactitud
     deseada. Se utilizan cuando una respuesta aproximada es suficiente.

     A su vez comparando Jacobi con Gauss-Seidel, las iteraciones son distintas ya que G-S es una version mejorada que Jacobi la cual toma el
     nuevo valor aproximado xk cuando se calcula x(k+1).


     5)
     SUBROUTINE Comprobacion(A,B,N,X)
     real(8) sumatoria

     integer i,j
     real(8), dimension(N,N) :: A

     real(8), dimension(N) :: B,X


          do i=1,N

                   sumatoria = 0
                   do j=1,N
                        sumatoria = sumatoria + X(j)*A(i,j) !resuelve cada ecuacion e imprime la igualdad de terminos indep. y resultado con x(j)
     obtenidos

                   end do
                   write(*,'(F8.5,A12,F8.5)') B(i), " es igual a ", sumatoria

          end do
     END SUBROUTINE Comprobacion



     Comentario:
     2 y 3- Si la cota de error es de 1x10-4, se espera que reporte 4 o 5 decimales. No reporta el valor del vector residuo.

     5- ¿La comprobación la tengo que hacer a "ojo" valor por valor? ¿No sería más interesante que el código incluya el cálculo de la diferencia y
     con algún criterio impuesto determine si la solución es buena o no?




campus.fi.mdp.edu.ar/mod/quiz/review.php?attempt=97224&cmid=40576                                                                                    3/5

---

<!-- Page 4 -->

21/10/21 17:52                                                            GRUPO 3 (C3): Revisión del intento

   Pregunta 2

   Finalizado

   Puntúa 3,33 sobre 5,00




     Marque sólo las opciones que considere correctas
     En un método indirecto de Resolución de Sistemas de Ecuaciones Lineales, cómo determinaría el error en cada iteración para finalizar las
     iteraciones al compararlo con una determinada tolerancia ?

     tol = tolerancia
     x i = valor actual
     x i - 1 = valor obtenido en la iteración anterior

     A = matriz del sistema
     b = vector de términos independientes

           a.    error = || MATMUL( A, b ) - x ||

           b. error = || A*x - b ||

           c.    error = ( x i - 1 - x i )

           d. error = || x i - 1 - x i ||

           e.    error = ( x i - 1 - x i ) / ( x )

           f.    error = || x i - 1 - x i || / || x i ||




     Respuesta parcialmente correcta.

     Las respuestas correctas son:
     error = || x i - 1 - x i ||,
     error = || x i - 1 - x i || / || x i ||,
     error = || A*x - b ||




   Pregunta 3
   Finalizado

   Puntúa 3,33 sobre 5,00




     Marque únicamente las opciones que considere correctas.

     Los métodos de factorización :

           a.    Permiten obtener más fácilmente la inversa de una matriz.

           b. El método de Crout no necesita almacenar los valores de la diagonal de la matriz U

           c.    Presentan la desventaja de que se necesita una matriz auxiliar calcular los valores las matrices L y U.

           d. El método de Choleski almacena los valores de las diagonales de las matrices L y U

           e.    Presentan como principal desventaja que se necesita el doble del espacio original para almacenar las matrices L y U.

           f.    Permiten transformar una matriz cuadrada en otra equivalente al producto de dos matrices tridiagonales.




     Respuesta parcialmente correcta.
     Las respuestas correctas son:
     El método de Crout no necesita almacenar los valores de la diagonal de la matriz U,
     Permiten obtener más fácilmente la inversa de una matriz.,

     El método de Choleski almacena los valores de las diagonales de las matrices L y U




campus.fi.mdp.edu.ar/mod/quiz/review.php?attempt=97224&cmid=40576                                                                               4/5

---

<!-- Page 5 -->

21/10/21 17:52                                                         GRUPO 3 (C3): Revisión del intento

   Pregunta 4

   Finalizado

   Puntúa 1,25 sobre 5,00




     Marque solamente las afirmaciones que considere correctas respecto a la resolución de Sistemas de Ecuaciones Lineales.

     Seleccione una o más de una:
          a.    El método de Jacobi no converge si la matriz no es estrictamente diagonalmente dominante.

          b. El método del refinamiento iterativo se aplica para mejorar los resultados obtenidos por Gauss-Seidel.

          c.    Los métodos directos son métodos sencillos que generalmente se aplican para resolver sistemas de ecuaciones lineales de orden
                bajo.

          d. En los métodos directos es conveniente que en los pivotes se encuentren los mayores valores absolutos de cada fila.

          e.    La principal ventaja del método de Gauss-Jordan es que permite obtener una solución más exacta que con el método de Gauss.

          f.    Para poder aplicar los métodos directos basta con asegurarse inicialmente que la matriz no posea elementos nulos en la diagonal.
                                              Facultad de Ingeniería - Universidad Nacional de Mar del Plata


     Respuesta parcialmente correcta.                                    INFO
     Ha seleccionado correctamente 1.                           Facultad de Ingeniería
     Las respuestas correctas son: En los métodos directos es conveniente que en los pivotes se encuentren los mayores valores absolutos de cada
                                                        Universidad Nacional de Mar del Plata
     fila., Los métodos directos son métodos sencillos que generalmente se aplican para resolver sistemas de ecuaciones lineales de orden bajo.


                                                                  CONTÁCTANOS
      ◄ GRUPO 3 (C2)                                            Phone : (0223) 481-6600

      Ir a...
                                                          Copyright © 2021 - DIFI - FI - UNMdP
Resumen de retención de datos                                                               Resultados 1er. Parcial - 2do. Cuatrimestre 2021 ►
Descargar la app para dispositivos móviles




campus.fi.mdp.edu.ar/mod/quiz/review.php?attempt=97224&cmid=40576                                                                                  5/5
