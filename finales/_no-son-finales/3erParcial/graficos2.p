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

# set yrange [-3:3]	       #cambiar rangos
# set xrange [-3:3]
	
set title "Sistema de Ecuaciones No Lineales"
plot[0:5] atan((2.7183**x)-(2*x)), sqrt(4-(x**2)) 

	  
     
#"vectorfunciones.dat" using 1:1 title 'Funcion 1' with lines,\
 #    "vectorfunciones.dat" using 1:2 title 'Funcion 2' with lines,
