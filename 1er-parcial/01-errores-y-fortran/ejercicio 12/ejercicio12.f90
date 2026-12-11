program doce
implicit none
integer,ALLOCATABLE :: A(:,:)
integer i,j,n,m
logical dom

dom=.true.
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

!calcular
DO i=1,n
   do j=1, m
    if (j /= i) then
     if (abs(A(i,j)) >= abs(A(i,i))) then
     dom=.false.
     end if
    end if
   end do  
END DO

!mostrar el resultado
write(*,*) dom
DEALLOCATE(A)
end

