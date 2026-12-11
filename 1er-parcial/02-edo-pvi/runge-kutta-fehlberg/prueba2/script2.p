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
set title "evolucion de las poblaciones"
plot  "datos.dat" using 2:3 title 'presas' with lines,\
      "datos.dat" using 2:4 title 'depredadores' with lines,\
      "datos.dat" using 2:8 title 'a' with lines,\
