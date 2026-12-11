set   autoscale                        # Escala los ejes automáticamente
unset log                              # Quita la escala logarítmica (si la hubiera)
unset label                            # Quita los títulos anteriores
set xtic auto                          # Establece automáticamente las divisiones del eje x
set ytic auto                          # Establece automáticamente las divisiones del eje y
set grid
set xlabel "t[seg]"
set ylabel "Valores de y"
set zlabel "z"
								# Se puede también establecer el rango del eje x
							
								# Para más información: Terminal --> GNUPLOT --> Help 

#set yrange [3.4:9]	
#set xrange [0:2]
#linecolor 15
	
set title "Solución Numérica de un SISTEMA de EDOs"
plot  "SolucionNumerica.txt" using 2:3 title 'Corriente i' with lines,\
	  "SolucionNumerica.txt" using 2:4 title 'dI/dt ' with lines,

	  
     
