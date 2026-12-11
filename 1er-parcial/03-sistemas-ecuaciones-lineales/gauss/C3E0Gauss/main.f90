Program gaus
  integer, parameter :: n=4
  real(8),allocatable :: a(:,:),b(:),x(:)
  real(8) residuo
  allocate (a(n,n))
  allocate (b(n),x(n))
  
  a(1,1)=2.; a(1,2)=0.; a(1,3)=0.; a(1,4)=0.; b(1)=3.
  a(2,1)=1.; a(2,2)=1.5; a(2,3)=0.; a(2,4)=0.; b(2)=4.5
  a(3,1)=0.; a(3,2)=-3.; a(3,3)=0.5; a(3,4)=0.; b(3)=-6.6
  a(4,1)=2.; a(4,2)=-2; a(4,3)=1.; a(4,4)=1.; b(4)=0.8
  
  call gauss(a,b,x)
  write(*,'(4f7.2)')x
  residuo=maxval(abs(matmul(a,x)-b))
  write(*,*)'Residuo: ',residuo
contains
subroutine pivote(matriz,i)
  integer i,j,posi
  real(8) matriz(n,n+1),maxi,aux(n+1)
  maxi=abs(matriz(i,i)); posi=i
  do j=i+1,n
    if (abs(matriz(j,i))>maxi) then
      maxi=abs(matriz(j,i))
      posi=j
    end if
  end do
  aux=matriz(i,:)
  matriz(i,:)=matriz(posi,:)
  matriz(posi,:)=aux   
end subroutine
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
    call pivote(matriz,i)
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
end program
