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
plot "newton.dat" using 1:2 title 'Aproximación de newton' with lines lt 7, "funcion.dat" using 1:2 title 'f(x)' with lines lw 2 lt 3, "raices.dat" using 1:2 title 'Raiz hallada' with points ls 7
