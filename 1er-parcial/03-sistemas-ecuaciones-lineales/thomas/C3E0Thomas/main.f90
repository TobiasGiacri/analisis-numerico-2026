Program gaus
  integer, parameter :: n=10
  real(8),allocatable :: matriz(:,:),x(:),d(:),u(:),l(:)
  allocate (matriz(n,n+1))
  allocate (x(n),d(n),u(n),l(n))
  matriz(:,:)=0
  do i=1,n
    matriz(i,i)=1
    d(i)=matriz(i,i)
    matriz(i,i+1)=4
  end do
  l(1)=0; u(n)=0
  do i=2,n
    matriz(i,i-1)=4
    l(i)=matriz(i,i-1)
  end do
  do i=1,n-1
    matriz(i,i+1)=4
    u(i)=matriz(i,i+1)
  end do
  matriz(1,11)=10; matriz(2,11)=20; matriz(3,11)=30; matriz(4,11)=10; matriz(5,11)=5
  matriz(6,11)=5; matriz(7,11)=10; matriz(8,11)=30; matriz(9,11)=20; matriz(10,11)=10
  call thomas(matriz,x,u,l,d)
  write(*,'(10f7.2)')x
contains
subroutine thomas(matriz,x,u,l,d)
  real(8) matriz(n,n+1),x(n),d(n),l(n),u(n)
  integer i
  x(:)=matriz(:,n+1)
  do i=1,n-1
    u(i)=u(i)/d(i)
    x(i)=x(i)/d(i)
    d(i)=1.
    d(i+1)=d(i+1)-l(i+1)*u(i)
    x(i+1)=x(i+1)-l(i+1)*x(i)
    l(i+1)=0.
  ENDDO
  x(n)=x(n)/d(n)
  do i=n-1,1,-1
    x(i)=x(i)-u(i)*x(i+1)/d(i)
  end do
end subroutine
end program
