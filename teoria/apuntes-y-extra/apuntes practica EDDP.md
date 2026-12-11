<!-- Source: apuntes practica EDDP.pdf -->

<!-- Page 1 -->

Resolución de Ecuaciones Diferenciales Elı́pticas
     por el Método de las Diferencias Fintas


                                   May 6, 2020


1     Introducción
El método de diferencias finitas no es mas que otra manera de resolver ecuaciones
diferenciales con un enfoque numérico. El método es especialmente adecuado
para resolver ecuaciones a derivadas parciales y se basa en digitalizar el espacio
generando una malla y suponer que en un intervalo la derivada es constante,
de manera de poder escribir las derivadas como diferencias entre los valores de
ciertos puntos llamados nodos.
    Con este método es posible resolver ecuaciones de dinámica de ondas y en-
ergı́a calórica, razón por la cual es muy utilizado en el ámbito de la ingenierı́a.
Estas ecuaciones las podemos clasificar en tres tipos: Elı́pticas, Parabólicas
e Hiperbólicas. En todos los casos el problema contiene dos variables con
derivadas parciales, en el espacio y el tiempo (parabólicas e hiperbólicas) o
un caso bidimensional en estado estacionario (elı́pticas). A continuación un
resumen de dichas ecuaciones:
    Elı́pticas

                                  ∂2U   ∂2U
                                      +      =0                                   (1)
                                  ∂x2   ∂y 2
    Parabólicas

                                  ∂2U    ∂U
                                    2
                                      −k    =0                                    (2)
                                  ∂x     ∂t
    Hiperbólicas

                               ∂2U     1 ∂2U
                                    −         =0                             (3)
                               ∂x2    c2 ∂t2
    Con estas ecuaciones es posible resolver todos los problemas de ondas y
de cambios en las temperaturas de diferentes materiales interactuando. T es
la temperatura, x e y variables espaciales, t el tiempo y U es la perturbación
que estamos modelando (temperatura, concentración, movimiento, etc) Las con-
stantes c y k, representan la velocidad de propagación de la onda y la difusión
de calor o masa respectivamente.


                                          1

---

<!-- Page 2 -->

1.1    Mallado
El mallado no es otra cosa que la digitalización del dominio. Por lo tanto, ahora
vamos a saber los valores de las funciones solo en esos puntos que previamente
definimos, los nodos. Estos nodos dividen el espacio en elementos y para el caso
1D siempre hay, lógicamente, un nodo mas que elementos (primer elemento dos
nodos y todos los demás un solo nodo).
    Como vimos las ecuaciones elı́pticas dependen solo de dos variables espa-
ciales. Es curioso que la solución de estas ecuaciones, dado el carácter esta-
cionario, es independiente del material, por lo que no tenemos constantes fı́sicas.
Respecto a la malla, en la figura 1 se muestra un ejemplo para un dominio
cuadrado, en el cual se utilizaron 5 nodos por cada variable.




Figure 1: Dominio cuadrado con 5 nodos por dirección, se muestra la numeración
n (orden de aparición de la variable) e ij (ubicación en el dominio).

    En la figura 1 se muestran las dos maneras en las que comúnmente nos
referimos a los nodos para nombrarlos: por orden de aparición de la incógnita
(n) o por la ubicación en el dominio (ij).
    Ahora, en la figura 2, vamos a aplicar el mallado a un caso real, un problema
de calor: disponemos de una placa cuadrada de 1m por 1m, y cada borde está
en contacto con una fuente de calor que los mantiene a temperaturas constantes
y diferentes: T1b , T2b , T3b y T4b . En la misma figura re-enumeramos los nodos
ahora que conocemos los valores de los bordes, totalizan 9 incógnitas.
    En la figura 2, los cı́rculos huecos son las condiciones de borde mientras
que los sólidos las incógnitas. Noten que los subı́ndices ij incluyen a las condi-
ciones de borde, éstos podrı́a no ser ası́, aunque al resultar más simple su im-
plementación se las incluye. En este punto ya tenemos nuestro dominio digital-
izado con los nodos, solo resta calcular las incógnitas, para lo que utilizaremos
las ecuaciones elı́pticas discretizadas.




                                         2

---

<!-- Page 3 -->

i
                                             Tb1

                       j                1
                                        22




                       Tb4                                       Tb2




                                             Tb3

          Figure 2: Condiciones de borde e incógnitas del dominio.


