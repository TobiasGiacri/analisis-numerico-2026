<!-- Source: Estudio de esfuerzos (1).pptx -->

## Slide 1

Sistema
de
Suspensión
de
Automotor
Estudio de Desplazamientos

---

## Slide 2

El sistema de suspensión de un vehículo es el conjunto de componentes mecánicos que unen la parte suspendida del vehículo con la superficie rodante, con el objetivo primordial de mantener siempre el contacto de la rueda con el
terreno.
Introducción

---

## Slide 3

A partir  del planteo dinámico analítico llegamos a las ecuaciones que lideran nuestro sistema simplificado.
m1
M
asa
no suspendida del sistema (asociada a cada rueda
).
m2
M
asa
suspendida del sistema (correspondiente a un cuarto de auto
).
k1
C
onstante
de rigidez del
neumático.
k2
Constante de rigidez del sistema de suspensión
.
b
Constante
de amortiguamiento del sistema de
suspensión
y1
Posición de la masa 1.
y2
Posición de la masa 2.
y0
Variación
de la altura del terreno.
Solución Analítica
𝒎
𝟏
𝒚
𝟏
+
𝒌
𝟏
𝒚
𝟏
−
𝒚
𝟎
+
𝒌
𝟐
𝒚
𝟏
−
𝒚
𝟐
+
𝒃
𝒚
𝟐
−
𝒚
𝟏
=
𝟎
𝒎
𝟐
𝒚
𝟐
+
𝒌
𝟐
𝒚
𝟐
−
𝒚
𝟏
+
𝒃
𝒚
𝟏
−
𝒚
𝟐
=
𝟎

---

## Slide 4

Sistema de cuatro ecuaciones diferenciales de
primer orden
Implementación con Vectores

---

## Slide 5

Diseño y Análisis del Programa

---

## Slide 6

Programa

---

## Slide 7

Función
V_prima

---

## Slide 15

AUMENTO EN LA CONSTANTE DE AMORTIGUAMIENTO

---

## Slide 16

AUMENTO DE RIGIDEZ DEL NEUMATICO

---

## Slide 17

DISMINUCION DE RIGIDEZ DEL SISTEMA DE SUSPENSION

---

## Slide 18

AUMENTO DE LA MASA SUSPENDIDA
