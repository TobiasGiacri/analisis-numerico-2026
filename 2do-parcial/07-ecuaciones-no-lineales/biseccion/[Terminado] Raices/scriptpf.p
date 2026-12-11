set autoscale
unset log
unset label
set xtic auto
set ytic auto
set grid
#set title "Aproximación por mínimos cuadrados"
set xlabel
set ylabel
set xzeroaxis
set yzeroaxis
plot "funcion.dat" using 1:2 title 'f(x)' with lines lw 2 lt 3 , "funcion.dat" using 1:3 title 'g(x)' with lines, "funcion.dat" using 1:4 title 'y=x' with lines lt 7, "raices.dat" using 1:2 title 'Raiz hallada' with points ls 7, "raices.dat" using 1:3 title 'Raiz hallada' with points ls 7
