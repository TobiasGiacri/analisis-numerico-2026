<!-- Source: final cande 6 de agosto 2024.docx -->

4)

Ejercicio 4:Comentario:Dos respuestas correctas y dos incorrectas.

3)

Ejercicio 3: comentario: Dos respuestas correctas y dos incorrectas.

ECUACIONES DIFERENCIALES ORDINARIAS

2)

Ejercicio 2:Comentario:1. Correcto 2. Incorrecto. No explica cómo obtuvo ese resultado.3. Incorrecto.

1.

Lo hice creando un archivo .txt con los puntos y chatgpt hizo esto:

set grid

set xlabel 'X'

set ylabel 'Y'

set title 'Gráfico con Área Sombreada'

set style line 1 lc rgb 'blue' lt 1 lw 2

set style fill solid 0.2 border -1

plot 'puntos_pintura' using 1:2 with lines linestyle 1 title 'Datos', \

'' using 1:2 with filledcurves above y=0 linestyle 1 notitle

Abri gnuplot, abri el archivo de puntos y pegue el script anterior y me grafico.
