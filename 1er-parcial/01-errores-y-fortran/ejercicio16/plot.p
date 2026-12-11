set autoscale
unset log
unset label
set xtic auto
set ytic auto
# escala los ejes automaticamente
# quita la escala logaritmica
# quita los titulos anteriores
# establece las divisiones del eje x
# establece las divisiones del eje y
set title "Sucesion de fibonacci"
set xlabel "x"
set ylabel "f(x)"
plot "datos.dat" with lines
