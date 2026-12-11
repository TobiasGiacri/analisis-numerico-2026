

set autoscale
unset log
unset label
set xtic auto
set ytic auto
set title "Funcion"
set xlabel "X"
set ylabel "Y"
plot "GrafNewtonpoli.dat" using 1:2 title 'Funcion' with lines
