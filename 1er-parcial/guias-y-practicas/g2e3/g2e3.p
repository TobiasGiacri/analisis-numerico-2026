set autoscale
unset log
unset label 
set xtic auto
set ytic auto 

set title "G2E3"
set xlabel "x"
set ylabel "f(x)"

plot [0:0.5]"g2e3.txt" using 1:2 title "Euler simple" with lines,\
	 "g2e2.txt" using 1:3 title "Sol exacta" with lines,\
