program ocho
implicit none
real,ALLOCATABLE :: A(:,:)
integer i,j,n,m

!leer el tamaño de la matriz
write(*,*) 'Ingrese el tamaño de la matriz'
read(*,*) n
m=n
ALLOCATE(A(n,m))

!Calcular la matriz
do i=1, n
   do j=1, m
     A(i,j)= (1/(real(i)+real(j)-1))
   end do
end do

!Abrir el archivo
open(1, file='hilbert.dat',status='replace')

!Escribir en el archivo
do i=1, n
   do j=1, m
     write(1,'(F12.9)',ADVANCE='NO')A(i,j)
   end do
   write(1,*)' '
end do

!Cerrar el archivo
close(1)

DEALLOCATE(A)
end program
