#Script para graficar la solucion de una EDDP-Eliptica

#set terminal png
#set output 'imagen.png'
set pm3d map
set nokey
set title "Distribucion de las temperaturas en una placa rectangular"
splot 'elipticas.dat' 
