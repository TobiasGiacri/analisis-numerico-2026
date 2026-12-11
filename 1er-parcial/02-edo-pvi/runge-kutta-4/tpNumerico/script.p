reset
set autoscale 
unset log 
unset label 
set grid
set title "Elastica Viga Isostatica"
set xlabel "x"
set ylabel "y"
plot "rk4.dat" using 1:2 title 'Runge-Kutta' with lines,\
     "datosEULER.dat" using 1:2 title 'Euler Modificado' with lines,\
     "EULERsimple.dat" using 1:2 title 'Euler Simple' with lines
