

set autoscale
unset log
unset label
set xtic auto                          # establece automaticamente las divisiones del eje x
set ytic auto                          # establece automaticamente las divisiones del eje y
set grid
set title "Funcion"
set xlabel "X"
set ylabel "Y"
plot "GrafNewtonpoli.dat" using 1:2 title 'Funcion' with lines
