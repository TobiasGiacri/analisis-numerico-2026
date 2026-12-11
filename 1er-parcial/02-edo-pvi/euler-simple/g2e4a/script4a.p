set autoscale
unset log
unset label 
set xtic auto
set ytic auto 

set title "G2E4A"
set xlabel "x"
set ylabel "f(x)"

plot [1.0:3.0]"g2e4a.txt" using 1:2 title "Euler mod" with lines,\