1.2    Discretización de la Ecuación Elı́ptica
La discretización de la ecuación elı́ptica se realiza, como ya mencionamos,
suponiendo que durante un tramo la derivada no cambia. Recordando que los
subı́ndices i y j refieren a moverse en x e y respectivamente, podemos escribir
la expresión para las derivadas primeras discretas:
                             j           j
                   ∂U  T    − Ti                   ∂U  T j+1 − Tij
                      = i+1                  y        = i                             (4)
                   ∂x     dx                       ∂y      dy
   Y las derivadas segundas:

                                      j
             ∂T       ∂T             Ti+1 −Tij  T j −T j          j
       ∂2T   ∂x i+1 − ∂x i              dx     − i dxi−1         Ti+1 − 2Tij + Ti−1
                                                                                j
           =               =                                 =                        (5)
       ∂x2        dx                          dx                        dx2
                                      j
              ∂T       ∂T            Ti+1 −Tij   Tij −Ti−1
                                                        j

              ∂y i+1 − ∂y i
                                                                  j
       ∂2T                              dy     −     dy          Ti+1 − 2Tij + Ti−1
                                                                                j
            =               =                                =                        (6)
       ∂y 2        dy                         dy                        dy 2
   Las cuales al ser reemplazadas en la ecuación 1 queda:
                 j
                Ti+1 − 2Tij + Ti−1
                               j
                                     Tij+1 − 2Tij + Tij−1
                                   +                      =0                          (7)
                       dx2                   dy 2
   Con el objetivo de simplificar el cálculo aun más, supondremos que dx=dy.
Esta aproximación es adecuada si ambas longitudes totales son similares, caso
contrario conviene optar por valores diferentes de dx y dy permitiendo de este
modo la densificación de la malla en zonas de poco espesor. Teniendo esto en
cuenta, la ecuación 7 queda (independiente de dx y dy!!):

                    Tij+1 + Ti+1
                             j
                                 − 4Tij + Tij−1 + Ti−1
                                                   j
                                                       =0                             (8)



                                             3

---

<!-- Page 4 -->

A primera vista, la ecuación 8 resulta incompleta, en el sentido de que ten-
emos 5 incógnitas en una sola ecuación. Pero recuerden que esta ecuación hay
q escribirla para cada uno de los nodos, por lo que vamos a tener 9 ecuaciones,
una por nodo. Además, en la ecuación participan la incógnita de cada nodo en
                                                                                j
particular (Tij ) y sus 4 vecinos de arriba (Tij−1 ), abajo (Tij+1 ), derecha (Ti+1 )
                j
e izquierda (Ti−1 ). Estos vecinos pueden ser en ocasiones condicione de borde,
por lo que tendrán valores definidos, o en ocasiones una incógnita.
    Finalmente, vamos a poder escribir esta ecuación para los 9 nodos incógnita,
resultando en 9 ecuaciones distintas con 9 incógnitas, lo que significa que es
posible hallar una solución única (casi un trabalenguas).
    El sistema resultante de de 9x9. . . . . . . . .
    Escribirlo es muy simple aunque tedioso. A continuación escribimos las tres
primeras filas, tomando T1b = 10,T2b = 20,T3b = 30 y T4b = 40. Las incógnitas
las vamos a numerar por orden de aparición, ya que resulta mas simple para
armar el vector de incógnitas. Se muestra una ampliación del primer nodo para
orientarse en el armado de la primer ecuación en la figura 3.

                                          Tb1

                                              1
                                              22
                                Tb4




  Figure 3: Ampliación del nodo de la incógnita T1 y sus vecinos contiguos.

   Ecuaciones:
   40 + 10 − 4T1 + T2 + T4 = 0
   T1 + 10 − 4T2 + T3 + T5 = 0
   T2 + 10 − 4T3 + 20 + T6 = 0
    Del mismo modo se procede hasta escribir las 9 ecuaciones, y resulta un
sistema que siempre tiene -4 en la diagonal, también hay varios 1 en los valores
anterior y siguiente de varias diagonales y otros 1 un poco mas alejados. Los 1
vacantes, que son ocupados por ceros, resultaron de reemplazar la variable por
una condición de borde para esa ecuación en particular, por lo que en las filas
en las q no estén todos los 1, el vector de términos independientes tendrá como
valor la suma de esas condiciones de borde cambiadas de signo.
    Luego de armar el sistema solo resta resolverlo por alguno de los métodos de
