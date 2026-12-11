<!-- Source: Resolución Ej3aG2- Carla-vRv.pdf -->

<!-- Page 1 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                          Guía 2 de Trabajos Prácticos – c1_2020

Tema: EDO-PVI. Método de Euler.

Ejercicio 3 a)

Resuelva en computadora, los siguientes PVI por medio del método de Euler Simple.

a) y'+3y=e-x     y(0)= 1     en [0;0,5]

Nota: Para luego calcular los errores de la solución numérica, se informa que la solución analítica
es:
                                            e 2 x+ 1
                                        y=
                                             2 e3 x

Resolución

Breve Introducción

Una ecuación diferencial (ED) es una ecuación matemática que relaciona una función con sus
derivadas.
Una ecuación diferencial ordinaria (EDO) es una ecuación que contiene una función de una variable
independiente y sus derivadas.
Una EDO1 representa una función desconocida y su derivada primera en función de una sola
variable independiente. Estas son de la forma:

                                              y'=f(x,y)

La solución numérica de estas ecuaciones se aplica cuando no es posible o es muy difícil obtener la
integral de forma analítica. Conociendo la derivada y el punto de partida, es decir las condiciones
iniciales (PVI), se puede obtener la solución aproximada de la EDO 1 como un conjunto de valores
numéricos.
Los métodos numéricos que veremos en esta cátedra son de tipo unipaso:
     • Método de Euler
     • Método de Euler Modificado
     • Método de Runge-Kutta de 4to. orden
     • Método de Runge-Kutta Felhberg

Método de Euler

El método de Euler es el más intuitivo y consiste en encontrar en una serie de pasos la solución de
una ecuación diferencial de primer orden y valores iniciales conocidos para un rango de valores.
Partiendo de un valor inicial x0 y avanzando con un paso h, se pueden obtener los valores de la
solución de la siguiente manera:

                                          yk+1=yk+h·f(xk ,yk)




Ing. Carla D. Di Monno                                          Facultad de Ingeniería – UNMdP - 2020

---

<!-- Page 2 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                             Guía 2 de Trabajos Prácticos – c1_2020



Donde y es solución de la ecuación diferencial y f es la ecuación diferencial en función de las
variables independientes.

Interpretación gráfica




Del gráfico anterior vemos que a partir de un punto o valor inicial (x 0,y0) y la tangente o derivada
primera en este punto (línea roja), ambos datos conocidos, se puede aproximar el valor de la función
desconocida y en un valor de la variable independiente posterior, calculado como x 1 (x1=x0+h). El
paso h también es conocido o establecido por quien realiza el cálculo.
Entonces el método de Euler propone el siguiente esquema de cálculo:

                                   nuevo=anterior+incremento dy

donde

                                  incremento dy= derivada*paso h

dado que

pendiente (constante en el intervalo de tamaño h) = y'(x0,y0)=tg en (x0,y0)=op/ady=dy/h

Resultando
                                 nuevo=anterior+paso h*pendiente

Escribiendo para (x0,y0)
                                           y1=y0+h·f(x0 ,y0)

Generalizando




Ing. Carla D. Di Monno                                         Facultad de Ingeniería – UNMdP - 2020

---

<!-- Page 3 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                           Guía 2 de Trabajos Prácticos – c1_2020

                                       yk+1=yk+h·f(xk ,yk)
Vamos a aplicar entonces el método de Euler para resolver el ejercicio planteado:

xk+1=xk+h                     (I)
yk+1=yk+h·f(xk ,yk)

Con estas dos ecuaciones podemos obtener numéricamente el valor de la función desconocida que
resuelve la ecuación diferencial planteada. Para lo cual necesitamos x k, yk, h y f(xk ,yk). xk, yk para
k=0 son datos, h lo determina el usuario y f(x k ,yk) se obtiene despejando la derivada primera de la
ecuación diferencial dada:
                                          y'=f(x,y)=e-x - 3y

