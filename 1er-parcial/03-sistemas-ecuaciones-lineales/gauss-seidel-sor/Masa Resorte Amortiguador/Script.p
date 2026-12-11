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
							
								# Para más información: Terminal --> GNUPLOT --> test

#set yrange [3.4:9]	
#set xrange [0:2]
#linecolor 15
	
set title "Sistema Masa-Resorte-Amortiguador"
plot  "SolucionNumerica.txt" using 2:3 title 'Posicion Masa 1' with lines lw 4,\
	  "SolucionNumerica.txt" using 2:4 title 'Velocidad Masa 1' with lines dt 4,\
	  "SolucionNumerica.txt" using 2:5 title 'Posicion Masa 2' with lines lw 4,\
	  "SolucionNumerica.txt" using 2:6 title 'Velocidad Masa 2' with lines dt 4,\
	  "SolucionNumerica.txt" using 2:7 title 'Posicion Masa 3' with lines lw 4,\
	  "SolucionNumerica.txt" using 2:8 title 'Velocidad Masa 3' with lines dt 4,

	  
     
