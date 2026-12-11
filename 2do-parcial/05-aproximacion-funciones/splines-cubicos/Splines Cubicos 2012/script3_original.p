# Ejemplo de script Gnuplot, para graficar los datos 
# que se encuentran en un archivo llamado "prueba.dat"


set   autoscale                        # escala los ejes automaticamente
unset log                              # quita la escala logaritmica (si la hubiera)
unset label                            # quita los titulos anteriores
set xtic auto                          # establece automaticamente las divisiones del eje x
set ytic auto                          # establece automaticamente las divisiones del eje y
set title "Spline cubico"
set xlabel "EJE x"
set ylabel "EJE y"
set grid
plot "poli.dat" title 'Polinomios Aproximantes Sj(x)' with lines,\
     "interp.dat" title 'Puntos Dato ' with points,\
     "original.dat" title 'Grafica Original ' with lines



