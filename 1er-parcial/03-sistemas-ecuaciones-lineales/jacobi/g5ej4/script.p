reset
set autoscale
set pm3d map
set term wxt background rgb "gray75"
set xtic 3
set ytic 3
set xrange [0:15]
set nokey
set title "Distribución de Temperaturas en una placa delgada"
splot 'sol.dat
