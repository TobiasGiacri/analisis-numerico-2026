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

#set xrange [0:30]	
#set yrange [3:7.5]
#linecolor 15
	
set title "Aproximación por Mínimos Cuadrados"
plot "MinimosCuadrados.txt" using 1:2 title 'Aproximacion' with lines lc 7,\
	 "Puntos.txt" using 1:2 title 'Datos' with points pt 7 lc 22 ps 1.2,\

     

