set autoscale
unset log
unset label 
set xtic auto
set ytic auto 

set title "G2E9"
set xlabel "x"
set ylabel "f(x)"

plot "g2e9.txt" using 1:2 title "Runge-Kutta Fehlberg" with lines lw 3 lc 2,\
