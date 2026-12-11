set autoscale
unset log
unset label
set xtic auto
set ytic auto
set title "grafico 4to orden"
set xlabel "x"
set ylabel "f(x)"

plot "datos.dat" using 1:2 title 'Ca' with lines,\
     "datos.dat" using 1:3 title 'Cb' with lines,\
	"datos.dat" using 1:4 title 'Cc' with lines,\
