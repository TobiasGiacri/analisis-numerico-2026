set autoscale
unset log
unset label
f(x) = sin(x) * exp(x/20)
set style line 1 lt 1 lw 2 lc rgb 'green'

# Configurar la leyenda
set key inside top left

set title "Gráfico de funciones"
set xtic auto
set ytic auto
set xlabel "Eje X"
set ylabel "Eje Y"
set grid
# Graficar la función sin(x)*e^(x/20)
plot f(x) with lines ls 1 title 'sin(x) * exp(x/20)', \
     "polinomio.dat" using 1:2 with lines lt 2 lw 2 lc rgb 'red' title 'Polinomio'