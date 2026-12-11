set terminal png
set output 'Graficador/AB/soluciones.png'
set autoscale
unset log
unset label
set xtic auto
set ytic auto
set grid
set xlabel "x"
set ylabel "y"
plot "Graficador/AB/valores.dat" using 1:2 title 'Solucion Numerica' with lines,\
     "Graficador/AB/solucion.dat" using 1:2 title 'Solucion Analitica' with lines
