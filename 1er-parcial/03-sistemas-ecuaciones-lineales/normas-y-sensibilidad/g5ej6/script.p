reset
set autoscale
set pm3d map
set term wxt background rgb "gray75"
set ytic auto
set xtic 0.5
set ytic 3
set nokey
set title "Distribución de Temperaturas en varilla"
splot 'sol.dat
