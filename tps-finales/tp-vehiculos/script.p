set autoscale   #escala los ejes automaticamente
unset log         #quita la escala logaritmica
unset label       #quita los titulos anteriores
set xtic auto    #establece las divisiones del eje x
set ytic auto    #establece las divisiones del eje y


set title "Suspension de un automotor: Runge Kutta Fehlberg"
set xlabel "t"
set ylabel "f(t)"

plot "resultados.dat" using 2:5 title 'Posicion automovil' with lines,\
     "resultados.dat" using 2:6 title 'Velocidad del automovil' with lines
