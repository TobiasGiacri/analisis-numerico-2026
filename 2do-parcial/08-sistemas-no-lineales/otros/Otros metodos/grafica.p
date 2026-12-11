 set xrange[   25.000000000000000      :   34.000000000000000       ]
 unset log                              # quita la escala logaritmica (si la hubiera)
 unset label                            # quita los titulos anteriores
 set xtic auto                          # establece automaticamente las divisiones del eje x
 set ytic auto                          # establece automaticamente las divisiones del eje y
 set grid
 set title " Grafico de f(x)=0 para hallar raiz "
 set xlabel "x"
 set ylabel "y"
plot 0.6159010750452907-2*0.03349951646988400*x+3*0.0008234185052889607*x**2-4*0.0000076212700098118279*x**3 with lines
