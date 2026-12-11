set autoscale # escala los ejes automaticamente
set grid
unset log # quita la escala logaritmica
unset label # quita los titulos anteriores
set xtic auto # establece las divisiones del eje x
set ytic auto # establece las divisiones del eje y

set title "grafico"
set xlabel  "x"
set ylabel  "f(x)"


plot "valorderivada.dat" using 1:2 title 'valor derivada' with linespoints


