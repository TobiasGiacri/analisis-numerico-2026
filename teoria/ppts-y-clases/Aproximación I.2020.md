<!-- Source: Aproximación I.2020.pdf -->

<!-- Page 1 -->

Análisis Numérico para Ingeniería




 APROXIMACIÓN DE FUNCIONES




Ing. Carla D. Di Monno

---

<!-- Page 2 -->

Aproximación de funciones


     Problema: estimar valores intermedios entre datos definidos
     por puntos        Aproximar función dada en forma discreta
     (puntos datos) con función continua




     Función aproximante: sencilla            polinomio


     Criterio de aproximación:

         
             Interpolación           polinomio interpolante que pasa
             por los nodos
                                                f(x i )  p n (x i )
             
                 Spline Cúbico

         
             Mínimos Cuadrados

    21/05/20                     Ing. Carla D. Di Monno                2

---

<!-- Page 3 -->

Aproximación de funciones

       •

●
    Unicidad del polinomio aproximante

    Dado n+1 puntos, hay uno y sólo un polinomio de grado n que
    pasa a través de todos los puntos.

●
    Interpolación y extrapolación

    Encontrar polinomio único de n-ésimo grado que ajuste los
    n+1 puntos.
    La extrapolación consiste en estimar un valor de la función fuera
    del dominio de los valores conocidos usando el polinomio
    interpolante. El error puede ser muy grande, dado que la curva
    real puede diverger fácilmente de la predicción



    21/05/20                  Ing. Carla D. Di Monno               3

---

<!-- Page 4 -->

Aproximación de funciones | Métodos de Interpolación


     Aplicación directa del criterio        para n grandes el sistema
     resulta mal condicionado, por lo tanto no es buen método para
     hallar los coeficientes del polinomio.


     Newton Ascendente


     Newton Descendente              nodos equiespaciados


     Lagrange                        nodos no equiespaciados


     Newton Divididas


     Spline cúbico           aproximación suave polinómica
     segmentaria (divido intervalo de aproximación y construyo
     polinomios de grado 3 diferentes, en general, en cada
     subintervalo). Copia la forma.

    21/05/20                   Ing. Carla D. Di Monno               4

---

<!-- Page 5 -->

Aproximación de funciones | Ejemplo

Dada la siguiente tabla de valores encuentre el polinomio interpolante

                                 X        Y
                                 0 0.25
                                                  Busco polinomio de grado 3
 Nodos equiespaciados            2    0.6         que pase por los 4 puntos.
                                 4    0.9
                                 6        1

1) Aplicación directa del criterio            f(x i )  p n (x i )
P3(x)=a0+a1*x+a2*x^2+a3*x^3                         Resolvemos S.E.L
                                                         A.X=B
       1   0    0    0               0.25                   0.25     a0
       1   2    4    8               0.6                   0.1625    a1
A=                          B=                      X=
       1   4   16   64               0.9                   0.0125    a2
       1   6   36   216               1                    -0.0031   a3

21/05/20                      Ing. Carla D. Di Monno                           5

---

<!-- Page 6 -->

Aproximación de funciones | Ejemplo

2) Por el Método de Newton Divididas

       A0     A1              A2                        A3
Pn(x)=f(x0)+f(x0,x1)(x−x0)+f(x0,x1,x2)(x−x0)(x−x1)+f(x0,x1,x2,x3)(x−x0)(x−x1)(x−x2)


               x         y = A0         A1           A2           A3
               0          0,25        0,175       -0,00625    -3,125E-3

               2           0,6         0,15        -0,025
               4           0,9         0,05
               6            1


POLINOMIO RESULTANTE POR AMBOS MÉTODOS

           P3(x)=0.25+0.1625*x+0.0125*x^2-0.003125*x^3


21/05/20                            Ing. Carla D. Di Monno                            6

---

<!-- Page 7 -->

Aproximación de funciones | Código

   Núcleo subrutina que genera coeficientes de Newton Div.




Núcleo subrutina para calcular el valor del polinomio de Newton
en un punto

aux=1.
nwdiv=y(1)

do i=2,n
    aux=aux*(var-x(i-1))
    nwdiv=y(i)*aux+nwdiv
end do

21/05/20                   Ing. Carla D. Di Monno                 7

---

<!-- Page 8 -->

