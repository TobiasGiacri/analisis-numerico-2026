<!-- Source: Indirectos.pdf -->

<!-- Page 1 -->

Resolución de Sistemas Lineales por
                Métodos Indirectos

1       Introducción

Los sistemas de ecuaciones tienen la siguiente forma:

                                         
      a12    a12   a13     ···    a1n       x1      b1
     a22    a22   a23     ···    a2n     x2   b2 
                                   ..  ×  ..  =  .. 
                                         
     ..      ..    ..     ..
     .        .     .        .     .   .  .
     an2     an2   an3     ···    ann      xn          bn


    O en su forma compacta
                                         Aij xi = bi                           (1)

    Donde i es el subı́ndice que corresponde a las filas, osea que aumentar i
significa ir a la fila por debajo, y j las columnas, por lo que aumentarlo im-
plica moverse a la derecha en la matriz. La matriz Aij contiene los coeficientes
del sistema y los vectores bi y xi los términos independientes y las incógnitas
respectivamente.

    Los sistemas lineales se pueden resolver utilizando métodos directos o indi-
rectos. En los primeros, a través de cálculos algebraicos, logramos transformar
el sistema de ecuaciones en otro equivalente pero triangular, de modo que la
solución resulta muy simple de obtener. Le metodologı́a es idéntica a la uti-
lizada en cursos de álgebra, en donde esa triangulación se realiza a mano. En
los métodos indirectos, la filosofı́a de resolución es completamente distinta. La
primer diferencia es que tenemos que inventar una solución semilla, la cual a
priori, no tiene porque ser cercana a la solución real (aunque como ya vere-
mos es conveniente). Luego, a través de un proceso iterativo, esa semilla es
mejorada hasta satisfacer que el error sea menor a una tolerancia previamente
determinada. Resumiendo, los conceptos nuevos son: el valor semilla, el pro-
ceso iterativo, el error y la convergencia. A continuación se detallan cada uno de
estos nuevos elementos, para ello, en paralelo resolveremos el siguiente ejercicio:

                                            
     4      −2    1    0      2      x1       5
    0
           −4    0   −5       5 x2   16 
                                              
    2
            0   −4   −1       1 × x3  = −18
                                             
    4       7    0   −3      −1 x4   3 
     3       0   −6   −2       6     x5      −13


                                              1

---

<!-- Page 2 -->

1.1    El Valor Semilla

El valor semilla no es otra cosa que una solución al sistema inventada. Solemos
llamarla x0 y su cercanı́a a la solución es importante para que el método con-
verja. No existe una técnica para obtener una semilla adecuada, por lo que se
deben probar varias hasta obtener la solución buscada. Para el caso del ejer-
cicio planteado, vamos a elegir x0 = [0, 0, 0, 0, 0] para simplificar los cálculos
que realizaremos por única vez a mano, luego se realizarán en la computa-
dora. También podrı́amos haber seleccionado x0 = [10, 10, 10, 10, 10] dado que
la elección de la semilla es azarosa.


1.2    Proceso Iterativo (Jacobi y Gauss-Seidel)

El proceso iterativo es el método desarrollado para mejorar la semilla. La
fórmula que obtenemos es la siguiente:
                                                       
                                           n
                                1          X
                       xj+1
                        i   =      . bi −     aij .xkj                 (2)
                               aii
                                              j=1,j6=1



    Podemos observar que el proceso iterativo, lo que finalmente realiza es un
despeje. De cada fila i de la matriz A, despeja la incógnita xki , y como ya inventa-
mos una semilla, osea que todas las incógnitas x tienen un valor, puedo calcular
el nuevo xk+1
          i   , que depende de los términos independientes bi , los coeficientes
de A y los valores de x (que existen por haber inventado una semilla).

    Este proceso se repite tantas veces como sea necesario para satisfacer que el
error sea menor que la tolerancia.

    El método descrito hasta este punto se denomina de Jacobi, el de Gauss-
Seidel es una mejora del mismo. En este método, cuando mejoramos la semilla
iterativamente, utilizamos en los casos en lo que se pueda, los valores mejorados
de xk+1 . Es decir, xk+1
                       1   se calcula idénticamente para ambos métodos pero
al calcular xk+1
             2   utilizando la ecuación 2, puedo utilizar el valor de xk+1
                                                                         1   , que
ya lo calcule en vez de xk1 . Para calcular xk+1
                                               3   , puedo utilizar xk+1
                                                                      1    y xk+1
                                                                               2
y en la ultima fila, puedo calcular xk+1
                                      n    con todos valores actualizados. Esta
pequeña modificación aumenta considerablemente la velocidad de convergencia
del método.

    A continuación vamos a calcular la primer iteración con cada método uti-
lizando como semilla x0 = [0, 0, 0, 0, 0]:




                                          2

---

<!-- Page 3 -->

Jacobi

