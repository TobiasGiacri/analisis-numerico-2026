program G1X10

implicit none 

!declaracion de variables
integer n

!programa 
write(*,'(A40)') "ingrese dimension n de matriz de hilbert"
read(*,*) n
call hilbert(n)
CONTAINS


subroutine hilbert(n)
integer n
integer i,j

REAL, DIMENSION(n,n) :: mat
open (unit = 1,file = 'hilbert.dat')
do i=1, n
  do j = 1, n
    mat(i,j) = 1.0/(i+j+1)
    write (1,'(f8.4)') mat(i,j)
    write(*,'(f8.4)', advance = 'no') mat(i,j)
  end do
    write(*,*)
end do
close(1)
end subroutine hilbert
end program G1X10
