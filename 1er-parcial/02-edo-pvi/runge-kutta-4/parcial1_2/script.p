set autoscale
unset log
unset label 
set xtic auto
set ytic auto 

set title "Parcial1_2 Euler"
set xlabel "x"
set ylabel "f(x)"

plot "datoseuler.txt" using 1:2 title "Ca" with lines,\
     "datoseuler.txt" using 1:3 title "Cb" with lines,\
     "datoseuler.txt" using 1:4 title "Cc" with lines,\
     "datoseuler.txt" using 1:5 title "Cd" with lines