resolución de sistemas lineales que vimos: métodos directos: Jordan y Gauss-
Jordan; métodos indirectos: Jacobi y Gauss-Seidel.
    Para la resolución del sistema resultante de discretizar una ecuación elı́ptica,
resulta muy ventajosa la implementación de un método indirecto. De esta man-
era, evitamos tener que armar el sistema de ecuaciones Ax = b, lo cual es
trabajoso. Recordemos que en el método de Jacobi se utilizaba una solución
semilla, la cual era mejorada iterativamente para resolver el sistema y las xk+1


                                          4

---

<!-- Page 5 -->

Figure 4: Valores obtenidos luego de calcular la ecuación elı́ptica.


de la siguiente iteración se obtenı́an al despejar la variable i de la fila i del sis-
tema. Pues en nuestro caso ese despeje es muy simple, dado que la ecuación
que utilizamos en cada nodo siempre es la 8. Dicho despeje se muestra en la
ecuación 9.

                                 Tij+1 + Ti+1
                                          j
                                              + Tij−1 + Ti−1
                                                         j
                         Tij =                                                     (9)
                                              4
    Vemos en la ecuación 9, que las xk+1 se obtienen simplemente del promedio
entre sus 4 vecinos. Respecto a la convergencia del método indirecto, podemos
verificar que el sistema es diagonalmente dominante, ya que siempre tenemos
un 4 en la diagonal, y a lo sumo 4 números 1 en el resto de la filas (compruebe
esto!), por lo que el sistema siempre converge a una solución correcta.
    A continuación, en la figura 4 mostramos el archivo resultante del cálculo de
Elı́pticas utilizando las 4 condiciones de borde propuestas:
    A continuación se muestra el código FORTRAN de una subrutina que re-
suelve ecuaciones elı́pticas:

Encabezado

program elipticas
implicit none
integer,parameter::nx=10,ny=nx
real(8),parameter::lx=10.,ly=lx,iter=10000,tol=1E-5
!vector semilla
u=0.
!condiciones de borde CAMBIAR!!
u(1,:)=0. !(arriba)
u(:,1)=10. !(izq)
u(ny,:)=100.!(abajo)
u(:,nx)=5.!(derecha)

Resolución de elı́pticas

subroutine eliptic(u,tol)
real(8) T(nx,ny),Tant(nx,ny),tol,error
integer i,j,k
k=0


                                           5

---

<!-- Page 6 -->

error=2*tol
do while ((error.gt.tol).and.(k.lt.iter)) !Comienza el ciclo de jacobi
   uant=u !Guardo u en iteracion anterior
   do i=2,nx-1
      do j=2,ny-1
         T(i,j) = (T(i-1,j) + T(i+1,j) + T(i,j-1) + T(i,j+1))/4.
      enddo
   enddo
   error=norma(Tant,T) !Recalculo el error
   k=k+1
enddo
end subroutine


1.3     Condición de Frontera de Calor (Neumann)

Hasta este punto, solo tomamos en cuenta condiciones de borde que imponen
un valor a la temperatura, llamadas de Dirichlet. También podemos encontrar
otro tipo de condición de borde, en las que imponemos un valor de la derivada
de T. Estas condiciones son conocidas con el nombre de Neumann.

         Las condiciones sobre la derivada se utilizan en fronteras donde cono-
cemos el calor que esta fluyendo. Para calcular el calor utilizamos la ecuación
10.

                                        ∂T
                                    k      =q                               (10)
                                        ∂x

         Donde q es el calor que fluye y k la conductividad térmica. Particular-
mente, q puede tomar dos valores: 0 si es una superficie adiabática o, cuando
hay convección q = h(T − T0 ) donde h es el coeficiente de convección y T0 la
temperatura ambiente.


1.3.1   Condición adiabática

Cuando una condición de borde es adiabática, estamos diciendo que el calor
es cero, por lo que luego de discretizar la derivada primera en x nos queda la
siguiente condición (mirar ecuaciones 4):

                            j
                           Ti+1 − Tij        j
                                      = 0 ⇒ Ti+1 = Tij                      (11)
                              dx

         Lo que quiere decir que en ese borde, hay dos temperaturas iguales,


                                         6

---

<!-- Page 7 -->

