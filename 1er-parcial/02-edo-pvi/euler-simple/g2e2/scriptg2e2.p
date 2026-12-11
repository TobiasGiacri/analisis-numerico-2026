set autoscale
unset log
unset label 
set xtic auto
set ytic auto 

set title "G2E2"
set xlabel "x"
set ylabel "f(x)"

plot [0:0.09]"g2e2.txt" using 1:2 title "Euler simple" with lines,\
	 "g2e2.txt" using 1:3 title "Sol exacta" with lines,\
