program g1e13
   implicit none
   integer n
   real, allocatable :: v(:)
   write(*,*)'ingrese la dimension del vector'
   read(*,*)n
   allocate(v(n))
   call vector(n,v)
   write(*,*)'el valor de la norma es: '
   write(*,*)norma(v,n)
contains 
   real function norma(v,n)
   
       integer n
       real v(n)
       norma = MAXVAL(v,n)
   end function norma
end program

subroutine vector(n,v)
   implicit none
   integer i,n
   real v(n)
   do i=1,n,1
      v(i) = i+i
   end do
end subroutine
