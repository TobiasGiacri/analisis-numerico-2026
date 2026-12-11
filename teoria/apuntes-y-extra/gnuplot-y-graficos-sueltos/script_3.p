set terminal png
set output 'Laplace.png'

set pm3d map
set nokey
set title "Distribucion de temperaturas en una placa rectangular (Laplace)"
splot "surface.dat"

