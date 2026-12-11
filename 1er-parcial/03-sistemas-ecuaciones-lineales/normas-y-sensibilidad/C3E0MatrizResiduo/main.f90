Program gaus
  integer, parameter :: n=4
  integer i,j
  real(8),allocatable :: a(:,:),matinv(:,:),residuo(:,:),ident(:,:)
  allocate (a(n,n),matinv(n,n),residuo(n,n),ident(n,n))
  ident(:,:)=0
  do i=1,n
    ident(i,i)=1
  end do  
  
  a(1,1)=4.5556; a(1,2)=0.0345; a(1,3)=12.0009; a(1,4)=-1.9987
  a(2,1)=0.567; a(2,2)=1.3456; a(2,3)=1234.9; a(2,4)=34.5
  a(3,1)=4.56; a(3,2)=0.1; a(3,3)=12; a(3,4)=-2.
  a(4,1)=38.01; a(4,2)=-3.67; a(4,3)=2.1; a(4,4)=-3.
  
  call gaussjordan(a,matinv)
  residuo=matmul(a,matinv)-ident
  do i=1,n
    do j=1,n
      write(*,*)residuo(i,j)
    end do
  end do
  write(*,*)'Norma de matriz residuo: ',normamat(residuo)
contains
subroutine pivote(matriz,i)
  integer i,j,posi
  real(8) matriz(n,2*n+1),maxi,aux(2*n+1)
  maxi=matriz(i,i); posi=i
  do j=i+1,n
    if (matriz(j,i)>maxi) then
      maxi=matriz(j,i)
      posi=j
    end if
  end do
  aux=matriz(i,:)
  matriz(i,:)=matriz(posi,:)
  matriz(posi,:)=aux   
end subroutine
subroutine gaussjordan(a,matinv)
  integer i,j
  real(8) a(n,n),matinv(n,n)
  real(8), allocatable :: matriz(:,:)
  allocate(matriz(n,2*n))
  do i=1,n
    matriz(i,1:n)=a(i,1:n)
  end do
  matriz(:,(n+1):(2*n))=0
  do i=1,n
    matriz(i,n+i)=1 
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
  matinv=matriz(:,(n+1):(2*n))     
end subroutine
function normamat(mat)
  real(8) mat(n,n),normamat,v(n)
  integer i,j
  normamat=0
  do i=1,n
    do j=1,n
      v(j)=abs(mat(i,j))
    end do
    if (sum(v)>normamat) then
      normamat=(abs(sum(v)))
    end if  
  end do
end function  
end program
