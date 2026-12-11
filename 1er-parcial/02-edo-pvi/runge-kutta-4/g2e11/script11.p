set autoscale
unset log
unset label 
set xtic auto
set ytic auto 

set title "G2E10"
set xlabel "x"
set ylabel "f(x)"

plot "g2e10.txt" using 2:3 title " Q' " with lines lw 3 lc 1,\
	 "g2e10.txt" using 2:4 title " Q'' " with lines lw 3 lc 2,\
