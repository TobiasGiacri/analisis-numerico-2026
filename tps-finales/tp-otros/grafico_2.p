set terminal png
set output 'Graficador/AM/soluciones.png'
set autoscale
unset log
unset label
set xtic auto
set ytic auto
set grid
set xlabel "x"
set ylabel "y"
plot "Graficador/AM/valores.dat" using 1:2 title 'Solucion Numerica' with lines,\
     "Graficador/AM/solucion.dat" using 1:2 title 'Solucion Analitica' with lines
