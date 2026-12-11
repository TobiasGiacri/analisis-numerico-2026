Program Laplace
  real(8),allocatable :: mat(:,:)
  real(8), parameter :: tol=0.001, long=10
  integer, parameter :: nx=120,ny=60
  integer i,j,n,m
  real(8) x,y,delta
  n=ny+2; m=nx+2
  allocate (mat(n,m))
  mat=0.; mat(1,:)=0.; mat(:,1)=0.; mat(n,:)=0.; mat(:,m)=100.
  open(unit=2,file='matriz.txt',status='replace')
  call eliptica(mat,delta)
  !call elipticasobrerelajada(mat)
  delta=long/(n-1); write(*,*)'Delta: ',delta
  y=0
  !armo archivo 
  do i=n,1,-1
    x=0
    do j=1,m
      write(2,'(3f10.4)')x,y,mat(i,j)
      x=x+delta
    end do
    y=y+delta
    write(2,*)
  end do    
  close(2)
  open(unit=2,file='plotear.p',status='replace')
  write(2,'(A)',advance='no')'plot [0:20][0:10]"matriz.txt" with image'
  call system("gnuplot -persist 'plotear.p'")
contains
subroutine eliptica(mat,delta)
  real(8) e,mat(n,m),delta !h=... coeficiente de transferencia de calor; tcamb=... temperatura del ambiente; k=... conduct termica
  real(8), allocatable :: matant(:,:)
  integer i,j
  allocate (matant(n,m))
  e=2*tol
  matant=mat;
  do while (e>tol)
  
    !si arriba tiene una condicion de Neumann:
    !si la derivada es igual a 0
    !do j=1,m
    !  mat(1,j)=mat(2,j)
    !end do
    !si la derivada es distinta de 0
    !  mat(1,j)=mat(2,j)-(mat(1,j)-tcamb)*h*delta/k
    !end do
    
    !si en la izq tiene una condicion de Neumann:
    !si la derivada es igual a 0
    !do i=1,n
    !  if (i==1) then
    !    mat(1,1)=mat(2,1)-(mat(i,1)-tcamb)*h*delta/k
    !  else
    !    mat(i,1)=mat(i-1,1)-(mat(i,1)-tcamb)*h*delta/k
    !  end if
    !si la derivada es distinta de 0
    !  if (i==1) then 
    !    mat(1,1)=mat(2,1)
    !  else
    !    mat(i,1)=mat(i-1,1)
    !  end if
    !end do
      
    !si en la derecha tiene una condicion de Neumann:
    !si la derivada es igual a 0
    !do i=1,n
    !  if (i==1) then
    !    mat(i,m)=mat(i+1,m)
    !  else
    !    mat(i,m)=mat(i-1,m)
    !  end if
    !si la derivada es distinta de 0
    !do i=1,n
    !  if (i==1) then 
    !    mat(1,m)=mat(2,m)-(mat(i,m)-tcamb)*h*delta/k
    !  else
    !    mat(i,m)=mat(i-1,m)-(mat(i,m)-tcamb)*h*delta/k
    !  end if
    !end do
    
    !si abajo tiene una condicion de Neumann:
    !si la derivada es igual a 0
    !do j=1,m
    !  mat(n,j)=mat(n-1,j)
    !end do
    !si la derivada es distinta de 0
    !  mat(n,j)=mat(n-1,j)-(mat(n,j)-tcamb)*h*delta/k
    !end do
    
    do i=2,n-1
      do j=2,m-1
        mat(i,j)=(mat(i-1,j)+mat(i,j-1)+mat(i+1,j)+mat(i,j+1))/4.
      end do
    end do
    
    e=maxval(abs(mat-matant))
    matant=mat;
    delta=delta
  end do
end subroutine
!subroutine elipticasobrerelajada(mat)
!  real(8) e,mat(n,m),w
!  real(8), allocatable :: Matant(:,:),r(:,:)
!  integer i,j
!  allocate (Matant(n,m),r(n,m))
!  e=2*tol
!  Matant=mat
!  w=4./(2.+sqrt(4.-((cos(3.14159/m-2.)+cos(3.14159/n-2.))**2)))
!  do while (e>tol)
!    do i=2,n-1
!      do j=2,m-1
!        r(i,j)=(mat(i-1,j)+mat(i,j-1)+mat(i+1,j)+mat(i,j+1)-4.*mat(i,j))/4.
!        mat(i,j)=mat(i,j)+w*r(i,j)
!      end do
!    end do
!    e=maxval(abs(mat-Matant))
!    Matant=mat;
!  end do
!end subroutine    
end program
