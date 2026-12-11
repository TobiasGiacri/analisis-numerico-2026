program G1X11

implicit none 

!declaracion de variables
integer n

!programa 
write(*,'(A40)') "ingrese dimension n de matriz de hilbert"
read(*,*) n
call hilbert(n)
CONTAINS


subroutine hilbert(n)
real(8),allocatable  :: mat(:,:)
integer n
integer i,j

allocate( mat(n,n))

do i=1, n
  do j = 1, n
    mat(i,j) = 1.0/(i+j+1)
    write(*,'(f8.4)', advance = 'no') mat(i,j)
  end do
    write(*,*)
end do
deallocate(mat)
end subroutine hilbert
end program G1X11
