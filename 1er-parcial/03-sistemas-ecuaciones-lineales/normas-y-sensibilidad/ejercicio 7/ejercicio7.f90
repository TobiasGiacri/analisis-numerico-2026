program siete
implicit none
integer,ALLOCATABLE :: A(:)
integer i,n,nor,aux

!en este caso, con norma se refiere al elemento con mayor valor absoluto
!leer la cantidad de elementos del vector
write(*,*) 'Ingrese la cantidad de elementos del vector'
read(*,*) n
ALLOCATE(A(n))

!cargar los elementos del vector
do i=1, n
   write(*,*) 'Ingrese el término ',i
   read(*,*) A(i)
end do

!calcular la norma
nor=0
DO i=1,n
   aux=abs(A(i))
   IF (aux>nor) THEN
      nor=aux
   END IF  
END DO

!mostrar el resultado
write(*,*) 'la norma del vector es: ',nor
DEALLOCATE(A)
end
