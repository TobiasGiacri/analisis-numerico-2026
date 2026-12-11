set terminal png
set output 'Graficador/RK4/soluciones.png'
set autoscale
unset log
unset label
set xtic auto
set ytic auto
set grid
set xlabel "x"
set ylabel "y"
plot "Graficador/RK4/valores.dat" using 1:2 title 'Solucion Numerica' with lines,\
     "Graficador/RK4/solucion.dat" using 1:2 title 'Solucion Analitica' with lines
