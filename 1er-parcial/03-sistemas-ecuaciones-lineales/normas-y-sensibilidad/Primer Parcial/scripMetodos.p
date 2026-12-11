# Ejemplo de script Gnuplot, para graficar los datos 
# que se encuentran en un archivo llamado "Valores.dat"
# Este archivo se llama ejemploScript.p
set   autoscale                        # escala los ejes automaticamente
unset log                              # quita la escala logaritmica (si la hubiera)
unset label                            # quita los titulos anteriores
set xtic auto                          # establece automaticamente las divisiones del eje x
set ytic auto                          # establece automaticamente las divisiones del eje y
set grid
set title "EDO - PVI"
set xlabel "x"
set ylabel "y"

plot "Valores.dat" using 1:2 title "x1" with lines,\
     "Valores.dat" using 1:3 title "x2" with lines,\
     "Valores.dat" using 1:4 title "x3" with lines,\
