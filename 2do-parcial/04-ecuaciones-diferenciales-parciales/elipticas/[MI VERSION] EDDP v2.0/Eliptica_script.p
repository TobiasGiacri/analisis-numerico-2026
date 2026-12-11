#Script para graficar la solucion de una EDDP-Elíptica

#set terminal png
#set output 'imagen.png'

set pm3d map
set nokey
set title "Elíptica"
splot 'Solución elíptica.dat'
