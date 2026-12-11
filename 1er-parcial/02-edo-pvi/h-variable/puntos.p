set autoscale
unset log
unset label
set xtic auto
set ytic auto 

set title "curva"
set xlabel "x"
set ylabel "f(x)"


plot "puntos.dat" using 1:2  title 'Resultados1' with lines
#"datoshfijo.dat" using 1:3 title 'Resultados2' with lines
#"datoshfijo.dat" using 1:4 title 'Resultados3' with lines
#"datoshfijo.dat" using 1:5 title 'Resultados4' with lines
