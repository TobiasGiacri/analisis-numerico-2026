set   autoscale                        # Escala los ejes automáticamente
unset log                              # Quita la escala logarítmica (si la hubiera)
unset label                            # Quita los títulos anteriores
set xtic auto                          # Establece automáticamente las divisiones del eje x
set ytic auto                          # Establece automáticamente las divisiones del eje y
set grid
set xlabel "x"
set ylabel "y"
set zlabel "z"
								# Se puede también establecer el rango del eje x
							
								# Para más información: Terminal --> GNUPLOT --> Help 
  
#set yrange [3.4:9]	
#set xrange [0:2]	

set title "Solución Numérica de un SISTEMA de EDOs"
plot  "SolucionNumerica.txt" using 2:3 title 'Y1prima RK4 con h=0.1' with lines linecolor 15,\
	  "SolucionNumerica.txt" using 2:4 title 'Y2prima RK4 con h=0.1' with lines linecolor 14,
	  
     
