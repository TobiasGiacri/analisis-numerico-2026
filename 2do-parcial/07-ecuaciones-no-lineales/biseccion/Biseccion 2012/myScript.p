

set autoscale
unset log
unset label
set xtic auto
set ytic auto
set title "Funcion"
set xlabel "X"
set ylabel "Y"
set grid
plot "Grafbisec.dat" using 1:2 title 'Funcion' with lines
plot "Grafbisec.dat" using 1:2 title 'Funcion' with lines, 0 title 'y=0' with lines lt rgb "red"
