set autoscale
unset log
unset label
set xtic auto
set ytic auto
set grid
set title "y=f(x)"
set xlabel
set ylabel

plot "resultados.dat" using 1:2 title 'función' with lines
