

set autoscale
unset log
unset label
set xtic auto
set ytic auto
set title "Aproximacion"
set xlabel "x"
set ylabel "P(x)"
set grid
plot "polinomio.dat" using 1:2 with lines,\
	"puntos.txt" using 1:2 with points
