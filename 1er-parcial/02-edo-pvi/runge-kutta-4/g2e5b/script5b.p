set autoscale
unset log
unset label 
set xtic auto
set ytic auto 

set title "G2E5B"
set xlabel "x"
set ylabel "f(x)"

plot "g2e5b.txt" using 2:3 title "Runge-Kutta" with lines,\
