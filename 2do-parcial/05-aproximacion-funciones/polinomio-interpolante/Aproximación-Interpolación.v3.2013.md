<!-- Source: Aproximación-Interpolación.v3.2013.pptx -->

## Slide 1

Facultad
de Ingeniería,
UNMdP
ANÁLISIS
NUMÉRICO PARA INGENIERÍA
Aproximación de funciones
Interpolación y Mínimos Cuadrados
Ing
. Carla
D.
Mana

---

## Slide 2

Aproximación de funciones
INTERPOLACIÓN
Es de gran importancia en el campo de la ingeniería, ya que al consultar fuentes de información presentadas en forma tabular, es común no encontrar el valor buscado como un punto en la tabla.
Se relaciona con los métodos de integración, derivación, etc.
08/11/2013
2
Ing. Carla D. Mana - carladmana@fi.mdp.edu.ar

---

## Slide 3

PROCESOS EN PLANTAS QUÍMICAS
08/11/2013
Ing. Carla D. Mana - carladmana@fi.mdp.edu.ar
3

---

## Slide 4

PROCESOS EN PLANTAS QUÍMICAS
Rendimiento del proceso en función de variables de trabajo (T, P, etc.).
Selección de bombas en función de la potencia de trabajo del sistema.
Concentración de reactivos y productos en función del tiempo o longitud, según el tipo de reactor.
Modelos de crecimiento poblacional para cinéticas microbianas (Industrias de Alimentos).
Otros.
08/11/2013
Ing. Carla D. Mana - carladmana@fi.mdp.edu.ar
4

---

## Slide 5

Problema:
estimar  valores intermedios entre datos definidos por
puntos

Aproximar
función en forma discreta con función continua
Función
aproximante
:
polinomio (sencilla)
Criterio:
aproximación por
interpolación

polinomio
interpolante
que pasa por los nodos
08/11/2013
5
Ing. Carla D. Mana - carladmana@fi.mdp.edu.ar

---

## Slide 6

Unicidad del polinomio
aproximante
Dado n+1 puntos,
hay uno y sólo un polinomio de grado n que pasa a través de todos los puntos.
Interpolación y extrapolación
Encontrar polinomio  único de n-
ésimo
grado que ajuste  los n+1 puntos.
La
extrapolación
consiste en estimar un valor de la función fuera del dominio de los valores conocidos usando el polinomio
interpolante
. El error puede ser muy grande, dado que la curva real puede
diverger
fácilmente de la predicción.
08/11/2013
6
Ing. Carla D. Mana - carladmana@fi.mdp.edu.ar

---

## Slide 7

Métodos asociados
Aplicación directa del criterio

para n grandes el sistema resulta mal condicionado, por lo tanto no es buen método para hallar los coeficientes del polinomio.
Newton Ascendente		 nodos
equiespaciados
Newton Descendente
Lagrange
nodos no
equiespaciados
Newton Divididas
Spline
cúbico

aproximación suave
polinómica
segmentaria (divido intervalo de aproximación y construyo polinomios de grado 3 diferentes, en general, en cada
subintervalo
). Copia la forma.
08/11/2013
7
Ing. Carla D. Mana - carladmana@fi.mdp.edu.ar

---

## Slide 8

Ejemplos
X
Y
0
0.25
2
0.6
4
0.9
6
1
08/11/2013
Ing. Carla D. Mana - carladmana@fi.mdp.edu.ar
8
Nodos
equiespaciados
Aplicación directa del criterio
Por el método de Newton
P
n
(x)=f[x
0
]+f[x
0
,x
1
](x − x
0
)+f[x
0
,x
1
,x
2
](x − x
0
)(x − x
1
)+···
+f[x
0
,x
1
,··· ,
x
n
](x − x
0
)(x − x
1
)···(x − x
n−1
)
Busco polinomio de grado 3 que  pase por los 4 puntos.

---

## Slide 9

08/11/2013
Ing. Carla D. Mana - carladmana@fi.mdp.edu.ar
9
Núcleo código subrutina coeficientes polinomio de Newton
div
.
P
3
(x
)=0.25+0.1625*x+0.0125*x^2-0.003125*x^3
POLINOMIO RESULTANTE

---

## Slide 10

08/11/2013
Ing. Carla D. Mana - carladmana@fi.mdp.edu.ar
10
X
Y
-1
1
0
2
1
-1
2
2
Nodos
equiespaciados
Busco polinomio de grado menor o igual a 3 que  pase por los 4 puntos.
Polinomio
interpolante
de
Lagrange
Formamos los polinomios de
Lagrange
: p
0
(x), p
1
(x),p
2
(x) y p
3
(x)

