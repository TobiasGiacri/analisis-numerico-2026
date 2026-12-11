#Script para graficar la solucion de una EDDP-Elíptica

#set terminal png
#set output 'imagen.png'

set pm3d map
set nokey
set title "Título"
splot 'Solución elíptica.dat'
