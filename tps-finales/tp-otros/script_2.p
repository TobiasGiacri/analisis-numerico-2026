set autoscale
unset log
unset label
set xtic auto
set ytic auto
set grid
set title "Aproximación por mínimos cuadrados"
set xlabel
set ylabel

plot "datos.txt" using 1:2 title 'puntos experimentales' with points, "resultados.dat" using 1:2 title 'polinomio obtenido' with lines
