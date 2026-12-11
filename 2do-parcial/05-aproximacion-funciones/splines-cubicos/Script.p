set   autoscale                         # Escala los ejes automáticamente
unset log                               # Quita la escala logarítmica (si la hubiera)
unset label                             # Quita los títulos anteriores
#set xtic auto                          # Establece automáticamente las divisiones del eje x
#set ytic auto                          # Establece automáticamente las divisiones del eje y
set grid
set xlabel "Valores de x"
set ylabel "Valores de y"
set zlabel "z"
								# Se puede también establecer el rango del eje x
							
								# Para más información: Terminal --> GNUPLOT --> test

#set xrange [0:32]	
#set yrange [0:32]
#linecolor 15
	
set title "Aproximación por Spline Cúbicos"
plot "Trazador_1.txt" using 1:2 title 'Trazador 1' with lines,\
	 "Trazador_2.txt" using 1:2 title 'Trazador 2' with lines,\
     "Trazador_3.txt" using 1:2 title 'Trazador 3' with lines,\
	 "Puntos1.txt" using 1:2 title 'Datos 1' with points pt 7,\
     "Puntos2.txt" using 1:2 title 'Datos 2' with points pt 7,\
     "Puntos3.txt" using 1:2 title 'Datos 3' with points pt 7,\

     

