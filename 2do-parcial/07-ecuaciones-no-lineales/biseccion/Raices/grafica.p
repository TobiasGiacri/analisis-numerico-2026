 set xrange[   0.0000000000000000      :   10.000000000000000       ]
 unset log                              # quita la escala logaritmica (si la hubiera)
 unset label                            # quita los titulos anteriores
 set xtic auto                          # establece automaticamente las divisiones del eje x
 set ytic auto                          # establece automaticamente las divisiones del eje y
 set grid
 set title " Grafico de f(t)"
 set xlabel "t [hs]"
 set ylabel "T [°C]"
plot 60.0 * sin(3*x)*cos(2*x)+ 55.0  with lines
