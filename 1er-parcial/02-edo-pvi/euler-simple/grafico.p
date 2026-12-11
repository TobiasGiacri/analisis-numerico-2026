set autoscale
unset log
unset label
set xtic auto
set ytic auto
set title "grafico"
set xlabel "x"
set ylabel "f(x)"

plot "puntos.dat" using 1:2 title 'Ca' with lines,\
	"puntos.dat" using 1:3 title 'Cb' with lines,\
	"puntos.dat" using 1:4 title 'Cc' with lines


