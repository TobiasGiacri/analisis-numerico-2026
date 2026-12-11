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
#set xrange [1:3]	

set title "Solución Numérica de una EDO-PVI"
plot  "SolucionNumerica.txt" using 2:3 title 'RKF con h=0.3' with lines linecolor 15,\
	  
     
