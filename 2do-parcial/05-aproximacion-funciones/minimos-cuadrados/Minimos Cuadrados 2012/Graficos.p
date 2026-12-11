
set   autoscale                        # escala los ejes automaticamente
unset log                              # quita la escala logaritmica (si la hubiera)
unset label                            # quita los titulos anteriores
set xtic auto                          # establece automaticamente las divisiones del eje x
set ytic auto                          # establece automaticamente las divisiones del eje y
set grid
set title "....completar...."
set xlabel "x"
set ylabel "y"

plot  "Puntoscuadmin.dat" using 1:2 title 'Puntos' with points,\
      "Poliaprox.dat" using 1:2 title 'Polinomio aproximante' with lines