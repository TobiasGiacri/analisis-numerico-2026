set autoscale
unset log
unset label
set xtic auto
set ytic auto
set grid
set title "Comparación entre métodos - Evolución en la cantidad de iteraciones"
set xlabel "Tiempo (min)"
set ylabel "Cantidad de iteraciones"

plot "datosesim.dat" using 2:1 title 'Euler simple' with lines,"datosemod.dat" using 2:1 title 'Euler modificado' with lines,"datosemej.dat" using 2:1 title 'Euler mejorado' with lines,"datosrk4.dat" using 2:1 title 'RK4' with lines,"datosrkf.dat" using 2:1 title 'RKF' with lines lt 7,
