# Ejemplo de script Gnuplot, para graficar los datos 
# que se encuentran en un archivo llamado "valores.dat"
# Este archivo se llama   ejemploScript.p
set   autoscale                        # escala los ejes automaticamente
unset log                              # quita la escala logaritmica (si la hubiera)
unset label                            # quita los titulos anteriores
set xtic auto                          # establece automaticamente las divisiones del eje x
set ytic auto                          # establece automaticamente las divisiones del eje y
set grid
set title "Grafico"
set xlabel "x"
set ylabel "y"

plot  "puntos.dat" using 1:2 title 'Resultados' with lines 
#"puntos.dat" using 1:3 title 'Resultados' with lines
#"puntos.dat" using 1:4 title 'Resultados' with lines
