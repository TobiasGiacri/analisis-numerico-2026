set autoscale                                                           #Hace que la escala se ajuste sola

unset log                                                               #Desactiva la escala logaritmica

unset label                                                             #Saca las etiquetas de ejes que hayan quedado de antes

set xtic auto                                                           #Pone las marquitas del eje x
set ytic auto                                                           #Pone las marquitas del eje y
set grid                                                                #Activa el cuadriculado de fondo
set xlabel "x"                                                          #Etiqueta del eje horizontal
set ylabel "y"                                                          #Etiqueta del eje vertical
plot          "Datos.dat" using 1:2 title 'Polinomio de Lagrange' with lines, "Puntos2.txt" using 1:2 title 'puntos dato' with points
