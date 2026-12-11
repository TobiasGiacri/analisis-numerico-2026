set autoscale
unset log
unset label
set xtic auto
set ytic auto 

set title "curva"
set xlabel "x"
set ylabel "f(x)"


plot "puntos.dat" using 1:2  title 'Resultados' with lines ,\
 "puntos.dat" using 1:3  title 'Resultados' with lines ,\
 "puntos.dat" using 1:4  title 'Resultados' with lines ,\
# "puntos.dat" using 1:5  title 'Resultados' with lines
