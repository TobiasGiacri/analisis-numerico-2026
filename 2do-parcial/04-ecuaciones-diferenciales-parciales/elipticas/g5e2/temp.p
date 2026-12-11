# Script para graficar la solucion de una EDP-Eliptica
#set terminal png
#set output 'imagen.png'
set pm3d map
set nokey
set title "Distribucion de Temperaturas en una placa rectangular"
splot 'solucion.txt'
