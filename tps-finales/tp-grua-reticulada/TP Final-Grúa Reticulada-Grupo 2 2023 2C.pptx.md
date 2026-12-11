<!-- Source: TP Final-Grúa Reticulada-Grupo 2 2023 2C.pptx -->

## Slide 1

Trabajo Final Análisis
Numérico
Grúa reticulada
Grupo 2
Integrantes:
Botto, Magdalena
Magliotti Mendiburu, Gian Franco
Nigro, Maite
Verón, Francisco

---

## Slide 2

Contenidos
01
INTRODUCCIÓN
Y OBJETIVOS
Presentación
del problema
02
03
04
ANÁLISIS DE LA GRÚA TORRE
Análisis mecánico y numérico
CASOS PLANTEADOS
Desarrollo numérico de casos hipotéticos planteados
CONCLUSIONES

---

## Slide 3

INTRODUCCIÓN Y OBJETIVOS
¿Cuales son los objetivos principales del trabajo?
¿En que se basa la grúa torre? ¿Para que se utiliza? ¿Cuales son sus componentes principales?
¿Porque es tan importante analizar su comportamiento mecánico?

---

## Slide 4

02.
ANÁLISIS
DE LA
GRÚA
TORRE
02.1
ANÁLISIS
MECÁNICO
DE LA
GRÚA
TORRE
02.2
ANÁLISIS
NUMÉRICO
DE LA
GRÚA
TORRE

---

## Slide 5

02.1
ANÁLISIS
MECÁNICO
∑M = 0

---

## Slide 6

02.1
ANÁLISIS
MECÁNICO
P
cp
*δ
cp´
+ P
c
*δ
cp
–
T
sen(β)* δ
cp´
+
T
sen(α)* δ
t
– P
p
*δ
p
– P
c
*δ
c
= 0
T = (
P
p
*δ
p
+ P
c
*δ
c
-
P
cp
*δ
cp´
- P
c
*δ
cp
) / (sen(α)* δ
t
- sen(β)* δ
cp´
)

---

## Slide 7

02.2 ANÁLISIS NUMÉRICO
Cada punto de encuentro de barras lo denominamos NODO
En cada nodo planteamos sumatoria de fuerzas igualada a cero
Consideramos los siguientes datos de nuestra
grúa
Longitud de la pluma: 50m
Cantidad de nodos: 44
Peso de cada contra peso: 2900 kg
Peso de la pluma: 15130 kg

---

## Slide 8

02.2
ANÁLISIS
NUMÉRICO
Considerando la siguiente
numeración
de nodos y barras, obtenemos una matriz de 88x88 con naturaleza rala. Nuestras
incógnitas
son los valores (en el eje x y en el eje y) de las fuerzas que
actúan
sobre los nodos

---

## Slide 9

02.2
ANÁLISIS
NUMÉRICO

---

## Slide 10

03. CASOS PLANTEADOS
Elección
de
método
de
resolución
CASO 1. Tensión en el medio de la pluma con carga máxima en extremo derecho
CASO 2. Tensión en el medio de la pluma con carga máxima en el medio
CASO 3. Mayor carga en el medio con
tensión
a la izquierda
CASO 3 BONUS. Mayor carga en el medio con
tensión
justo encima

---

## Slide 11

Cantidad de operaciones
- Refinamiento
D
irecto:
(O) n
3
/3                                      -
Errores por redondeo
Indirecto:
(O) n
2
Indirecto en matrices ralas:
(O) n         -
Ajuste de
precisión
ELECCIÓN
DE
MÉTODO
DE
RESOLUCIÓN
MÉTODOS
Directos vs Indirectos

---

## Slide 12

Divergencia al intentar resolver por el
método
indirecto Gauss-Seidel
ELECCIÓN DE MÉTODO DE RESOLUCIÓN
Técnicas
de pivoteo
Condición
suficiente
⅀ j=1,j!=in  A[i,j]   < A[i,i]

---

## Slide 13

ELECCIÓN DE MÉTODO DE RESOLUCIÓN
Metodos de eliminacion
Metodos de factorizacion
Gauss
Crout
Gauss-Jordan
Doolittle
Thomas
Cholesky
Descartamos Thomas porque nuestra matriz NO era tridiagonal.
Aprovechando los módulos desarrollados en la materia, resolvimos los diferentes casos por medio de Gauss, Gauss-Jordan, Crout y Doolittle.
Los resultados entre
métodos
no
varían
ya que todos son directos.

---

## Slide 14

CASO 1.
Tensión en el medio de la pluma con carga máxima en extremo derecho

---

## Slide 15

CASO 1
Carga
máxima
de 8800 kg en el nodo 44
T
ensión:
nodo 25
C
ontrapesos de 2900 kg:
3
Fuerza
máxima
:
barra
10
con un valor de
9053170.25 N.
La
fuerza en la unión pluma-torre
(nodo 0):
Eje x: -1409796.78 N
Eje y: 154219.10 N

---

## Slide 16

CASO 2.
Tensión en el medio de la pluma con carga máxima en el medio

---

## Slide 17

CASO 2
Carga máxima de 8800 kg en el nodo 30
Tensión: nodo 25
Contrapesos de 2900 kg: 3
F
uerza máxima
:
barra
10
con un valor de
5682419,19 N.
Fuerza en la unión pluma-torre
(nodo 0) :
Eje x:
-1054668 N
Eje y:
55637,74 N
No se encontraron barras débiles

---

## Slide 18

CASO 3A. Mayor carga
en el medio con tensión a la izquierda

---

## Slide 19

CASO 3A
Carga máxima de 12920 kg en el nodo 30
Tensión: nodo 25
Contrapesos de 2900 kg: 3
F
uerza máxima:
barra
10
(
nodo 5)
con un valor de
9129778,22
N.
Fuerza en la unión pluma-torre
(nodo 0):
Eje x:-1417867,88 N
Eje y: 115298,74 N
Barra
débil
: barra del nodo 10
Se
encontró
que el peso
máximo
que soporta la
grúa
es de 12919 kg

---

## Slide 20

CASO 3 BONUS. Mayor carga
en el medio con tensión justo encima

---

## Slide 21

CASO 3B
Carga de 12920 kg en el nodo 30
Tensión: nodo 29
Contrapesos de 2900 kg: 3
F
uerza máxima
:
barra
10
(
nodo 5)
con un valor de
8934417,12
N.
La
fuerza en la unión pluma-torre
(nodo 0):
Eje x: -1405925,65 N
Eje y:
60054,89
N
No se encontraron barras
débiles

---

## Slide 22

04. CONCLUSIÓN
Conclusión
general
Importancia del uso de los
métodos
numéricos
Simplificación
de ejercicios
Algoritmos que nos facilitan la
resolución
de problemas
Conclusión
relacionada a nuestro
proyecto
Parámetros
estratégicos
Facilidad para evaluar diferentes situaciones y posibilidades
Un
único
código
que no alteramos

---

## Slide 23

Fin de la
presentación
Muchas gracias! Estamos abiertos a cualquier duda relacionada a la
presentación
