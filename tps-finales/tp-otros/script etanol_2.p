set autoscale
unset log
unset label
set xtic auto
set ytic auto
set grid
set title "Aproximación por mínimos cuadrados - Concentración de etanol"
set xlabel "Tiempo (min)"
set ylabel "Concentración (mol/L)"

plot "datos.txt" using 1:2 title 'puntos experimentales' with points, "resultados.dat" using 1:2 title 'polinomio obtenido (grado 7)' with lines
