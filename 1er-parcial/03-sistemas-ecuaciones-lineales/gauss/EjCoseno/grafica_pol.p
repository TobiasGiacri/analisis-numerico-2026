

set autoscale
unset log
unset label
set xtic auto
set ytic auto
set title "Polinomio Ajustado y Funcion Original"
set xlabel "x"
set ylabel "P(x)"
set grid
plot "puntos.dat" using 1:2 title 'Datos' with points pt 7, \
     "polinomio.dat" using 1:2 title 'Polinomio Ajustado' with lines, \
     "funcion_original.dat" using 1:2 title 'Cos(x)Ln(10x)' with lines
