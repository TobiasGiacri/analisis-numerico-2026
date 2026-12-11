set autoscale
unset log
unset label
set xtic auto
set ytic auto
set grid
set title "Titulo"
set xlabel "x"
set ylabel "y"
plot "archA.dat" using 1:2 title "Archivo A" with lines,\
     "archB.dat" using 1:2 title "Raiz" with circles,\
     0 title "Cero" with lines
