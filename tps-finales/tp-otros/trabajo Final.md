<!-- Source: trabajo Final.pptx -->

## Slide 1

TRABAJO FINAL
ANÁLISIS NUMÉRICO
ESTERIFICACIÓN DE FISCHER
Integrantes :
Ballester, Iván Ezequiel
Barbero, Guadalupe
Hernández, María Cecilia

---

## Slide 2

ESTERIFICACIÓN DE FISCHER
La Esterificación de Fischer se puede expresar de la siguiente manera:
CH
3
COOH + C
2
H
5
OH ↔ CH
3
COOC
2
H
5
+ H
2
O
H               OH                   E                W
H: ácido carboxílico, en este caso ácido acético
OH: alcohol, en este caso etanol
E: éster, en este caso etanoato de etilo
W: agua

---

## Slide 3

PROBLEMA
Calcular las concentraciones finales de cada uno de los reactivos y productos en función del tiempo, a partir de las siguientes condiciones iniciales:
[H] = 4 mol/L
[OH] = 10.8 mol/L
[W] = 18 mol/L
[E] =0 mol/L

---

## Slide 4

Velocidad directa: r= kd.[H].[OH]   con    kd=0,000476 L/mol*min
Velocidad inversa: r= ki[E][W]        con     ki=0,000163 L/mol*min
El balance para los reactivos es:
ki*[E]*[W]-kd*[H]*[OH]=d[reactivo]/dt
El balance para los productos es:
kd*[H]*[OH]-ki*[E]*[W]=d[producto]/dt
La cinética de la reacción reversible se expresa mediante las siguientes ecuaciones de velocidad:

---

## Slide 5

Planteo de los vectores V y V prima que se utilizarán en todos los programas.

---

## Slide 6

RESOLUCIÓN DE
EDO-PVI
:
Se propone hacer un análisis de los métodos desde dos perspectivas diferentes:
1) Se resuelve con la misma tolerancia e igual valor de paso (h) inicial, con ajuste de paso, por cada método y se compara el gasto computacional de cada uno.
2) Se adopta Runge-Kutta 4 como método más eficiente para este problema.

---

## Slide 7

PERSPECTIVA 1
EULER SIMPLE
Iteraciones: 147
H final: 6.25
EULER MODIFICADO
Iteraciones: 37
H final: 25
Resultados con Tolerancia = 0.001 y H inicial = 50 minutos:
EULER MEJORADO
Iteraciones: 37
H final: 25
RK4
Iteraciones: 9
H final: 100
RKF
Iteraciones: 5
H final: 196.207

---

## Slide 8

Euler Simple
Iteraciones: 147
h final: 6.25

---

## Slide 9

Euler Modificado
Iteraciones: 37
h final: 25

---

## Slide 10

Euler Mejorado
Iteraciones: 37
h final: 25

---

## Slide 11

RK4
Iteraciones: 9
h final: 100

---

## Slide 12

RKF
Iteraciones: 5
h final: 196.207

---

## Slide 15

PERSPECTIVA 2
Comparación Euler simple con Runge-Kutta
h=50 minutos

---

## Slide 16

Resultados de las concentraciones de reactivos y productos para cada tiempo:

---

## Slide 17

Error relativo de los resultados obtenidos con Euler Simple respecto a los obtenidos con RK4:

---

## Slide 18

Comparación Euler Mejorado con Runge-Kutta
h=50 minutos

---

## Slide 19

Resultados de las concentraciones de reactivos y productos para cada tiempo:

---

## Slide 20

Error relativo de los resultados obtenidos con Euler Mejorado respecto a los obtenidos con RK4:

---

## Slide 21

Comparación Euler Mejorado con Runge-Kutta
h=50 minutos

---

## Slide 22

Resultados de las concentraciones de reactivos y productos para cada tiempo:

---

## Slide 23

Error relativo de los resultados obtenidos con Euler Mejorado respecto a los obtenidos con RK4:

---

## Slide 24

Comparación de errores relativos entre los distintos métodos con respecto a RK4:

---

## Slide 25

MÍNIMOS CUADRADOS
Objetivo: Obtener a partir de datos experimentales un polinomio para poder estimar la concentración de cada reactivo y producto a lo largo del tiempo de reacción y poder comparar con las curvas obtenidas luego de la aplicación de los métodos de resolución de EDO-PVI

---

## Slide 26

Elección del grado del polinomio
Grado: 1
Varianza: 0.087927
RMS: 0.287492

---

## Slide 27

Grado: 2
Varianza:
0.010184
RMS:
0.096794

---

## Slide 28

Grado: 3
Varianza:  0.002084
RMS: 0.043303

---

## Slide 29

Grado: 4
Varianza: 0.001062
RMS: 0.030566

---

## Slide 30

Grado: 5
Varianza: 0.000957
RMS: 0.028686

---

## Slide 31

Grado: 6
Varianza: 0.000979
RMS: 0.028678
La varianza aumenta por lo que elegimos el polinomio de grado 5

---

## Slide 32

Comparamos los polinomios obtenidos de cada reactivo y producto con las curvas obtenidas luego de la aplicación de los métodos de resolución de EDO-PVI.
Se
usó
el método de Runge-Kutta 4
H fijo=10 minutos

---

## Slide 33

P(X) = 4.00 − 0.02 X + 9.67*10
-5
X
2
− 2 .74*10
-7
X
3
+ 4.22*10
-10
X
4
− 2.6*10
-13
X
5

---

## Slide 34

P(X) = 10.79 − 2.08*10
-2
X + 9.88*10
-5
X
2
- 2.84*10
-7
X
3
+ 4.46*10
-10
X
4
- 2.8*10
-13
X
5

---

## Slide 35

P(X) = 4.54*10
-3
+ 1.96*10
-2
X - 7.89*10
-5
X
2
+ 1.59*10
-7
X
3
- 1.38*10
-10
X
4
+ 2*10
-14
X
5

---

## Slide 36

P(X) = 18 − 2.02*10
-2
X - 8.93*10
-5
X
2
+2.18*10
-7
X
3
- 2.74*10
-10
X
4
+ 1.3*10
-13
X
5

---

## Slide 37

Preguntas…
