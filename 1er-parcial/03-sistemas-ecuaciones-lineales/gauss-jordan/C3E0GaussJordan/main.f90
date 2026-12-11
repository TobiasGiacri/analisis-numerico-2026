Program gaus
  integer, parameter :: n=5
  integer i,j
  real(8),allocatable :: a(:,:),b(:),x(:),matinv(:,:)
  real(8) residuo
  allocate (a(n,n),matinv(n,n))
  allocate (x(n),b(n))
  
  a(1,1)=4.; a(1,2)=-1.; a(1,3)=0.; a(1,4)=1.;a(1,5)=2.; b(1)=-10.
  a(2,1)=0.; a(2,2)=-3.; a(2,3)=0.; a(2,4)=-2.;a(2,5)=3; b(2)=-7.
  a(3,1)=3.; a(3,2)=0.; a(3,3)=-6.; a(3,4)=-1.; a(3,5)=1.; b(3)=-22.
  a(4,1)=2.; a(4,2)=3.; a(4,3)=0.; a(4,4)=-7.; a(4,5)=-6; b(4)=20.
  a(5,1)=0.; a(5,2)=0.; a(5,3)=-3.; a(5,4)=-2.; a(5,5)=6.; b(5)=-19.
  !a(1,1)=2.; a(1,2)=0.; a(1,3)=0.; a(1,4)=0.; b(1)=3.
  !a(2,1)=1.; a(2,2)=1.5; a(2,3)=0.; a(2,4)=0.; b(2)=4.5
  !a(3,1)=0.; a(3,2)=-3.; a(3,3)=0.5; a(3,4)=0.; b(3)=-6.6
  !a(4,1)=2.; a(4,2)=-2; a(4,3)=1.; a(4,4)=1.; b(4)=0.8
  
  call gaussjordan(a,b,matinv,x)
  write(*,'(A)')'Soluciones:'
  write(*,'(5f6.2)')x
  write(*,'(A)')'Inversa:'
  do i=1,n
    do j=1,n
      write(*,'(f6.2)',advance='no')matinv(i,j)
    end do
    write(*,*)
  end do
  residuo=maxval(abs(matmul(a,x)-b))
  write(*,*)'Residuo: ',residuo
contains
subroutine pivote(matriz,i)
  integer i,j,posi
  real(8) matriz(n,2*n+1),maxi,aux(2*n+1)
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
subroutine gaussjordan(a,b,matinv,x)
  integer i,j
  real(8) a(n,n),b(n),x(n),matinv(n,n)
  real(8), allocatable :: matriz(:,:)
  allocate(matriz(n,2*n+1))
  do i=1,n
    matriz(i,1:n)=a(i,1:n)
  end do
  matriz(1:n,n+1)=b(1:n)
  matriz(:,(n+2):(2*n+1))=0
  do i=1,n
    matriz(i,n+1+i)=1 
  end do
  do i=1,n-1
    call pivote(matriz,i)
    matriz(i,:)=matriz(i,:)/matriz(i,i)
    matriz(i,i)=1.
    do j=i+1,n
      matriz(j,:)=matriz(j,:)-matriz(j,i)*matriz(i,:)
    end do
  end do
  matriz(n,:)=matriz(n,:)/matriz(n,n)
  do i=n,2,-1
    do j=i-1,1,-1
      matriz(j,:)=matriz(j,:)-matriz(j,i)*matriz(i,:)
    end do
  end do
  matinv=matriz(:,(n+2):(2*n+1))
  x=matriz(:,n+1)     
end subroutine
end program
