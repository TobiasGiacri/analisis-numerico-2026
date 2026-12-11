set autoscale
unset log
unset label 
set xtic auto
set ytic auto 

set title "G2E12"
set xlabel "x"
set ylabel "f(x)"

plot "g2e12.txt" using 2:3 title " y' " with lines lw 3 lc 1,\
	 "g2e12.txt" using 2:4 title " y'' " with lines lw 3 lc 2,\
