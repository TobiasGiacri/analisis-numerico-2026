set autoscale # escala los ejes automaticamente
unset log # quita la escala logaritmica
unset label # quita los titulos anteriores
set xtic auto # establece las divisiones del eje x
set ytic auto # establece las divisiones del eje y
set title "Grafico de dos Funciones"
set xlabel "x"
set ylabel "f(x)"
plot 'prueba.dat' using 1:2 title 'datos' with lines,