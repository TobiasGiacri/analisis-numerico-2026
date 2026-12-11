set autoscale
unset log
unset label
set xtic auto
set ytic auto
set grid
set title "Titulo"
set xlabel "x"
set ylabel "y"
plot x^2 + y^2 = 4 with lines,\
     y = 0 with lines
