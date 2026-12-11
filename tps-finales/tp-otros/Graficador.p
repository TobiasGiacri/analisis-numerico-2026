set autoscale
unset log
unset label
set xtic auto
set ytic auto
set grid
set xlabel "x"
set ylabel "e"
plot "EMod/errores.dat" using 1:2 title 'Euler Modificado' with lines lt rgb "green",\
     "EMej/errores.dat" using 1:2 title 'Euler Mejorado' with lines lt rgb "blue",\
     "RK4/errores.dat" using 1:2 title 'Runge-Kutta 4° orden' with lines lt rgb "orange",\
     "RKF/errores.dat" using 1:2 title 'Runge-Kutta-Fehlberg' with lines lt rgb "violet",\
     "AB/errores.dat" using 1:2 title 'Adams-Bashforth' with lines lt rgb "black",\
     "AM/errores.dat" using 1:2 title 'Adams-Moulton' with lines lt rgb "red"
