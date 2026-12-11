set autoscale
unset log
unset label
set xtic auto
set ytic auto
set grid
set title "Funcion"
set xlabel "x"
set ylabel "y"
set xrange [-0.4: -0.2]
set yrange [-4: 1]
plot (x+1.0)/(x-1.0)-sin(3.0*x) title 'f(x)' with lines,\
     -2.0/(x-1.0)**2.0-3.0*cos(3.0*x) title 'fp(x)' with lines
