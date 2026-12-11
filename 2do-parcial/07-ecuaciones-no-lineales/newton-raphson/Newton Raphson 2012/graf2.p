# Ejemplo de script Gnuplot, para graficar los datos 
unset   angles                      # escala los ejes automaticamente
unset log                              # quita la escala logaritmica (si la hubiera)
unset label                            # quita los titulos anteriores
set xtic auto                          # establece automaticamente las divisiones del eje x
set ytic auto                          # establece automaticamente las divisiones del eje y
set grid
set title "Función"
set xlabel "x"
set ylabel "y"

plot "GrafNewtonpoli.dat" using 1:2 title 'Función' with lines,\
     "GrafNewtonpoli.dat" using 1:3 title 'Derivada' with lines