set   autoscale                        # Escala los ejes automáticamente
unset log                              # Quita la escala logarítmica (si la hubiera)
unset label                            # Quita los títulos anteriores
#set xtic auto                          # Establece automáticamente las divisiones del eje x
#set ytic auto                          # Establece automáticamente las divisiones del eje y
set grid
set xlabel "Valores de x"
set ylabel "Valores de y"
set zlabel "z"
								# Se puede también establecer el rango del eje x
							
								# Para más información: Terminal --> GNUPLOT --> test

#set xrange [-1.:10.]	
#set yrange [-2.:2.]
#linecolor 15
	
set title "biseccion"
plot "Grafbisec.dat" using 1:2 title 'f(x)=cos(x)-2^-x' with lines lc 7,\
