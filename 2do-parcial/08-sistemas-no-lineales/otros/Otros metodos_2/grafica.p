 set xrange[  -5.0000000000000000      :   6.0000000000000000       ]
 unset log                              # quita la escala logaritmica (si la hubiera)
 unset label                            # quita los titulos anteriores
 set xtic auto                          # establece automaticamente las divisiones del eje x
 set ytic auto                          # establece automaticamente las divisiones del eje y
 set grid
 set title " Grafico de f(x)=0 para hallar raiz "
 set xlabel "x"
 set ylabel "y"
plot log((x**2)+1)-(2.718281828**(x/2))*cos(3.141592*x) with lines
