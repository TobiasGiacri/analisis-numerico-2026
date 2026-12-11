program nueve
implicit none
integer i,n

open(1, file='valores.txt',status='replace')
!en este caso, con norma se refiere al elemento con mayor valor absoluto
!leer el tamaño de la matriz
write(*,*) 'Ingrese el numero'
read(*,*) n
write(1,*) n
close(1)
end program

