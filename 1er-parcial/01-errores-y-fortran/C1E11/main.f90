Program hil
implicit none
  integer,allocatable :: mat(:,:)
  integer n
  read(*,*)n
  allocate(mat(n,n+1))
  call armar
  deallocate(mat)
contains
subroutine armar
  integer i,j
  do i=1,n
    do j=1,n
      mat(i,j)=(i+j-1)
      write(*,'(A,i2,A)',advance='no')'1/',mat(i,j),'    '
    end do
    write(*,*)
  end do
end subroutine
end program       
