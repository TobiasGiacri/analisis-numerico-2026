set autoscale
unset log
unset label
set xtic auto
set ytic auto
set grid
set title "EDO"
set xlabel
set ylabel

plot "variaciondeh.dat" using 1:2 title 'h' with lines
