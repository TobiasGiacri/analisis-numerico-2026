                                                                        #Columna 1 es el numero de iteracion
                                                                        #Columna 2 es x (o t o como se llame la variable INDEPENDIENTE)
                                                                        #Columnas 3 a 2+cant_ec son y (o T, o V o como se llame la variable DEPENDIENTE)
                                                                        #Columna 3+cant_ec es h
                                                                        #Columnas 4+cant_ec es el error en x (puros ceros)
                                                                        #Columnas 5+cant_ec hasta 5+2*cant_ec son los errores en 'y' y sus derivadas

#////////////////////////////////CONFIGURACION DEL PLOT////////////////
set autoscale                                                           #Hace que la escala se ajuste sola
unset log                                                               #Desactiva la escala logaritmica
unset label                                                             #Saca las etiquetas de ejes que hayan quedado de antes
set multiplot                                                           #Para dibujar varios gráficos en una misma ventana



#////////////////////////////////Variables ////////////////////////////
set size 1,.70                                                         #Define tamaño del gráfico en un cuarto de la ventana
set origin 0,.30                                                         #Lo ubica arriba a la izquierda
unset xtic                                                           #Pone las marquitas del eje x
set ytic auto                                                           #Pone las marquitas del eje y
set grid                                                                #Activa el cuadriculado de fondo
#set xlabel "t"                                                          #Etiqueta del eje horizontal
set ylabel "Concentración"                                                          #Etiqueta del eje vertical
plot          "datos.dat" using 2:3 title 'v(1) (ácido acético)' with lines,"datos.dat" using 2:4 title 'v(2) (etanol)' with lines,"datos.dat" using 2:5 title 'v(3) (etanoato de etilo)' with lines ,"datos.dat" using 2:6 title 'v(4) (agua)' with lines #Orden de graficar

#///////////////////////////////Paso h/////////////////////////////////
set size 1,.32                                                         #Define tamaño del gráfico en un cuarto de la ventana
set origin 0,0                                                         #Lo ubica arriba a la izquierda
set xtic auto                                                           #Pone las marquitas del eje x
set ytic auto                                                           #Pone las marquitas del eje y
set grid                                                                #Activa el cuadriculado de fondo
#set logscale y
set xlabel "Tiempo (minutos)"                                                          #Etiqueta del eje horizontal
set ylabel "Paso h"                                                          #Etiqueta del eje vertical
plot          "datos.dat" using 2:7 title 'Paso h' with lines

              
