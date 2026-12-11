

set autoscale
unset log
unset label
set xtic auto
set ytic auto
set title "Funcion"
set xlabel "X"
set ylabel "Y"
set grid
plot "Grafptofijo.dat" using 1:2 title 'Y1' with lines,\
     "Grafptofijo.dat" using 1:3 title 'Y2' with lines
 