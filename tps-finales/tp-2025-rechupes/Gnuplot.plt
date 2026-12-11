cd "Archivos"

set pm3d map
set nokey
set xlabel "Eje X [m]"
set ylabel "Eje Y [m]"
set title "Difusion t=0 --> t_{cierre}"
set terminal gif animate delay 20 size 1000,1000
set output "Animacion.gif"

k = 3
do for[i=3:157]{
splot "Plot.dat" using 1:2:k
k = k + 10
}
