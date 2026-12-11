<!-- Source: Resolución Ej9G3- Ignacio- RvCarla.pdf -->

<!-- Page 1 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                   Guía 3 de Trabajos Prácticos – c1_2020

Tema: Solución Numérica de Sistemas de Ecuaciones Lineales. Método de Jacobi.

Ejercicio 9

Programe el método de Jacobi, y resuelva los siguientes sistemas de ecuaciones lineales. Utilice
x(0)= 0 y considere una tolerancia de 5. 10-6.

   •   4 x1 -2 x2 -x4 = 0
       x1 +4 x2 -x3 - x5 = 5
       x2 +4 x3 -x6 = 0
       -x1 +4 x4 -x5 = 6
       -x2 -x4 +x5 - x6 = -2
       -x3 -x5 +4x6 = 6

   •   Queda para ser resuelto por el alumno.

Resolución

Repasar previamente lo visto en teoría:
      i) Métodos iterativos
      ii) Normas vectoriales y matriciales

El ejercicio a resolver nos presenta el sistema de ecuaciones lineales a resolver en su formato
explícito. Para la resolución del problema y el ingreso de datos al programa de resolución numérica
resulta útil reescribir el sistema haciendo uso de la notación matricial:




Donde: - ‘a’ es una matriz con los coeficientes de las ecuaciones (a11, a12, …, a21, a22, …, ann)
       - ‘x’ es el vector incógnita (x1 ,x2 , …,xn )
       - ‘b’ es el vector de términos independientes (b1 ,b2 , …,bn )

Por lo tanto, la notación matricial del sistema a resolver resulta entonces:

( 4 -2 0 -1 0 0 )               ( x1 )           ( 0 )
( 1 4 -1 0 -1 0 )               ( x2 )           ( 5 )
( 0 1 4 0 0 -1 )                ( x3 )           ( 0 )
( -1 0 0 4 -1 0 ) .            ( x4 )     =     ( 6 )
( 0 -1 0 -1 1 -1 )             ( x5 )           ( -2 )
( 0 0 -1 0 -1 4 )              ( x6 )           ( 6 )

Ay. Ignacio Samir Jozami                                      Facultad de Ingeniería – UNMdP - 2020

---

<!-- Page 2 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                   Guía 3 de Trabajos Prácticos – c1_2020

La resolución del sistema se halla a partir de un método indirecto o iterativo, es decir que el método
calcula progresivamente aproximaciones a la solución del problema. En cada aplicación del método,
o iteración, se espera que la solución obtenida sea más aproximada que la de la iteración anterior. Se
procede a repetir este proceso hasta que se satisfaga cierta condición con respecto a la exactitud del
resultado. La definición de esta condición depende del problema a resolver y del criterio elegido
para evaluar la exactitud.
Para empezar con el proceso iterativo es necesario partir de una valor inicial para hacer los cálculos
de la primer iteración. Si el sistema es convergente, la nueva aproximación se encuentra más cerca
de la solución que el valor anterior, y este nuevo valor se utiliza como valor inicial para la próxima
iteración. De este modo, se repite el esquema iterativo hasta que se cumple la condición de corte y
se frena el proceso.
Sin embargo, puede suceder que el esquema iterativo no sea convergente y que la condición de
corte respecto a la exactitud del resultado nunca se cumpla. La divergencia del método puede
asociarse a la elección del valor inicial, a las características del método elegido y a la sensibilidad
del sistema por redondeo/truncamiento.
Por ello, en busca de hallar la solución de un sistema como el presentado, es necesario conocer el
funcionamiento del método iterativo a utilizar y sus limitaciones.
En principio, la consigna del problema indica resolver el sistema presentado mediante el método de
Jacobi con una tolerancia de 5. 10-6 y un valor inicial para el vector incógnita de 0. La lectura de los
datos para la resolución es la siguiente:


1. Esquema iterativo de Jacobi

i,j: componente de vector-matriz
k: número de iteración (xinicial=0 para k=0)
Es importante destacar que este método calcula los valores del vector incógnita en la nueva
iteración sólo a partir de los valores del vector incógnita anterior.

2. Tolerancia= 5. 10-6. Se utiliza como condición de corte que la diferencia entre dos iteraciones
sucesivas sea menor a una determinada tolerancia. Una vez alcanzada esta condición, se considera
que el proceso iterativo llegó a un valor relativamente constante (depende de la exactitud exigida) y
se detiene el proceso.
La evaluación de esta condición en cada iteración resulta entonces:
                               Diferencia en iteración k= || xk || - || xk-1 ||

3. x0 = 0. El valor inicial del vector incógnita es con todas sus componentes nulas. A partir de este
vector se comienza el proceso iterativo en busca de obtener una solución numérica del problema en
un número finito de iteraciones.

Núcleo del método de Jacobi en código FORTRAN

n: cantidad de ecuaciones
iter= cantidad de iteraciones
maxiter: cantidad máxima de iteraciones fijada por el usuario
xant: vector auxiliar para guardar el valor de x en la iteración anterior
maxval(): función implícita en fortran que halla la componente de mayor valor en un vector

Ay. Ignacio Samir Jozami                                      Facultad de Ingeniería – UNMdP - 2020

---

<!-- Page 3 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                 Guía 3 de Trabajos Prácticos – c1_2020

abs(): función implícita en fortran que calcula el valor absoluto de las componentes de un vector

       iter=0
      error=2*tol
  do while ((error>=tol).and.(iter<maxiter))
    xant=x
    do i=1,n
       x(i)=b(i)
       do j=1,i-1
          x(i)=x(i)-A(i,j)*xant(j)
       end do
       do j=i+1,n
          x(i)=x(i)-A(i,j)*xant(j)
       end do
       x(i)=x(i)/A(i,i)
    end do
    iter=iter+1
    error=maxval(abs((x-xant)))
  end do

Respuesta por Jacobi

       x = ( 2.63636 , 3.01136, 0.22727 , 4.52272 , 9.45452 , 3.92045 )
       iter = 95


Algunas cuestiones para pensar:

   •   Son importantes para la resolución del método los valores de la diagonal en la matriz del
       sistema a resolver?
   •   Qué pasaría si hubiese alguna componente nula en la diagonal?
   •   Cómo afecta la elección de un vector incógnita inicial cercano a la solución?
   •   Podría mejorarse el método de Jacobi para tener convergencia en un número menor de
       iteraciones?
   •   Qué otro criterio de corte con respecto a la exactitud podría utilizarse?




Ay. Ignacio Samir Jozami                                   Facultad de Ingeniería – UNMdP - 2020
