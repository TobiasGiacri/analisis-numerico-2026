set autoscale
unset log
unset label
set xtics auto
set ytics auto
set grid
set title "Grafica del Polinomio"
set xlabel "x"
set ylabel "y"
plot "archA.dat" using 1:2 title "Funcion" with lines, \
 "archB.dat" using 1:2 title "Raiz" with circles, \
 0 title "Cero" with lines
