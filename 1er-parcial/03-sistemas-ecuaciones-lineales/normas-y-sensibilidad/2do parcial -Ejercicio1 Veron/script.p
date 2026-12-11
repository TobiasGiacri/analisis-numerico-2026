set autoscale
unset log
unset label
set xtic auto
set ytic auto
set grid
set title "Temperatura en el centro de la barra"
set xlabel "tiempo"
set ylabel "Temperatura"
plot "EDPp.dat" using 1:10 title "Curva" with lines,\

