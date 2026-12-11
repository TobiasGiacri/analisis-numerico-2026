set autoscale
unset log
unset label 
set xtic auto
set ytic auto 

set title "1er Parcial"
set xlabel "x"
set ylabel "f(x)"

plot "parcial_1.txt" using 1:2 title " f(x) " with lines lw 3 lc 1,\
	 