x11 = 1/4 × [5 − (−2 × 0 + 1 × 0 + 0 × 0 − 2 × 0)] = 54
x12 = −1/4 × [16 − (0 × 0 + 0 × 0 − 5 × 0 + 5 × 0)] = − 164
x13 = −1/4 × [−18 − (2 × 0 + 0 × 0 − 1 × 0 + 1 × 0)] = 18 4
x14 = −1/3 × [3 − (4 × 0 + 7 × 0 + 0 × 0 − 1 × 0)] = − 33
x15 = 1/6 × [−13 − (3 × 0 + 0 × 0 − 6 × 0 − 2 × 0)] = − 136




   Obtenemos: x1 = [ 54 , − 16  18       13
                            4 , 4 , −1, − 6 ]

   Luego, resta continuar el proceso iterativo hasta alcanzar el error deseado
(ya veremos como).

   Gauss-Seidel
                                                     5
x11 = 1/4 × [5− (−2 × 0 + 1 × 0 + 0 × 0 − 2 × 0)] =
                                                    4 16
 1                        5
x2 = −1/4 × 16 − (0 × 4 + 0 × 0 − 5 × 0 + 5 × 0) = − 4
x13 = −1/4 × −18 − (2 × 54 + 0 × − 23 − 1 × 0 + 1 × 0)
                                                      = 268
                                                            41
  1                     5                 18
x4 = −1/3 ×  3 − (4 × 4 + 7 × −4 + 0 × 4 − 1 × 0) 26  =−  3 5
x15 = 1/6 × −13 − (3 × 54 + 0 × −4 − 6 × 41 8 − 2 × −  3 ) = −9




   Obtenemos en cambio: x1 = [ 45 , −4, 41    23    5
                                         8 , − 3 , −9]

   Se observa que los valores de xk+1 difieren por ambos métodos, como era de
esperarse.


1.3    Error

Existen dos maneras de calcular el error en cada iteración. Podemos calcular
la diferencia entre los valores de x en dos iteraciones sucesivas: Ex = |xk+1 −
xk |M . La otra opción es calcular el residuo del sistema de la siguiente manera:
Er = |A × xk − b|M . Si bien ambas son correctas, la cantidad de iteraciones
necesarias para llegar a cada uno de los errores no tienen porque ser las mismas.
La diferencia entre ambas maneras, es que al utilizar Ex , el error lo estamos
midiendo en el campo variables independientes, por lo que si el problema pide
asegurar el error en ese espacio, utilizaremos dicho error. En cambio, si lo que
queremos es asegurar el error en el campo de las soluciones, utilizaremos Er .




                                         3

---

<!-- Page 4 -->

1.4    Convergencia

Existe una condición suficiente para asegurar la convergencia en los métodos
indirectos, y es que la matriz sea estrictamente diagonalmente dominante, lo
que significa que la suma de los valores absolutos de los coeficientes de toda una
fila menos el de la diagonal, debe ser menor que el valor absoluto del coeficiente
de la diagonal. La matriz de nuestro ejemplo no cumple esta condición, si nos
fijamos en todas las filas la suma del valor absoluto de los coeficientes que no
están en la diagonal es siempre mayor que el valor de la diagonal. Si en la
fila 1 de nuestro ejemplo, hubiese un valor mayor a 5 en el coeficiente A11 ,
esa fila cumplirı́a la condición, aunque no las demás, por lo que la matriz no es
estrictamente diagonalmente dominante. Para que una matriz sea estrictamente
diagonalmente dominante, y la convergencia este asegurada, todas las filas deben
cumplir con la condición, por lo que muchas veces, solo realizando cambios
de filas, lo cual no modifica en lo mas mı́nimo la solución, se puede lograr la
convergencia asegurada. En muchos casos, por ejemplo el nuestro, la matriz
no cumple la condición de convergencia, por lo que debemos cambiar las filas
de lugar, siempre tratando de que los valores más grande posibles queden en la
diagonal y si, probar, probar y probar. En muchos casos, se logra la convergencia
aún sin cumplir la condición suficiente.



2     Resolución

Llegado este punto, ya analizamos los cuatro conceptos nuevos de los métodos
indirectos: la semilla, el proceso iterativo (Jacobi y Gauss-Seidel), el error y la
convergencia, por lo que estamos en condiciones de mostrar el código FORTRAN
y la solución que se obtiene.

    Código FORTRAN de subrutinas de Jacobi y Gauss-Seidel:

Encabezado

program SitemasLinealesIndirectos
implicit none
integer,parameter :: n=5 , itermax = 1000
integer :: aa,bb,c,d,e
real(8),parameter :: tol=1E-6
real(8) :: A(n,n) , b(n) ,x(n), xant(n) ,xs(n)
open (unit=2,file=”resultados.txt”,action=”write”,status=”replace”)

Jacobi

subroutine jacobi(A,B,x)
integer iter , j ,i


                                        4

---

