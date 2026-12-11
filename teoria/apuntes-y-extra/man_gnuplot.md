<!-- Source: man_gnuplot.pdf -->

<!-- Page 1 -->

COMANDOS BÁSICOS GNUPLOT
 Comando                               Descripción
 plot f(x)                             Gráfico 2D de la función f (x).
 plot “archivo.dat” using 1:2          Gráfico de puntos de los datos en archivo.dat.
 splot (sp)                            Para dibujar superficies y gráficos 3D.
 replot (rep)                          Vuelve a realizar el gráfico previamente hecho.
 plot [xi : xf ][yi : yf ] “ ” u 1:2   Determina los rangos de las coordenadas x e y.
 with lines (w l)                      Se unen los puntos con lı́neas rectas.
 with point (w p)                      Se marcan sólo los puntos.
 with linespoints (w lp)               Se marcan los puntos y se unen con lı́neas rectas.
 linewidth g (lw g)                    Determina el grosor de la lı́nea, g número real positivo.
 linetype n (lt n)                     Determina el tipo y color de la lı́nea, n número natural.
 pointtype n (pt n)                    Determina el tipo del punto, n número natural.
 pointsize s (ps s)                    Determina el tamaño del punto, s número real.
 set xrange [xmin : xmax ]             Establece el rango x para todos los gráficos posteriores.
                                       Idem para las coordenadas y y z.
 set xrange restore                    Restaura el rango en x por defecto.
                                       Idem para las coordenadas y y z.
 set xlabel “eje x”                    Coloca nombre al eje x. Idem para los ejes y y z.
 set title (t) “Tı́tulo”               Establece el tı́tulo para los gráficos posteriores.
 set key                               Habilita leyendas para describir curvas o puntos en el gráfico.
                                       Las opciones pueden ser top(t), bottom(b), left(l), right(r), center(c).
 show cmd                              Muestra la configuración de gnuplot o de un comando cmd.
 unset cmd                             Restaura la configuración predeterminada del comando cmd.
 reset                                 Vuelve a la configuración inicial de gnuplot.
 save file.gnu                         Guarda las lı́neas de comando en el archivo file.gnu.
 load file.gnu                         Carga y ejecuta los comandos del archivo file.gnu.

Un ejemplo de un gráfico en gnuplot

gnuplot>set xlabel “eje x”
gnuplot>set ylabel “J0(x)”
gnuplot>plot [0:10*pi] [-0.35:1.05] sin(x)/x t “funcion de Bessel J0” w lp pt 7 ps 1.5 lw
3 lt 3

Exportar gráficos
Se puede hacer que un gráfico de gnuplot se guarde en un archivo para luego incluirlo en un texto o
imprimirlo. Para ello hay que redirigir la salida del programa hacia el formato adecuado. Explicamos
cómo dirigir la salida hacia un fichero postscript. Los comandos son los siguientes:

gnuplot>plot “datos.dat” u 3:4 w lp pt 3 lt 2 ps 2 t “presión y temperatura” (real-
iza el gráfico)
gnuplot>set terminal postscript (configura gnuplot para graficar exportar el gráfico)
gnuplot>set output “grafico.ps” (crea el archivo de salida vacı́o)
gnuplot>rep (imprime el gráfico en el archivo de salida)
gnuplot>set terminal wxt (cierra el archivo de salida)


                                                     1