la del borde y la siguiente. El mismo razonamiento lo podemos realizar para
cualquier borde, y obtenidrı́amos el mismo resultado, solo que cambiando los
subı́ndices, de modo a la izquierda resultará T1j = T2j , a la derecha Tnjx = Tnjx −1 ,
                            n     n −1
arriba Ti1 = Ti2 y abajo Ti y = Ti y .

         Otra opción algo mas compleja y precisa resulta al discretizar uti-
lizando derivada primera centrada, donde entra el concepto de nodo ficticio, ya
que hay que utilizar un nodo que en rigor se encuentra fuera del dominio:

                           j      j
                          Ti+1 − Ti−1        j      j
                                      = 0 ⇒ Ti+1 = Ti−1                            (12)
                              2dx

          Resulta evidente que si el nodo de Tij esta en un borde, alguno de los
nodos n − 1 o n + 1 esta fuera del material. De todos modos, reemplazando esta
condición de nodo ficticio en la ecuación 8, obtenemos esta nueva ecuación:

                            j
                          2Ti−1 − 4Tij + Tij+1 + Tij−1 = 0                         (13)

           En ambos casos, el único cambio es que para los nodos de el borde en
cuestión, tendremos q agregar una ecuación, ya sea la 11 o la 13. A contin-
uación se muestra como se modifica el código de la subroutine eliptic agregando
las lı́neas que calculan los nodos adiabáticos de los bordes con la ecuación 11,
recuerden quitar los ! correspondientes para activar la condición de borde:

Resolución de Elı́pticas con Condición de Borde Adiabática

subroutine eliptic(u,tol)
real(8) T(nx,ny),Tant(nx,ny),tol,error
integer i,j,k
k=0
error=2*tol
do while ((error.gt.tol).and.(k.lt.iter)) !Comienza el ciclo de jacobi
   uant=u !Guardo u en iteracion anterior
   do i=2,nx-1
      do j=2,ny-1
          T(i,j) = (T(i-1,j) + T(i+1,j) + T(i,j-1) + T(i,j+1))/4.
      enddo
   !T(i,ny)= T(i,ny-1) !Condicion adiabática en la direccion y (derecha)
   !T(i,1= T(i,2) !Condicion adiabática en la direccion y (izquierda)
   enddo
   !T(nx,:)= T(nx-1,:) !Condicion adiabática en la direccion x (abajo)
   !T(1:)= T(2,:) !Condicion adiabática en la direccion x (arriba)
   error=norma(Tant,T) !Recalculo el error
   k=k+1


                                           7

---

<!-- Page 8 -->

enddo
end subroutine


1.3.2   Condición de Calor

Otra posibilidad surge cuando el calor no vale 0, generalmente en casos de
convección. En estos casos q = h(T − T0 ) donde h es el coeficiente de convección
y T0 la temperatura ambiente. En estos casos, el balance de calor queda:

                                      ∂T
                                  k      = h(T − T0 )                         (14)
                                      ∂x

         y discretizando:

                                 j
                                Ti+1 − Tij
                            k              = h(Tij − T0 )                     (15)
                                   dx

         y reordenando:


                           j            1           hdx
                          Ti+1 =         hdx
                                             (Tij −     T0 )                  (16)
                                      1− k           k

          Que es la ecuación que deberı́amos agregar al sistema para resolver.
Para la implementación, basta utilizar esta ecuación en vez de Tij = Ti+1
                                                                        j
                                                                            en el
código. Recuerden que los ı́ndices j e i, pueden varia dependiendo del borde en
cuestión, la ecuación 16 vale para el borde derecho (i + 1 = nx ).




                                            8

---

<!-- Page 9 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                              Guía 5 de Trabajos Prácticos –c1_2020
Tema: Resolución de Ecuaciones Diferenciales Elípticas por el Método de las Diferencias
Finitas

Ejercicio 5

(Resuelto por Ay. Alum. Ignacio Jozami)

La región en la cual se resuelve la ecuación de laplace puede ser no rectangular. Aplique el
método de diferencias finitas para resolver los potenciales de estado continuo en el interior de
la región graficada en la figura 10:




   

Resolución

Repasar previamente lo visto en teoría:
      i) Resolución de EDDP Elípticas por el Método de las Diferencias Finitas
      ii) Normas vectoriales y matriciales

La ecuación de Laplace para este caso bidimensional resulta:




