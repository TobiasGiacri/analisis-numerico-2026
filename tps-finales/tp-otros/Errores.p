set autoscale
unset log
unset label
set xtic auto
set ytic auto
set grid
set xlabel "h"
set ylabel "e"
set xrange [0: 0.1]
plot "errores.dat" using 1:6 title 'Adams-Bashforth' with linespoints lt rgb "black" pt 7,\
     "errores.dat" using 1:2 title 'Euler Modificado' with linespoints lt rgb "green" pt 7,\
     "errores.dat" using 1:3 title 'Euler Mejorado' with linespoints lt rgb "blue" pt 7,\
     "errores.dat" using 1:7 title 'Adams-Moulton' with linespoints lt rgb "red" pt 7,\
     "errores.dat" using 1:4 title 'Runge-Kutta 4° orden' with linespoints lt rgb "orange" pt 7,\
     "errores.dat" using 1:5 title 'Runge-Kutta-Fehlberg' with linespoints lt rgb "violet" pt 7
