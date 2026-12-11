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



#////////////////////////////////Variable 1////////////////////////////
set size .5,.5                                                         #Define tamaño del gráfico en un cuarto de la ventana
set origin 0,.5                                                         #Lo ubica arriba a la izquierda
set xtic auto                                                           #Pone las marquitas del eje x
set ytic auto                                                           #Pone las marquitas del eje y
set grid                                                                #Activa el cuadriculado de fondo
set xlabel "t"                                                          #Etiqueta del eje horizontal
set ylabel "y"                                                          #Etiqueta del eje vertical
plot          "datos.dat" using 2:3 title 'v(1)' with lines,               #Orden de graficar

#////////////////////////////////Variable 2////////////////////////////
set size .5,.5
set origin 0,0                                                          #Lo ubica abajo a la izquierda
set xtic auto
set ytic auto
set grid
set xlabel "t"
set ylabel "y'"
plot          "datos.dat" using 2:4 title 'v(2)' with lines,

#////////////////////////////////Variable 3///////////////////////////
set size .5,.5
set origin .5,0                                                         #Abajo a la derecha
set xtic auto
set ytic auto
set grid
set xlabel "t"
set ylabel "y''"
plot          "datos.dat" using 2:5 title 'v(3)' with lines ,


#///////////////////////////////Variable 4///////////////////////////
set size .5,.5
set origin 1,0                                                         #Abajo a la derecha
set xtic auto
set ytic auto
set grid
set xlabel "t"
set ylabel "y''"
plot          "datos.dat" using 2:6 title 'v(4)' with lines,
#///////////////////////////////Variable 5///////////////////////////

#///////////////////////////////Incremento h/////////////////////////
set size .5,.5
set origin .5,.5                                                        #Arriba a la derecha
set xtic auto
set ytic auto
set grid
set xlabel "t"
set ylabel "paso h"
plot          "datos.dat" using 2:7 title 'paso h' with lines,
              #"datos.dat" using 2:8 title 'error y prima' with lines,
              
#Los errores los calcula para RKF nada mas
#///////////////////////////////Error 1/////////////////////////////
set size .5,.5
set origin 1,.5                                                        #Arriba a la derecha
set xtic auto
set ytic auto
set grid
set xlabel "t"
set ylabel "error v(1)"
plot          "datos.dat" using 2:9 title 'error 1' with lines,\

              
