set autoscale
unset log
unset label
set xtic auto
set ytic auto
set grid
set title "Comparación entre métodos - Variación del paso"
set xlabel "Tiempo (min)"
set ylabel "h"

plot "datosesim.dat" using 2:7 title 'Euler simple' with linespoints pt 7 ps 0.25 ,"datosemod.dat" using 2:7 title 'Euler modificado' with linespoints pt 7 ps 0.3,"datosemej.dat" using 2:7 title 'Euler mejorado' with linespoints pt 7 ps 0.3,"datosrk4.dat" using 2:7 title 'RK4' with linespoints pt 7 ps 0.3,"datosrkf.dat" using 2:7 title 'RKF' with linespoints pt 7 ps 0.3 lt 7,
