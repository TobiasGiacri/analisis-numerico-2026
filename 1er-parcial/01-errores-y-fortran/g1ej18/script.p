set autoscale # escala los ejes automaticamente
set grid
unset log # quita la escala logaritmica
unset label # quita los titulos anteriores
set xtic auto # establece las divisiones del eje x
set ytic auto # establece las divisiones del eje y


set title "ejercicio 18"
set xlabel "n"
set ylabel "f(n)"


plot "ej18.dat" using 1:2 title 'serie de fibonacci' with points ,\
"ej18.dat" using 1:3 title 'seno(f(n))' with lines,\
"ej18.dat" using 1:4 title 'tangente(f(n))' with linespoints
     