---

## Slide 11

08/11/2013
Ing. Carla D. Mana - carladmana@fi.mdp.edu.ar
11
POLINOMIO RESULTANTE
P
3
(x
)=1/3*x^3-2/3*x^2-2*x^+2
Interpolamos en un punto desconocido
Núcleo código subrutina interpolación por
Lagrange
DERIVE

---

## Slide 12

08/11/2013
Ing. Carla D. Mana - carladmana@fi.mdp.edu.ar
12

---

## Slide 13

08/11/2013
Ing. Carla D. Mana - carladmana@fi.mdp.edu.ar
13
Newton Ascendente
Newton Descendente

---

## Slide 14

08/11/2013
Ing. Carla D. Mana - carladmana@fi.mdp.edu.ar
14
Ejemplo
aplicación
Spline
Cúbico
A cargo de Ezequiel
Ayarzabal
(A2)

---

## Slide 15

Aproximación de funciones
MÍNIMOS CUADRADOS
Para datos con errores sustanciales (medidas físicas) la interpolación
polinomial
es inapropiada. Debo obtener función de aproximación que se ajuste a la tendencia general de los datos o la forma, sin coincidir necesariamente en los puntos.
Criterio:
Se busca minimizar la siguiente función
08/11/2013
Ing. Carla D. Mana - carladmana@fi.mdp.edu.ar
15

---

## Slide 16

Se debe derivar la función con respecto a cada uno de los coeficientes desconocidos del polinomio e igualarlos a cero (minimizo).
Obtengo sistema de ecuaciones lineales cuyas incógnitas son los coeficientes.
08/11/2013
Ing. Carla D. Mana - carladmana@fi.mdp.edu.ar
16

---

## Slide 17

Para elegir la aproximación óptima elegimos el criterio de varianza mínima (dispersión mínima de datos):
M: cantidad de puntos
N: grado del polinomio de aproximación
Método de naturaleza predictiva, que muestra la tendencia de comportamiento de un gran volumen de datos físicos o químicos que deseo caracterizar. Para modelo sencillo, polinomio de grado bajo.
08/11/2013
Ing. Carla D. Mana - carladmana@fi.mdp.edu.ar
17

---

## Slide 18

Algoritmo para implementar Mín.
Cuad
.
Introducir grado del polinomio
aproximante
(n)
Introducir el número de datos (m)
Si n<m+1, mensaje de error. Si n>=m+1, continuar.
Calcular elementos del sistema normal en forma de matriz aumentada.
Usar la matriz aumentada para determinar los coeficientes mediante algún método de eliminación (vistos para el Primer Parcial, Guía Nº3).
Imprimir coeficientes.
08/11/2013
Ing. Carla D. Mana - carladmana@fi.mdp.edu.ar
18

---

## Slide 19

08/11/2013
Ing. Carla D. Mana - carladmana@fi.mdp.edu.ar
19
X
Y
-0.9
81
-0.7
50
-0.5
35
-0.3
27
-0.1
26
0.1
60
0.3
106
0.5
189
0.7
318
0.9
520
POLINOMIO RESULTANTE

---

## Slide 20

08/11/2013
Ing. Carla D. Mana - carladmana@fi.mdp.edu.ar
20
Método
Error
asociado
con
datos
Coincidencia
con datos
individuales
Puntos
coincidentes
exactos
Programación
Observaciones
Newton
Divididas
Pequeño
Exacta
n+1
Fácil
Para análisis exploratorios.
Sirve
para comparar resultados
con
diferentes grados.
Lagrange
Pequeño
Exacta
n+1
Fácil
(excepto
obtención
coeficientes)
Se prefiere cuando se conoce el
orden
. No requiere almacenar
diferencias
divididas finitas
. Expresión
error.
Spline
cúbico
Pequeño
Exacta
Ajuste
por
segmentos
Moderada
Continuidad. Primera y segunda
derivadas
iguales en nodos
(
condiciones de igual pendiente
y
concavidad).
Mínimos
cuadrados
Grande
Aproximada
0
Moderada
El error de redondeo se
vuelve
pronunciado en versiones de
orden
superior.
RESUMEN CARACTERÍSTICAS MÉTODOS

---

## Slide 21

Muchas gracias!!!
08/11/2013
21
Ing. Carla D. Mana - carladmana@fi.mdp.edu.ar
