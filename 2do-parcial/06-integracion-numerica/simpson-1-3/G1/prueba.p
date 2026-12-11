set autoscale # escala los ejes automaticamente
unset log # quita la escala logaritmica
unset label # quita los titulos anteriores
set xtic auto # establece las divisiones del eje x
set ytic auto # establece las divisiones del eje y
set title "Valores de la Función"
set xlabel "x"
set ylabel "f(x)"
	plot "E15Fibonacci.dat" using 1:2 title 'act' with lines,\
         "E15Fibonacci.dat" using 1:3 title 'n' with lines
