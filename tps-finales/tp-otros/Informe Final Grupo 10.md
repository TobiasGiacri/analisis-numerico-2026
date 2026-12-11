<!-- Source: Informe Final Grupo 10.docx -->

Resolución de un Sistema Isostático de Viga

Autores: Garay Balsells, María del Pilar; García, Mariano Enrique; García Iriart, Valentín; Garmendía, Nicolás

Asignatura: Análisis Numérico para Ingeniería

Profesores: Álvarez, Francisco; Lizarralde, Francisco

Fecha de entrega: 21 de diciembre de 2020

Índice

Introducción

Marco Teórico

Objetivos

Introducción

Marco Teórico

Las estructuras isostáticas son aquellas que sus reacciones pueden ser calculadas con las ecuaciones de la estática:

ΣF= 0

ΣM= 0

Es decir, la sumatoria de las fuerzas en los planos (x, y, z) es igual a cero y la sumatoria de los momentos en los planos (x, y, z) es igual a cero.

Viga Isostática

CaracterísticasFlexión teórica de una viga apoyada-articulada sometida a una carga distribuida uniformemente.

El esfuerzo de flexión provoca tensiones de tracción y compresión, produciéndose las máximas en el cordón inferior y en el cordón superior respectivamente, las cuales se calculan relacionando el momento flector y el segundo momento de inercia. En las zonas cercanas a los apoyos se producen esfuerzos cortantes. También pueden producirse tensiones por torsión, sobre todo en las vigas que forman el perímetro exterior de un forjado.

Los datos a tener en cuenta son:

La carga (el peso y su distribución en la viga)

La longitud de la viga

Las incógnitas son:

Las reacciones (R)

El cortante (V)

La flexion (M)

(DICEN DE METER LA DEFINICIÓN DE ESTO????)

Ventajas de las estructuras isostáticas

Las principales ventajas son su peso ligero y su alta resistencia a la corrosión. Se usa para revestimientos.

Desventajas de las estructuras isostáticas

Si los cálculos de una sección (viga), marco, etc... falla, la estructura se viene abajo al contrario con las hiperestáticas tienen una reserva para alcanzar el mecanismo de seguridad.

En otras palabras mas simples, Las vigas isostaticas, son aquellas que solo tienen dos apoyos y están libremente apoyadas sobre estos.

Objetivos

Obtener las reacciones de vínculo en los apoyos de una viga simplemente apoyada o empotrada

Obtener la ecuación del momento aplicado a lo largo de la viga

Resolver la ecuación de la elástica, dada por la siguiente ecuación diferencial:

Métodos a utilizar

Se utilizarán los métodos numéricos vistos en la materia a lo largo del cuatrimestre. Específicamente serán empleados los métodos de resolución de EDO-PVI, principalmente el método de Runge-Kutta………… (METERLE LA DATA DEL MÉTODO)

Resolución del Enunciado

Planteo del problema

En el ejemplo desarrollado se tomó una viga apoyada: sobre una viga hay una carga con una distribución de fuerza y en los 2 extremos de la viga hay 2 fuerzas apuntando en el mismo sentido de forma vertical. A su vez la viga está sobre 2 apoyos, uno móvil y el otro estático. Como lo mencionado anteriormente, el objetivo es en base a las condiciones del problema, obtener las reacciones de vínculo en la viga y el momento aplicado a largo de ella.

Para este ejemplo en particular serán usados los siguientes datos:

Fuerza en el extremo izquierdo (x = 0m): 8 kgf

Fuerza en el extremo derecho (x = 5m): 10 kgf

Distribución de fuerza de la carga: 5 kgf/m y longitud de la carga: 3m

Longitud de la viga: 5m

Fuerza del apoyo estático (x = 1m): 14.834 kgf

Fuerza del apoyo móvil (x = 4m): 18.166 kgf

(ACÁ ESCRIBIR COMO SE OBTENDRÍA LO DEL MOMENTO Y LAS REACCIONES DE VINCULO)………………..

(METER EL VECTOR DE DERIVADAS EN BASE A LA ECUACIÓN ELASTICA PARA PODER METERLO EN EL GEANY)
