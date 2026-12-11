set autoscale
unset log
unset label
set xtic auto
set ytic auto
set grid
set title "EDO"
set xlabel
set ylabel

plot "eulersimple.dat" using 1:2 title 'y' with lines, "eulersimple.dat" using 1:3 title 'Q1p' with lines , "eulersimple.dat" using 1:4 title 'Q2' with lines #, "RKF.dat" using 1:5 title 'Q2p' with lines
