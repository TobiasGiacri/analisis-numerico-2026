# Script para graficar la solucion de una EDP-Eliptica
# Ultima actualizacion: 22/10/10
#set terminal png
set output 'imagen.png'
set pm3d map
set nokey
set title "Distribucion de Temperaturas en una placa rectangular"
splot 'edpe.dat' 
#with pm3d map , splot 'edpe.dat' 
