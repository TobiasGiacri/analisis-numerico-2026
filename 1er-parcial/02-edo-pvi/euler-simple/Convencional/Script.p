set   autoscale                        # Escala los ejes automáticamente
unset log                              # Quita la escala logarítmica (si la hubiera)
unset label                            # Quita los títulos anteriores
set xtic auto                          # Establece automáticamente las divisiones del eje x
set ytic auto                          # Establece automáticamente las divisiones del eje y
set grid
set xlabel "x"
set ylabel "y"
								# Se puede también establecer el rango del eje x
							
								# Para más información: Terminal --> GNUPLOT --> Help 

#set yrange [-3:3]	
#set xrange [-3:3]	
set title "Solución Numérica de EDO-PVI"
plot  "h=0.01.txt" using 2:3 title 'Euler Simple con h=0.01' with lines,\
	  "h=0.001.txt" using 2:3 title 'Euler Simple con h=0.001' with lines
     
