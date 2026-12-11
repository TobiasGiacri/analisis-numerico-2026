

set autoscale
unset log
unset label
set xtic auto
set ytic auto
set title "Perfil de velocidades del flujo de un liquido en el interior de un tubo"
set xlabel "x"
set ylabel "P(x)"
set grid
plot "puntos.dat" lt 3 title 'Puntos', \
     "polinomio.dat" using 1:2 title 'Minimos cuadrados' with lines, \
     (-1.737149*x**11 + 32.215885*x**10 - 263.570355*x**9 + 1252.545297*x**8 \
     - 3830.289589*x**7 + 7885.981626*x**6 - 11105.412389*x**5 \
     + 10637.651783*x**4 - 6742.619604*x**3 + 2666.111142*x**2 \
     - 582.494020*x + 52.450604121899744) title 'Lagrange' with lines