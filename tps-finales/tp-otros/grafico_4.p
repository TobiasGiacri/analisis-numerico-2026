set terminal png
set output 'Graficador/EMej/soluciones.png'
set autoscale
unset log
unset label
set xtic auto
set ytic auto
set grid
set xlabel "x"
set ylabel "y"
plot "Graficador/EMej/valores.dat" using 1:2 title 'Solucion Numerica' with lines,\
     "Graficador/EMej/solucion.dat" using 1:2 title 'Solucion Analitica' with lines
