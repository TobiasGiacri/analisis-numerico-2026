set autoscale
unset log
unset label
set xtic auto
set ytic auto
set title "grafico 4to orden"
set xlabel "x"
set ylabel "f(x)"

plot "puntos.dat" using 1:2 title 'posicion1' with lines,\
	 "puntos.dat" using 1:4 title 'posicion2' with lines,\
	 "puntos.dat" using 1:3 title 'velocidad1' with lines,\
	 "puntos.dat" using 1:5 title 'velocidad2' with lines 
