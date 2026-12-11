set autoscale
unset log
unset label
set xtic auto
set ytic auto
set grid
set title "Parabolicas"
set xlabel "x o t"
set ylabel "u"
plot "grafico.dat" using 1:2 title 'u(x,t)' with linespoints pointtype 7,\
