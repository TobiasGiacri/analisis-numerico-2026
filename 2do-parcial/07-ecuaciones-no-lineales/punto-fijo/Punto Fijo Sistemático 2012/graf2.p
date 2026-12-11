# Ejemplo de script Gnuplot, para graficar los datos 
unset   angles                      # escala los ejes automaticamente
unset log                              # quita la escala logaritmica (si la hubiera)
unset label                            # quita los titulos anteriores
set xtic auto                          # establece automaticamente las divisiones del eje x
set ytic auto                          # establece automaticamente las divisiones del eje y
set grid
set title "Funci�n"
set xlabel "x"
set ylabel "y"

plot "Grafpuntofijo.dat" using 1:2 title 'Funci�n F(x)' with lines,\
     "Grafpuntofijo.dat" using 1:4 title 'Funci�n F derivada' with lines
#     "Grafpuntofijo.dat" using 1:3 title 'y = x' with lines