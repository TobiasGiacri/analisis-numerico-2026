set autoscale
unset log 
unset label 
set xtic auto 
set ytic auto 
set title "Punto 13"
set xlabel "x"
set ylabel "y"
plot "rkf.dat" using 1:2 title 'y' with lines,\
"rkf.dat" using 1:3 title 'yp' with lines,\
"rkf.dat" using 1:4 title 'ypp' with lines
