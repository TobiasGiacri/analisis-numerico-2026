program ocho
implicit none
integer,ALLOCATABLE :: A(:,:)
integer i,j,n,m,nor,aux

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

!calcular la norma
nor=0
DO i=1,n
   do j=1, m
     aux=abs(A(i,j))
     IF (aux>nor) THEN
       nor=aux
     END IF
   end do    
END DO

!mostrar el resultado
write(*,*) 'la norma del vector es: ',nor
DEALLOCATE(A)
end
