#set terminal png
#set output 'imagen.png'
set autoscale
set pm3d map
set nokey
set title "Distribución de Temperaturas en una placa rectangular"
splot 'sol.dat'
