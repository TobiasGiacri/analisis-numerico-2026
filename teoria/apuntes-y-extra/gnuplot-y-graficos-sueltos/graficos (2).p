set autoscale
unset log
unset label
set xrange [-10:10]
set yrange [-1:1]
set title "grafico"
set xlabel "x"
set ylabel "f(x)"

plot exp(x)-3*x with lines
   
