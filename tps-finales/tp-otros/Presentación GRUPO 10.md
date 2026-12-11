<!-- Source: Presentación GRUPO 10.pptx -->

## Slide 1

RESOLUCIÓN DE UN SISTEMA ISOSTÁTICO DE VIGA
AUTORES: GARAY BALSELLS, MARÍA DEL PILAR; GARCÍA, MARIANO ENRIQUE; GARCÍA IRIART, VALENTÍN; GARMENDÍA, NICOLÁS
ASIGNATURA: ANÁLISIS NUMÉRICO PARA INGENIERÍA
PROFESORES: ÁLVAREZ, FRANCISCO; LIZARRALDE, FRANCISCO
FECHA DE ENTREGA: 24 DE DICIEMBRE DE 2020

---

## Slide 2

Marco Teórico
Se analizará el caso de un sistema de viga isostático. Este se caracteriza por poseer reacciones calculadas en base a las ecuaciones de la estática.
ΣF= 0
ΣM= 0
Es decir, tanto la sumatoria de fuerzas como de momentos en los planos (x,y,z) están igualados a cero.

---

## Slide 3

Métodos de análisis del sentido físico
Se muestra cómo a partir de los esfuerzos pueden calcularse las distribuciones de tensiones que actúan sobre las secciones de las diferentes piezas de la estructura .
Por otra parte, es posible ver cómo los esfuerzos causan la deformación de las rebanadas, dando lugar a la deformación de las piezas, y por ende, a los movimientos de la estructura

---

## Slide 5

Objetivos
Obtener las reacciones de vínculo en los apoyos de una viga
Obtener la ecuación del momento aplicado a la viga
Resolver la ecuación elástica de forma:

---

## Slide 6

Métodos a utilizar
Métodos de resolución de EDO-PVI:
Euler Simple
Euler Modificado (Heun)
Runge-Kutta 4 (RK4)

---

## Slide 7

Resolución del Enunciado
Condiciones de la viga
Datos a utilizar
Obtención de resultados y resolución de la ec. elástica

---

## Slide 8

Procedimiento de Resolución (Manual)
El proceso secuencial consiste en, a partir de la geometría de la estructura y de la definición de las acciones:
Cálculo de reacciones, estableciendo las condiciones de equilibrio de la estructura
Cálculo de esfuerzos
Cálculo de la deformación de las piezas a partir de las ecuaciones de comportamiento de la viga

---

## Slide 9

Declaración de Vectores (EDO-PVI)
Vector de variables
v(0)= 0.  “x”      v(1)= 0.  “y”      v(2)=0. “y´”
Vector de derivadas
vd(0) =1.  “x´”                           vd(1)= v(2) “y´”
vd(2)= (M/(I*E)) * (1.+(v(2))**2.) ** (3./2.)  “y´´”

---

## Slide 10

Ejemplo Genérico

---

## Slide 11

Datos Utilizados
Mz
= F.* (v(0)-xf/2) N*m (Momento variable en base a la posición)
Longitud
de la viga: 4 m
Módulo de Young
Acero:  1.1E10 kgf/m^2         Bronce:   1.2E10 kgf/m^2           Hormigón: 2.7E9 kgf/m^2
Momento de Inercia
Acero:  4E-7 kg*m^2              Bronce:   4.3E-7 kg*m^2             Hormigón: 5.6E-7 kg*m^2

---

## Slide 12

Euler Simple (Hormigón)

---

## Slide 13

Euler Modificado (Hormigón)

---

## Slide 14

Runge Kutta 4 (Hormigón)

---

## Slide 15

Euler Simple (Bronce)

---

## Slide 16

Euler Modificado (Bronce)

---

## Slide 17

Runge Kutta 4 (Bronce)

---

## Slide 18

Euler Simple (Acero)

---

## Slide 19

Euler Modificado (Acero)

---

## Slide 20

Runge Kutta 4 (Acero)

---

## Slide 21

En detalle la deformación máxima aproximada para cada elemento:
Acero:
y=-2.27E-3 m
Bronce:
y=-1.94E-3 m
Hormigón:
y= -6.61E-3 m
Con una tolerancia de 0.005 y un paso h de 0.001

---

## Slide 22

Conclusión
Comparación en base a datos
Comparación de métodos

---

## Slide 23

Alternativas
Softwares aplicables a los métodos y/o al enunciado:
Matlab
midas Gen (Diseño para Edificios y Estructuras Generales)
ETABS (Análisis estructural)

---

## Slide 24

ETABS

---

## Slide 25

MUCHAS GRACIAS POR SU ATENCIÓN!!!
