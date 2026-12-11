 set autoscale
 unset log                              # quita la escala logaritmica (si la hubiera)
 unset label                            # quita los titulos anteriores
 set xtic auto                          # establece automaticamente las divisiones del eje x
 set ytic auto                          # establece automaticamente las divisiones del eje y
 set grid
 set title " EDO PVI "
 set xlabel "x"
 set ylabel "y"
 plot "datoshvariable.dat" using 1:2 title "x(t)" with lines,\
 "datoshvariable.dat" using 1:3 title "x(t)" with lines,\
 "datoshvariable.dat" using 1:4 title "x(t)" with lines
 #"datoshvariable.dat" using 1:5 title "x(t)" with lines
