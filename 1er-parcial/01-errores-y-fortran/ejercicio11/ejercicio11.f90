program once
implicit none
real,ALLOCATABLE :: M(:,:)
integer i,j,a

!---------------Programa principal-------------
!leer el tamaño de la matriz
write(*,*) 'Ingrese el tamaño de la matriz'
read(*,*) a
ALLOCATE(M(a,a))
call hilbert(a)
!Escribir la matriz
 do i=1, a
   do j=1, a
     write(*,'(F12.9)',ADVANCE='NO')M(i,j)
   end do
   write(*,*)' '
end do
DEALLOCATE(M)
!----------------------------------------------

CONTAINS
!---------------------Subrutinas---------------
SUBROUTINE hilbert(n)
 integer i,j,n
 !Calcular la matriz
 do i=1, n
   do j=1, n
     M(i,j)= (1/(real(i)+real(j)-1))
   end do
 end do
END SUBROUTINE hilbert
!----------------------------------------------

end program
