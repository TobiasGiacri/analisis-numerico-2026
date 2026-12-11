# Ejemplo de script Gnuplot, para graficar los datos 
# que se encuentran en un archivo llamado "euler.dat"
# Este archivo se llama   ejemploScript.p
set   autoscale                        # escala los ejes automaticamente
unset log                              # quita la escala logaritmica (si la hubiera)
unset label                            # quita los titulos anteriores
set xtic auto                          # establece automaticamente las divisiones del eje x
set ytic auto                          # establece automaticamente las divisiones del eje y
set grid
set title "Euler"
set xlabel "x"
set ylabel "y"
set yrange [-5:25]

plot  "vrabiescu.txt"  using 1:2 with lines,\
      "vrabiescu.txt"  using 1:3 with lines

