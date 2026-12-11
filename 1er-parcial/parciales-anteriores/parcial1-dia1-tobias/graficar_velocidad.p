set title "velocidad de 2 cuarpos"
set xlabel "tiempo (s)"
set ylabel "velocidad (m/s)"
set grid
set key outside
plot "velocidad_terminal.dat" using 1:2 with lines title "Cuerpo 1" lt 3 lw 2, \
     "velocidad_terminal.dat" using 1:3 with lines title "Cuerpo 2" lt 7 lw 2
