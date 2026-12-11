program trece
implicit none
integer,ALLOCATABLE :: A(:,:)
integer i,j,n,m

!en este caso, con norma se refiere al elemento con mayor valor absoluto
!leer el tamaño de la matriz
write(*,*) 'Ingrese la cantidad de filas de la matriz'
read(*,*) n
write(*,*) 'Ingrese la cantidad de columnas de la matriz'
read(*,*) m
ALLOCATE(A(n,m))

!cargar los elementos de la matriz
do i=1, n
   do j=1, m
      write(*,*) 'Ingrese el término ',i,',',j
      read(*,*) A(i,j)
   end do
end do

!mostrar el resultado
if (abs(maxval(A))> abs(minval(A)))then
write(*,*) 'la norma del vector es: ',maxval(A)
else
write(*,*) 'la norma del vector es: ',abs(minval(A))
end if
DEALLOCATE(A)
end