Aproximación de funciones | Código


Núcleo subrutina que genera coeficientes de Newton Ascendente




Núcleo subrutina que genera coeficientes de Newton Descendente




21/05/20                  Ing. Carla D. Di Monno                 8

---

<!-- Page 9 -->

Aproximación de funciones | Método de Lagrange


             n                            n           n          (x - x i )
pn (x) =    k =0   Lk (x) f( x k ) =    k =0   [   i=0 ik               ] yk
                                                                (x k - xi)

Ver ejemplo de aplicación Clase 9 de Teoría

Núcleo subrutina interpolación por Lagrange en un punto




21/05/20                       Ing. Carla D. Di Monno                              9

---

<!-- Page 10 -->

Aproximación de funciones | Spline Cúbico

A > cantidad de puntos  >grado polinomio (naturaleza
oscilatoria)

Alternativa: dividir el intervalo de aproximación y construir un
polinomio diferente (en general) en cada intervalo.

Dada una función f definida en [a,b], y un grupo de nodos
a = x0 < x1 < ... < xn = b , se denomina Polinomio Cúbico
Interpolante Spline o trazador cúbico al polinomio denotado Pk,
en el subintervalo [xk ,xk+1], para cada k=0, 1, … n-1.




21/05/20                   Ing. Carla D. Di Monno            10

---

<!-- Page 11 -->

Aproximación de funciones | Spline Cúbico
Satisface las siguientes condiciones:

(I)Criterio de interpolación: polinomio interpolante pasa por todos
los puntos datos

       P k (xk)= f(xk) k=0, 1, …, n-1 y P n-1 (xn)= f(xn)
(II) Continuidad en los nodos interiores:

             Pk (xk+1) = Pk+1 (xk+1) k=0, 1, …, n-2
(III) Derivabilidad en los nodos interiores (igual pendiente):

             P’k(xk+1) = P’k+1 (xk+1) k=0, 1, …, n-2
(IV) Continuidad de la primera derivada para conservar concavidad
en la vecindad de los nodos internos:

            P’’k (xk+1) = P’’k+1 (xk+1) k=0, 1, …, n-2
 21/05/20                     Ing. Carla D. Di Monno             11

---

<!-- Page 12 -->

Aproximación de funciones | Spline Cúbico

Además dicha función debe satisfacer alguna de las siguientes
condiciones de frontera o borde :

i. FRONTERA LIBRE o NATURAL

                   P0’’(x0) = Pn-1’’(xn) = 0


ii. FRONTERA SUJETA

            P0’(x0) = f ’(x0) y Pn-1’(xn) = f ’(xn)




21/05/20                  Ing. Carla D. Di Monno          12

---

<!-- Page 13 -->

Spline Cúbico | Ejemplo de aplicación

                Trayectoria de una ruta
  Imagen satelital ruta




                                       Puntos tomados por GPS
21/05/20                  Ing. Carla D. Di Monno            13

---

<!-- Page 14 -->

Spline Cúbico | Ejemplo de aplicación

                      Planteo directo


  Expresiones Generales




21/05/20                 Ing. Carla D. Di Monno    14

---

<!-- Page 15 -->

Spline Cúbico | Ejemplo de aplicación

Procedimiento de Cálculo

1.Los valores de ak y hk se obtienen a partir de los
datos y con ellos se arma el sistema anterior.

           Pk(xk) = ak = f(xk) => ak es dato
           hk= xk+1- xk => hk es dato

               k          x             f(x)=a          h
               0         415              450           80
               1         495              460           65
               2         560              560           30
               3         590              450


21/05/20                       Ing. Carla D. Di Monno        15

---

<!-- Page 16 -->

Spline Cúbico | Ejemplo de aplicación

2.Resolviendo el sistema tri-diagonal planteado, se
obtienen los valores de ck.
1        0              0         0  c0                     0                   
80 2  80  65        65        0   c   3  560  520   3  520  450 
                                       1    65              80                
0        65       2  65  30  30 c2   303  450  560   653  560  520 
                                                                                
 0       0              0        1       c
                                       3                     0                   
1   0       0    0  c0          0      
80 290 65 0   c    0.7788 
                    1                           c0   0 
 0 65 190 30 c2   12.8462                         c   0.0135 
                                                   1                
