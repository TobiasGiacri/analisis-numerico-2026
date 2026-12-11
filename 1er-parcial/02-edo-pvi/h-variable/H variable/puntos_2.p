set autoscale
unset log
unset label
set xtic auto
set ytic auto 

set title "Ejercicio 12"
set xlabel "x"
set ylabel "Temp"


plot "EDPp.dat" using 1:2  title 't0' with lines,\
     "EDPp.dat" using 1:3  title 't1' with lines,\
     "EDPp.dat" using 1:3  title 't2' with lines,\
     "EDPp.dat" using 1:3  title 't3' with lines,\
     "EDPp.dat" using 1:3  title 't4' with lines,\
     "EDPp.dat" using 1:3  title 't5' with lines,\
     "EDPp.dat" using 1:3  title 't6' with lines,\
     "EDPp.dat" using 1:3  title 't7' with lines,\
     "EDPp.dat" using 1:3  title 't8' with lines,\
     "EDPp.dat" using 1:3  title 't9' with lines,\
     "EDPp.dat" using 1:3  title 't10' with lines,\
     "EDPp.dat" using 1:3  title 't11' with lines,\
