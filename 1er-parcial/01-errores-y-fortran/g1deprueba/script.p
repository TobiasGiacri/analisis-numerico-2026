set autoscale # escala los ejes automaticamente
set grid
unset log # quita la escala logaritmica
unset label # quita los titulos anteriores
set xtic auto # establece las divisiones del eje x
set ytic auto # establece las divisiones del eje y


set title "f(x)=A*x+B"
set xlabel "x"
set ylabel "f(x)"

plot "ejprueba.dat" using 1:2 title 'funcion f(x)' with linespoints 