0   0       0    1  c3          0      
                                                        c2   0.0722
                                                                           
                                                         c
                                                         3           0     

21/05/20                           Ing. Carla D. Di Monno                       16

---

<!-- Page 17 -->

Spline Cúbico | Ejemplo de aplicación
3.Con los valores de ak, hk y ck se calculan los valores
de bk según la expresión vista anteriormente:

                                                  b0  0.5150
                                                  b1  1.5952
                                                  b2  2.2220
4.Con los valores de ck y hk se calculan los valores
de dk según la expresión vista anteriormente:
                                    d 0  0.000056
                                           d1  0.00044
                                           d 2  0.000802



21/05/20                 Ing. Carla D. Di Monno                  17

---

<!-- Page 18 -->

Spline Cúbico | Ejemplo de aplicación

Resolviendo para los 4 puntos dados por GPS con
planteo resuelto a mano




  P0  x   450  0.5148  x  415  0.0000  ( x  415) 2  0.00056   x  415
                                                                                    3


  P1 x   520  1.5952   x  495  0.0135  ( x  495) 2  0.000440   x  495
                                                                                       3


  P2 x   560  2.2220   x  560  0.07223  ( x  560) 2  0.000803  x  560
                                                                                           3




21/05/20                             Ing. Carla D. Di Monno                                18

---

<!-- Page 19 -->

Spline Cúbico | Ejemplo de aplicación

Resolviendo para los 23 puntos dados por GPS




  21/05/20                 Ing. Carla D. Di Monno    19

---

<!-- Page 20 -->

Spline Cúbico | Ejemplo de aplicación




21/05/20                 Ing. Carla D. Di Monno    20

---

<!-- Page 21 -->

Aproximación de funciones | Mínimos Cuadrados

Para datos con errores sustanciales (medidas físicas) la
interpolación polinomial es inapropiada. Debo obtener función de
aproximación que se ajuste a la tendencia general de los datos o la
forma, sin coincidir necesariamente en los puntos.

Criterio: Se busca minimizar la siguiente función

                             M                           M
  F (a0 , a1 , ⋯ , an )   ( yk  p ( xk ))      2          2
                                                                k
                            k 1                         k 1




 21/05/20                   Ing. Carla D. Di Monno                  21

---

<!-- Page 22 -->

Aproximación de funciones | Mínimos Cuadrados

Se debe derivar la función con respecto a cada uno de los
coeficientes desconocidos del polinomio e igualarlos a cero
(minimizo).

             F
                  0    para      i  0,1,2,....., n
              ai
Obtengo sistema de ecuaciones lineales cuyas incógnitas son los
coeficientes.

  n         M              M

 j k
 a (
 j 0
     x j i
            ) 
            k 1
                 k k;
                 y x i

                          k 1
                                               i  0,1,2,..., n



 21/05/20                   Ing. Carla D. Di Monno                22

---

<!-- Page 23 -->

Aproximación de funciones | Mínimos Cuadrados

Para elegir la aproximación óptima elegimos el criterio de varianza
mínima (dispersión mínima de datos):
                                         M

                                        k
                                        ε 2


                  σ 2 (n)              k 1
                                  M  n 1
M: cantidad de puntos
N: grado del polinomio de aproximación


Método de naturaleza predictiva, que muestra la tendencia de
comportamiento de un gran volumen de datos físicos o químicos
que deseo caracterizar. Para modelo sencillo, polinomio de grado
bajo.


 21/05/20                   Ing. Carla D. Di Monno              23

---

<!-- Page 24 -->

Aproximación de funciones | Mínimos Cuadrados

    ALGORITMO PARA IMPLEMENTAR MÍNIMOS CUADRADOS

●
  Introducir grado del polinomio aproximante (n)
●
  Introducir el número de datos (m)
●
  Si n>m+1, mensaje de error. Si n<=m+1, continuar.
●
  Calcular elementos del sistema normal en forma de matriz
  aumentada.
●
  Usar la matriz aumentada para determinar los coeficientes
  mediante algún método de eliminación (vistos para el Primer
  Parcial, Guía Nº3).
●
  Imprimir coeficientes.




    21/05/20                Ing. Carla D. Di Monno              24

---

<!-- Page 25 -->

Muchas gracias por su atención!




21/05/20     Ing. Carla D. Di Monno   25
