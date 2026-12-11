set autoscale
unset log
unset label
set xtic auto
set ytic auto

set title "Valores de la Función"
set xlabel "x"
set ylabel "f(x)"

plot "RungeKuttaFehlberg.dat" using 1:2 title 'y' with lines lt rgb "red",\
    "RungeKuttaFehlberg.dat" using 1:3 title 'yI' with lines lt rgb "green",\
    "RungeKuttaFehlberg.dat" using 1:4 title 'yII' with lines lt rgb "blue",\
    "RungeKuttaFehlberg.dat" using 1:5 title 'yIII' with lines lt rgb "orange",\