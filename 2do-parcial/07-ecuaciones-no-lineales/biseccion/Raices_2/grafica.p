 set xrange[   2.0000000000000000      :   3.0000000000000000       ]
 unset log                              # quita la escala logaritmica (si la hubiera)
 unset label                            # quita los titulos anteriores
 set xtic auto                          # establece automaticamente las divisiones del eje x
 set ytic auto                          # establece automaticamente las divisiones del eje y
 set grid
 set title " Grafico de f(x)=0 para hallar raiz "
 set xlabel "x"
 set ylabel "y"
plot x with lines,\
3*exp(-x)*cos(log(x**2)*x) with lines
