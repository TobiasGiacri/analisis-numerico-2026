set autoscale
unset log
unset label 
set xtic auto
set ytic auto 

set title "G2E14"
set xlabel "x"
set ylabel "f(x)"

plot "g2e14.txt" using 2:3 title "Runge-Kutta Fehlberg" with lines lw 3 lc 1,\
	 "g2e14.txt" using 2:4 title "Runge-Kutta Fehlberg" with lines lw 3 lc 3,\
	 "g2e14.txt" using 2:5 title "Runge-Kutta Fehlberg" with lines lw 3 lc 5,\
