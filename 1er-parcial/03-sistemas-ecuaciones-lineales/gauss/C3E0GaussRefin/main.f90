Program gaus
  integer, parameter :: n=4
  real(8),parameter :: cota=0.000001
  real(8),allocatable :: a(:,:),b(:),x(:),r(:)
  allocate (a(n,n))
  allocate (b(n),x(n),r(n))
  a(1,1)=2.; a(1,2)=0.; a(1,3)=0.; a(1,4)=0.; b(1)=3.
  a(2,1)=1.; a(2,2)=1.5; a(2,3)=0.; a(2,4)=0.; b(2)=4.5
  a(3,1)=0.; a(3,2)=-3.; a(3,3)=0.5; a(3,4)=0.; b(3)=-6.6
  a(4,1)=2.; a(4,2)=-2; a(4,3)=1.; a(4,4)=1.; b(4)=0.8
  call gauss(a,b,x)
  write(*,'(4f7.2)')x
  call RefGauss(a,b,x,r)
contains
subroutine Gauss(a,b,x)
  real(8) a(n,n),b(n),x(n),suma
  integer i,j
  real(8), allocatable :: matriz(:,:)
  allocate(matriz(n,n+1))
  do i=1,n
    matriz(i,1:n)=a(i,1:n)
  end do
  matriz(1:n,n+1)=b(1:n)
  do i=1,n-1
    matriz(i,:)=matriz(i,:)/matriz(i,i)
    matriz(i,i)=1.
    do j=i+1,n
      matriz(j,:)=matriz(j,:)-matriz(j,i)*matriz(i,:)
    end do
  end do
  matriz(n,:)=matriz(n,:)/matriz(n,n)
  x=matriz(:,n+1)
  do i=n-1,1,-1
    suma=0
    do j=i+1,n
      suma=suma+x(j)*matriz(i,j)
    end do
    x(i)=x(i)-suma
  end do    
end subroutine
subroutine RefGauss(a,b,x,r)
    real(8) a(n,n),b(n),x(n),r(n)
    real(8), allocatable ::  deltax(:), xRef(:)
    allocate(deltax(n))
    allocate(xRef(n))
    write(*,*)x
    write(*,*)matmul(a,x)
    write(*,*)b
    read(*,*)
    r=MatMul(a,x)-b
    do while (maxval(abs(r))>cota)
      call gauss(a,r,deltax)
      x=x-deltax
      r=MatMul(a,x)-b
    end do
    write(*,'(4f7.2)')r
    deallocate(deltax)
end subroutine 
end program
