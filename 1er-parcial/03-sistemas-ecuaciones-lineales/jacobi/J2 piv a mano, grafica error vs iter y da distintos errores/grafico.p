set autoscale
unset log
unset label
set xtic auto
set ytic auto
set title "evolucion"
set xlabel "iteraciones"
set ylabel "norma del vector residuo"

plot "puntos.dat" using 1:2 title 'evolucion' with lines 

