set autoscale
unset log
unset label 
set xtic auto
set ytic auto 

set title "G2E7A"
set xlabel "x"
set ylabel "f(x)"

plot "g2e7a.txt" using 2:3 title "Runge-Kutta" with lines lw 3 lc 2,\
