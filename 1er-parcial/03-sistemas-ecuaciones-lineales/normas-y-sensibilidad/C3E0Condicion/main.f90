Program gaus
  integer, parameter :: n=3
  integer i
  real(8),allocatable :: a(:,:),b(:),x(:),matinv(:,:),ident(:,:)
  real(8) cond
  allocate (a(n,n),matinv(n,n),ident(n,n))
  allocate (x(n),b(n))
  
  a(1,1)=3.02; a(1,2)=-1.05; a(1,3)=2.53; b(1)=-1.61 !; a(1,4)=1.;a(1,5)=2.; b(1)=-10.
  a(2,1)=4.33; a(2,2)=0.56; a(2,3)=-1.78; b(2)=7.23 !; a(2,4)=-2.;a(2,5)=3; b(2)=-7.
  a(3,1)=-0.83; a(3,2)=-0.54; a(3,3)=1.47; b(3)=-3.38 !; a(3,4)=-1.; a(3,5)=1.; b(3)=-22.
  !a(4,1)=2.; a(4,2)=3.; a(4,3)=0.; a(4,4)=-7.; a(4,5)=-6.; b(4)=20.
  !a(5,1)=0.; a(5,2)=0.; a(5,3)=-3.; a(5,4)=-2.; a(5,5)=6.; b(5)=-19.
  
  ident=0.
  do i=1,n
    ident(i,i)=1.
  end do
  
  call gaussjordan(a,b,matinv,x)
  cond=normamat(a)*normamat(matinv)
  write(*,'(A,f7.2)')'Condicion: ',cond
  call perturbacionA(a,b,x)
!  call perturbacionB(a,b,x)
!  call perturbacionX(x,cond)
!  call cotaerrelativo(a,b,cond)
  
contains
!subroutine cotaerrelativo(a,b,cond)
!  real(8),allocatable :: perta(:,:),pertb(:)
!  real(8) a(n,n),x,cond,b(n)
!  allocate (perta(n,n),pertb(n))
!  perta=0.1
!  pertb=0.
!  write(*,*)(normamat(perta)/normamat(a))*100 !se produjo ese % de modif. en la matriz A
!  x=(cond*(normamat(perta)/normamat(a)+(maxval(abs(pertb))/maxval(abs(b))))/(1-cond*(normamat(perta)/normamat(a))))*100
!  write(*,'(A,f10.2,A)')'Modificacion menor igual al ',x,'% de la matriz x' 
!end subroutine 
!subroutine perturbacionX(x,cond)
!  real(8),allocatable :: pert(:)
!  real(8) cond,x(n),a
!  allocate (pert(n))
!  pert=x
!  pert(1)=x(1)-1.12767729; pert(2)=x(2)-6.52208910; pert(3)=x(3)-0.73326549
!  write(*,*)(maxval(abs(pert))/maxval(abs(x)))*100 !se produjo ese % de modif. en la el vec x
!  a=(maxval(abs(pert))/(maxval(abs(x))*cond))*100
!  write(*,'(A,f6.2,A)')'Modificacion mayor o igual al ',a,'% de la matriz a o b' 
!end subroutine 
!subroutine perturbacionB(a,b,x)
!  real(8),allocatable :: pert(:)
!  real(8) b(n),a(n,n),x(n),xx(n),matinv(n,n),y
!  allocate (pert(n))
!  pert=b
!  pert(1)=pert(1)-0.1
!  call gaussjordan(a,pert,matinv,xx)
!  pert=b-pert
!  write(*,*)b
!  write(*,*)(maxval(abs(pert))/maxval(abs(b)))*100,'% de mod en B'
!  xx=x-xx
!  y=(maxval(abs(xx))/maxval(abs(x)))*100
!  write(*,*)'Modificacion del ',y,'% de la matriz x' 
!end subroutine 
subroutine perturbacionA(a,b,x)
  real(8),allocatable :: pert(:,:)
  real(8) a(n,n),b(n),x(n),xx(n),y,matinv(n,n)
  allocate (pert(n,n))
  pert=a
  pert(1,1)=pert(1,1)-0.02
  call gaussjordan(pert,b,matinv,xx)
  pert=a-pert
  write(*,*)(normamat(pert)/normamat(a))*100,'% de mod en A'
  xx=x-xx
  y=(maxval(abs(xx))/maxval(abs(x)))*100
  write(*,'(A,f6.2,A)')'Modificacion del ',y,'% de la matriz x' 
end subroutine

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
