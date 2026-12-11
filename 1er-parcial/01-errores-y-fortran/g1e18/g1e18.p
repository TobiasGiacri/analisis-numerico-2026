set autoscale
unset log
unset label
set xtic auto
set ytic auto

set title "g1e18"
set xlabel "x"
set ylabel "f(x)"

set xrange[0.0:5.0]
set yrange[-5.0:5.0]

plot "data.txt" using 1:2 with points pt 7,\
	 "data.txt" using 1:3 with lines,\
	 "data.txt" using 1:4 with linespoints pt 7