Para implementar este esquema de resolución en un programa en lenguaje FORTRAN90 es
conveniente trabajar en forma vectorizada, dado que simplifica el programa y nos permite trabajar
en una forma compacta. Entonces definimos los siguientes vectores:

   •   vector de variables    v=[v(0),v(1)]=[x,y]

   •   vector de derivadas    vd=[vd(0),vd(1)]=[1.,f(x,y)]

Cabe aclarar que vd(0)=1. siempre porque es la derivada de una variable independiente como x.
Finalmente el método de Euler planteado en (I) de forma vectorizada resulta:

                                              v=v+h*vp

A continuación se muestran partes de código FORTRAN90 que implementa lo explicado
anteriormente.

Función FORTRAN90 que representa el problema a resolver

FUNCTION vd(v)
REAL(8), DIMENSION (0:cant_ec) :: vd, v
  vd(0)=1.0 ! La derivada de la variable independiente es SIEMPRE 1
  vd(1)=exp(-v(0))-3*v(1)
END FUNCTION

!cant_ec es una variable definida como parámetro en el programa principal que representa el
!orden de la ecuación diferencial. Sirve para dejar preparado el código para EDO de orden
!superior.
!v(0) representa a la variable independiente x y v(1) a la variable dependiente y




Ing. Carla D. Di Monno                                       Facultad de Ingeniería – UNMdP - 2020

---

<!-- Page 4 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                         Guía 2 de Trabajos Prácticos – c1_2020

Subrutina FORTRAN90 que implementa el método de Euler Simple

SUBROUTINE EulerSimple(v, h)
REAL(8), DIMENSION (0:cant_ec) :: v
REAL(8) h
  v=v+h*vd(v)
END SUBROUTINE EulerSimple

!Es una subrutina interna que calcula el próximo valor de la función y se invoca desde el código
principal dentro de un ciclo DO

Finalmente se ejecuta el programa desarrollado para resolver el ejercicio con distintos valores de h a
fines comparativos, para analizar cuál es el más conveniente ya que el enunciado a priori no lo
establece.




Ing. Carla D. Di Monno                                      Facultad de Ingeniería – UNMdP - 2020

---

<!-- Page 5 -->

Análisis Numérico para Ingeniería
Ejercicio Resuelto                                        Guía 2 de Trabajos Prácticos – c1_2020

De los gráficos obtenidos se observa:
   • si se utiliza un paso grande (h=0.25) se obtienen muy pocos valores hasta el x final por lo
       que se observan quiebres en la gráfica;
   • en cada gráfica a medida que nos alejamos del punto inicial el error aumenta dado que la
       solución numérica se distancia más de la solución analítica;
   • de los distintos gráficos podemos inferir que cuando el paso h se achica la solución
       numérica se aproxima mejor a la solución analítica.

Lo mismo podemos apreciar comparando los valores en una tabla y calculando los errores absolutos
y relativos respecto a la solución analítica:


             x           y h=0.1    sol analítica       Eabs          Erel         E%
                   0            1                1            0             0           0
                 0,1     0,800000         0,822828     0,022828      0,027743    2,774313
                 0,2     0,650484         0,683771     0,033287      0,048682    4,868215
                 0,3     0,537212         0,573694     0,036482      0,063592    6,359183
                 0,4     0,450130         0,485757     0,035627      0,073343    7,334349
                 0,5     0,382123         0,414830     0,032707      0,078845    7,884523


                     x         y h=0.1     y h=0.05       y h=0.01  sol analítica
                           0          1             1             1              1
                         0,1   0,800000      0,812561      0,820923     0,822828
                         0,2   0,650484      0,668567      0,680921     0,683771
                         0,3   0,537212      0,556776      0,570490     0,573694
                         0,4   0,450130      0,468989      0,482551     0,485757
                         0,5   0,382123      0,399215      0,411815     0,414830


Conclusiones

   •   El método de Euler Simple es sencillo de implementar.
   •   Se deben usar valores pequeños de h para lograr cierta exactitud en la solución numérica, lo
       cual implica más evaluaciones en el intervalo de cálculo.




Ing. Carla D. Di Monno                                    Facultad de Ingeniería – UNMdP - 2020
