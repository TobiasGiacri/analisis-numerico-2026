set autoscale # escala los ejes automaticamente
set grid
unset log # quita la escala logaritmica
unset label # quita los titulos anteriores
set xtic auto # establece las divisiones del eje x
set ytic auto # establece las divisiones del eje y

set title "Solucion Numerica de EDO-PVI"
set xlabel "valores de x"
set ylabel "valores de y"

plot "solanalitica.dat" using 1:2 title 'y(x)datos' with lines,\
"valorderivada.dat" using 1:2 title 'y(x)ES' with lines

