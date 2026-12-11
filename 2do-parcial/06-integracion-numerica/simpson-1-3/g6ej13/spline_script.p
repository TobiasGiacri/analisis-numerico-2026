set autoscale                                                           #Hace que la escala se ajuste sola

unset log                                                               #Desactiva la escala logaritmica

unset label                                                             #Saca las etiquetas de ejes que hayan quedado de antes

set xtic auto                                                           #Pone las marquitas del eje x
set ytic auto                                                           #Pone las marquitas del eje y
set grid                                                                #Activa el cuadriculado de fondo
set title "Splines cubicos"
set xlabel "V"                                             #Etiqueta del eje horizontal
set ylabel "I"                                               #Etiqueta del eje vertical
plot          "Splines.dat" using 1:2 title 'Curva Spline' with lines,"Puntos2.txt" using 1:2 title 'puntos dato' with points
