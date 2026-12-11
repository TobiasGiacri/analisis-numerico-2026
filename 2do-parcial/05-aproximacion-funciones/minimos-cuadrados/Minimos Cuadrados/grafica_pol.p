

set autoscale
unset log
unset label
set xtic auto
set ytic auto
set title "Aproximacion por Cuadrados Minimos"
set xlabel "x"
set ylabel "P(x)"
set grid
plot "polinomio.dat" using 1:2 title 'P1' with lines, "puntos.dat" using 1:2 lt 3 title 'pu1', "polinomio2.dat" using 1:2 title 'P2' with lines, "puntos2.dat" using 1:2 lt 4 title 'pu2'
