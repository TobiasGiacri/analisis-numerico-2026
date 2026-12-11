set autoscale
unset log
unset label 
set xtic auto
set ytic auto 

set title "G2E5A"
set xlabel "x"
set ylabel "f(x)"

plot "g2e5a.txt" using 2:3 title "Euler modificado" with lines,\
