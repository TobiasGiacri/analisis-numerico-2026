set autoscale
unset log
unset label
set xtic auto
set ytic auto
set grid
set title "EDO"
set xlabel
set ylabel

plot "resultados.dat" using 1:4 title 'error' with lines
