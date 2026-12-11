set terminal pngcairo size 800,600
set output 'velocidad_terminal.png'
set title 'Velocidad Terminal de Dos Cuerpos'
set xlabel 'Tiempo (s)'
set ylabel 'Velocidad (m/s)'
set grid
plot 'velocidad_terminal.dat' using 1:2 with lines title 'Cuerpo 1', \ 
     'velocidad_terminal.dat' using 1:3 with lines title 'Cuerpo 2'