Se observa que este problema es bidimensional y de estado estacionario (dU/dt =0), por lo
que responde a una ecuación diferencial a derivadas parciales elíptica.
La discretización de la ecuación elíptica se realiza suponiendo que durante un tramo la
derivada no cambia. Recordando que los subíndices i y j refieren a moverse en x e y
respectivamente, podemos escribir la expresión en su equivalente de diferencias finitas
considerando cada derivada parcial segunda como una diferencia centrada:
                             j
                                 −2 uij+ui−1
                                         j
                            ui+1              uij +1−2 uij +u ij−1
                                             +                     =0
                                  dx 2               dy 2

---

<!-- Page 10 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                            Guía 5 de Trabajos Prácticos –c1_2020
Para la resolución del ejercicio supondremos que dx=dy, puesto que la consigna y la figura no
hacen referencia a las dimensiones de la región a analizar ni del mallado. Teniendo esto en
cuenta y reordenando la ecuación discretizada se obtiene:
                            uij+1+u i−1
                                    j
                                       −4 uij +¿uij+1 +uij−1=0 [1]

En esta ecuación participan la incógnita de cada nodo en particular (uij) y sus cuatro vecinos
de arriba (uij-1), abajo (uij+1), derecha (ui+1j) e izquierda (ui-1j), los cuales pueden ser
condiciones de borde o incógnitas.

Finalmente, se puede escribir la ecuación 1 para los 8 nodos incógnita, resultando en 8
ecuaciones distintas con 8 incógnitas, y hallar la solución del sistema. Para determinar los
valores de los nodos internos incógnita se elige aplicar el siguiente sistema iterativo:
                                        uij +1+uij−1 +ui+1
                                                        j     j
                                     j                     +u i−1
                                   ui =
                                                    4

Es importante comentar que la resolución del sistema de ecuaciones por un método
indirecto es análoga a la aplicación del sistema iterativo planteado, por lo que puede
resolverse el sistema mediante cualquiera de las dos opciones.

En el ejercicio a resolver se trabaja con una matriz de valores de 5x6 para representar el
mallado propuesto. Para ello, se lleva la geometría irregular a un recinto rectangular:




Se define:
    ● frontera superior =100 → u(1,:)= 100
    ● frontera derecha = 100 → u(:,6)= 100
    ● frontera inferior = 0 → u(5,:)= 0
    ● frontera izquierda= 0 → u(:,1)= 0

Si se trabajase con un recinto rectangular, todos los nodos internos serían las incógnitas a
determinar. En este caso algunos valores ya se hayan predefinidos:
    ● u(2,2)= 50
    ● u(2,4)= u(2,5)= 100
    ● u(4,5)=100

Una vez armada la matriz, sólo resta dar un valor semilla a los valores incógnita e
implementar el sistema operativo para la resolución del problema. Cabe destacar que aquellos
nodos que se encuentran definidos no deben modificarse, por lo que debe corregirse su valor
en caso de ser calculado por el método.

A continuación, se muestra el código en FORTRAN que resuelve lo mencionado
anteriormente:

---

<!-- Page 11 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                             Guía 5 de Trabajos Prácticos –c1_2020
ny: cantidad de filas en mallado
Nx: cantidad de columnas en mallado
iter= cantidad de iteraciones
maxiter: cantidad máxima de iteraciones fijada por el usuario
tol: tolerancia fijada por el usuario
uant: matriz auxiliar para guardar el valor de u en la iteración anterior
normaM(): función que calcula la norma M de una matriz


subroutine eliptica(u)
real(8) error, u(ny,nx), uant(ny,nx)
integer i, j, iter
   iter=0
   error=2*tol
   do while ((error>tol).and.(iter<maxiter)) !Comienza el ciclo iterativo de Gauss seidel
      uant=u !Guardo u en iteración anterior
      do j=2,ny-1
         do i=2,nx-1
            u(j,i) = (u(j-1,i) + u(j+1,i) + u(j,i-1) + u(j,i+1))/4.
            if(j==2)then
                u(2,2)=50.; u(2,4)=100. ;u(2,5)=100. !Corrijo nodos interiores conocidos
            end if
            if((j==4).and.(i==5))then
                u(4,5)=100. !Corrijo nodos interiores conocidos
            end if
         end do
      end do
      error=normaM(uant-u) !Recalculo el error
      iter=iter+1
      write(*,*) iter, error
   end do

end subroutine

Respuesta: (valor semilla u=0, tol= 1*10-5, maxiter=1000)

iter= 21   error= 4.52629*10-6
