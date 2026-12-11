set terminal png
set output 'Graficador/AM/errores.png'
set autoscale
unset log
unset label
set xtic auto
set ytic auto
set grid
set xlabel "x"
set ylabel "e"
plot "Graficador/AM/errores.dat" using 1:2 title 'Error' with lines
