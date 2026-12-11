set autoscale
unset log
unset label 
set xtic auto
set ytic auto 

set title "G2E13"
set xlabel "x"
set ylabel "f(x)"

plot "g2e13.txt" using 1:2 title "Posicion Masa 1" with lines lw 3 lc 1,\
	 "g2e13.txt" using 1:3 title "Velocidad Masa 1" with lines lw 3 lc 2,\
	 "g2e13.txt" using 1:4 title "Posicion Masa 2" with lines lw 3 lc 3,\
	 "g2e13.txt" using 1:5 title "Velocidad Masa 2" with lines lw 3 lc 4,\
