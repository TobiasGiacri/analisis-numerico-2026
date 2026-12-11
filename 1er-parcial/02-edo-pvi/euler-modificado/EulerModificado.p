set autoscale
unset log
unset label
set xtic auto
set ytic auto

set title "Valores de la Función"
set xlabel "x"
set ylabel "f(x)"
plot "EulerModificado.dat" using 1:2 title 'x1' with lines lt rgb "red",\
    "EulerModificado.dat" using 1:3 title 'x1 I' with lines lt rgb "green",\
    "EulerModificado.dat" using 1:4 title 'x1 II' with lines lt rgb "blue",\
    "EulerModificado.dat" using 1:5 title 'x2' with lines lt rgb "orange",\
    "EulerModificado.dat" using 1:6 title 'x2 I' with lines lt rgb "yellow",\
    "EulerModificado.dat" using 1:7 title 'x2 II' with lines lt rgb "black",\