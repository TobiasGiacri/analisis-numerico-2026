set autoscale                                                           #Hace que la escala se ajuste sola
unset log                                                               #Desactiva la escala logaritmica
unset label                                                             #Saca las etiquetas de ejes que hayan quedado de antes
set xtic auto                                                           #Pone las marquitas del eje x
set ytic auto                                                           #Pone las marquitas del eje y
set grid                                                                #Activa el cuadriculado de fondo
set xlabel "t"                                                          #Etiqueta del eje horizontal
set ylabel "y"                                                          #Etiqueta del eje vertical
plot  "Solución parabólica.dat" using 1:52 title 'x=40nm' with lines,    #Orden de graficar
