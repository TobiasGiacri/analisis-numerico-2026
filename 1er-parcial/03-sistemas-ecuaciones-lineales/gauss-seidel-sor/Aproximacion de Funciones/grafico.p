set autoscale
unset log
unset label
set xtic auto
set ytic auto
set grid
set title "Aproximacion de Funciones"
set xlabel "x"
set ylabel "y"
plot "valores.dat" using 1:2 title 'f(x)' with lines,\
     "datos.dat" using 1:2 title 'f(x)' with points pointtype 7
