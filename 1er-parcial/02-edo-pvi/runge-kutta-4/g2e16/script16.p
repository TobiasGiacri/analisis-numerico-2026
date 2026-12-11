set autoscale
unset log
unset label 
set xtic auto
set ytic auto 

set title "G2E6"
set xlabel "x"
set ylabel "f(x)"

plot "g2e16.txt" using 1:2 title "Posicion 1" with lines lc 1,\
	 "g2e16.txt" using 1:3 title "Velocidad 1" with lines lc 2,\
	 "g2e16.txt" using 1:4 title "Posicion 2" with lines lc 3,\
	 "g2e16.txt" using 1:5 title "Velocidad 2" with lines lc 4,\
	 "g2e16.txt" using 1:6 title "Posicion 3" with lines lc 5,\
	 "g2e16.txt" using 1:7 title "Velocidad 3" with lines lc 6,\
