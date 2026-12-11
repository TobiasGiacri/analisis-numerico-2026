 set xrange[  -1.0000000000000000      :   1.0000000000000000       ]
 unset log                              # quita la escala logaritmica (si la hubiera)
 unset label                            # quita los titulos anteriores
 set xtic auto                          # establece automaticamente las divisiones del eje x
 set ytic auto                          # establece automaticamente las divisiones del eje y
 set grid
 set title " Grafico de f(x)=0 para hallar raiz "
 set xlabel "x"
 set ylabel "y"
plot x with lines,\
sqrt(1-x**2)-atan(exp(x)-x) with lines
