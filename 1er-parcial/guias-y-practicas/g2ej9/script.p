set   autoscale                        # Escala los ejes automáticamente
unset log                              # Quita la escala logarítmica (si la hubiera)
unset label                            # Quita los títulos anteriores
set xtic auto                          # Establece automáticamente las divisiones del eje x
set ytic auto                          # Establece automáticamente las divisiones del eje y
set grid
set xlabel "Tiempo [min]"
set ylabel "Concentración Sal [gr/litro]"
								# Se puede también establecer el rango del eje x
							
								# Para más información: Terminal --> GNUPLOT --> Help 

#set yrange [-3:3]	
#set xrange [1:3]	

set yrange [4:41] # El eje Y ira desde un poco menos de un decimo del valor inicial de sal	
set title "Solución Numérica de una EDO-PVI"
plot  "SolucionNumerica.txt" using 2:3 title 'RKF con h=0.5' with lines linecolor 15,\
	  
     