<!-- Page 5 -->

real(8) A(n,n) , B(n) , x(n) , suma ,aux(n),error
error = 2.*tol
iter=0
write (2,’(i5,7F12.8)’) iter,x,error
write (*,’(i5,7F12.8)’) iter,x,error
do while ((error>tol).and.(itermax>iter))
    xant=x
    iter = iter + 1
    do i=1,n
       suma = 0.
       do j=1,i-1
         suma = suma + A(i,j)*x(j)/A(i,i)
       enddo
       do j=i+1,n
          suma = suma + A(i,j)*x(j)/A(i,i)
        enddo
        aux(i) = B(i)/A(i,i)-suma !
      enddo
   x=aux !
   error = sum(abs(x-xant))
   !error = sum(abs((matmul(A,x)-B))) Aqui cambiando el ! selecciono el tipo
de error que considero
   write (2,’(i5,7F12.8)’) iter,x,error
   write (*,’(i5,7F12.8)’) iter,x,error
enddo
end subroutine jacobi

Gauss-Seidel

subroutine GS(A,B,x)
integer i , j , iter
real(8) A(n,n) , B(n) , x(n) , suma , error
error = 2.*tol
iter=0
write (2,’(i5,7F12.8)’) iter,x,error
write (*,’(i5,7F12.8)’) iter,x,error
do while ((error>tol).and.(itermax>iter))
    xant=x
    iter = iter + 1
    do i=1,n
       suma = 0.
       do j=1,i-1
         suma = suma + A(i,j)*x(j)/A(i,i)
       enddo
       do j=i+1,n
         suma = suma + A(i,j)*x(j)/A(i,i)


                                        5

---

<!-- Page 6 -->

enddo
      x(i) = B(i)/A(i,i)-suma
     enddo
  error = sum(abs(x-xant))
  !error = sum(abs((matmul(A,x)-B)))!norma((matmul(A,x)-B),n)Aqui cam-
biando el ! selecciono el tipo de error que considero
  write (2,’(i5,7F12.8)’) iter,x,error
  write (*,’(i5,7F12.8)’) iter,x,error
enddo
end subroutine GS

        Al resolver nuestro sistema tal cual lo escribimos por ambos métodos
obtenemos:




Figure 1: Resultados obtenidos en el archivo resultados.txt utilizando el método
de Jacobi sin modificar el sistema inicial.

          Podemos ver en las figuras 1 y 2 que indistintamente del método uti-
lizado, los valores de x crecen sin control. Los ***** que vemos en el archivo, es
la manera en la que FORTRAN escribe un numero que no entra en el formato
que le pedimos.

           En la figura 3, mostramos el mismo archivo resultados.txt pero al mo-
mento de escribir el archivo, utilizamos un formato ’(i5,7F14.8)’. Para resolver
el sistema se utilizó el método de Gauss-Seidel. Se observa que ahora, al tener 14
dı́gitos totales para escribir cada número, es posible visualizar valores grandes
(esto es porque el sistema como esta escrito diverge) incluso en la iteración 25.

         A continuación, mostramos los resultados obtenidos por Jacobi y Gauss-


                                         6

---

<!-- Page 7 -->

Figure 2: Resultados obtenidos en el archivo resultados.txt utilizando el método
de Gauss-Seidel sin modificar el sistema inicial.




Figure 3: Resultados obtenidos en el archivo resultados.txt utilizando el método
de Jacobi sin modificar el sistema inicial, pero escribiendo en el archivo los
resultados con un formato ’(i5,7F14.8)’.


Seidel, pero ahora intercambiando las filas 2 y 4.

        Vemos en las figuras 4 y 5 que los resultados arrojados son completa-
mente distintos. Ahora con ambos métodos llegamos a la solución de sistema:
xs = [−1, 1, 5, −1, 3]. Recordemos que en la primer columna se encuentran las


                                       7

---

<!-- Page 8 -->

Figure 4: Resultados obtenidos en el archivo resultados.txt utilizando el método
de Jacobi intercambian las filas 2 y 4.




Figure 5: Resultados obtenidos en el archivo resultados.txt utilizando el método
de Gauss-Seidel intercambian las filas 2 y 4.


iteraciones, y vemos que utilizando Jacobi necesitamos 271 iteraciones mientras
que con GS solo 39. Como dato orientativo, mientras mas cerca este la matriz
de ser diagonalmente estrictamente dominante, en general, menos iteraciones
serán necesarias para obtener el resultado.


                                       8

---

<!-- Page 9 -->

Dejamos como trabajo para el estudiante cambiar el valor de la tol-
erancia, deberán hallar que la cantidad de iteraciones baja y cambiar el error
que miden, en este caso utilizamos el error Ex , pero también podrı́a haberse
utilizado el residuo Er . Para cambiar el error que utilizamos basta con cambiar
de lugar el ! que esta en el código FORTRAN.




                                       9
