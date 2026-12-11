set autoscale
unset log
unset label 
set xtic auto
set ytic auto 

set title "G2E8B"
set xlabel "x"
set ylabel "f(x)"

plot "g2e8b.txt" using 2:3 title "Runge-Kutta Fehlberg" with lines lw 3 lc 2,\
