Program jac
  integer, parameter :: n=5
  real(8),parameter :: cota=0.00001
  real(8),allocatable :: a(:,:),b(:),x(:)
  allocate (a(n,n))
  allocate (b(n),x(n))
  
  a(1,1)=4.; a(1,2)=-1.; a(1,3)=0.; a(1,4)=1.;a(1,5)=2.; b(1)=-10.
  a(2,1)=0.; a(2,2)=-3.; a(2,3)=0.; a(2,4)=-2.;a(2,5)=3; b(2)=-7.
  a(3,1)=3.; a(3,2)=0.; a(3,3)=-6.; a(3,4)=-1.; a(3,5)=1.; b(3)=-22.
  a(4,1)=2.; a(4,2)=3.; a(4,3)=0.; a(4,4)=-7.; a(4,5)=-6; b(4)=20.
  a(5,1)=0.; a(5,2)=0.; a(5,3)=-3.; a(5,4)=-2.; a(5,5)=6.; b(5)=-19.
  
  xi=0.
  
  call jacobi(a,b,x)
  write(*,'(5f7.2)')x
contains
subroutine jacobi(a,b,x)
  real(8) a(n,n),b(n),x(n),suma,error,xant(n)
  integer i,j,iter
  error=2*cota
  iter=0
  do while (error>cota)
    iter=iter+1
    xant=x
    do i=1,n
      suma=0
      do j=1,i-1
        suma=suma+a(i,j)*x(j)/a(i,i)
      end do
      do j=i+1,n
        suma=suma+a(i,j)*x(j)/a(i,i)
      end do
      x(i)=b(i)/a(i,i)-suma
    end do
!   error=maxval(abs(x-xant))
    error=maxval(abs(matmul(a,x)-b))     
    xant=x     
  end do
  write(*,*)'Error: ',error
  write(*,'(A,i5)')'Iteraciones: ',iter
end subroutine
end program
