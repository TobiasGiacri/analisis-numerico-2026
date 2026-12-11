set autoscale
unset log
unset label 
set xtic auto
set ytic auto 

set title "G2E4A"
set xlabel "x"
set ylabel "f(x)"

plot [0.0:1.0][-3.0:3.0]"g2e4b.txt" using 2:3 title "Euler mod" with lines,\
