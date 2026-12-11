set autoscale
unset log
unset label
set xtic auto
set ytic auto
set grid
set title "Comparación entre métodos - Etanoato de etilo"
set xlabel "Tiempo (min)"
set ylabel "Concentración (mol/L)"

plot "datos.dat" using 2:5 title 'Obtenido por RK4' with lines, "resultados etanoato.dat" using 1:2 title 'Polinomio aproximante (Grado 5)' with lines
