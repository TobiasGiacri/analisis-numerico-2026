set autoscale
unset log
unset label
set xtic auto
set ytic auto
set grid
set title "Residuo"
set xlabel "Iteracion"
set ylabel "Residuo"
plot "residuo.dat" using 1:2 title 'Residuo' with linespoints
