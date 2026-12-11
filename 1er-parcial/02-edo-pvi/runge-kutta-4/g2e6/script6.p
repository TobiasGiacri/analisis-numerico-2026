set autoscale
unset log
unset label 
set xtic auto
set ytic auto 

set title "G2E6"
set xlabel "x"
set ylabel "f(x)"

plot "g2e6.txt" using 2:3 title "Runge-Kutta" with lines,\
