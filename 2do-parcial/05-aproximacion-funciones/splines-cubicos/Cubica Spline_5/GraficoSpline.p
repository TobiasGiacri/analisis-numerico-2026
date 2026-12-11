

#set autoscale
unset log
unset label
set xtic auto
set ytic auto
set title "Funcion Spline Cúbico"
set xlabel "X"
set ylabel "Y"
set grid
plot "spline.dat" using 1:2 title 'Spline' with lines, "puntos.dat" lt 3 title ''
