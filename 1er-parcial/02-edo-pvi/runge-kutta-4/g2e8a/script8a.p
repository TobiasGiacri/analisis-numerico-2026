set autoscale
unset log
unset label 
set xtic auto
set ytic auto 

set title "G2E8A"
set xlabel "x"
set ylabel "f(x)"

plot "g2e8a.txt" using 2:3 title "paso h" with lines,\

