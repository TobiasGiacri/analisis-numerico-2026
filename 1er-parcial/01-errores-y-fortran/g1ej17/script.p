set autoscale # escala los ejes automaticamente
set grid
unset log # quita la escala logaritmica
unset label # quita los titulos anteriores
set xtic auto # establece las divisiones del eje x
set ytic auto # establece las divisiones del eje y


set title "ejercicio 17"
set xlabel "n"
set ylabel "f(n)"
plot "fibonacci.dat" using 1:2 title 'serie de fibonacci' with lines,\
"fibonacci.dat" using 1:3 title 'seno(f(n))' with lines
     
