set autoscale
unset log
unset label
set xtic auto
set ytic auto
set grid
set title "EDO"
set xlabel
set ylabel

plot "resultados.dat" using 1:2 title 'metodo' with lines , "resultados.dat" using 1:3 title 'analitico' with lines
