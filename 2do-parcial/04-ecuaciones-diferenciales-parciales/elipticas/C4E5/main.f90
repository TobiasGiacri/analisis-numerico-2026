Program Laplace
  real(8),allocatable :: mat(:,:)
  real(8), parameter :: tol=0.001, long=8
  integer, parameter :: nx=4,ny=3
  integer i,j,n,m
  real(8) x,y,delta
  n=ny+2; m=nx+2
  allocate (mat(n,m))
  mat=0.
  mat(2,2)=50.; mat(4,5)=100.;mat(2,4)=100.; mat(2,5)=100.; mat(1,3)=100.;mat(1,4)=100.
  mat(2,6)=100.;mat(3,6)=100.
  open(unit=2,file='matriz.txt',status='replace')
  call eliptica(mat)
  !call elipticasobrerelajada(mat)
  delta=long/(n-1); write(*,*)delta
  y=0
  do i=1,n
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
  write(2,'(A)',advance='no')'plot [0:10][0:8]"matriz.txt" with image'
  call system("gnuplot -persist 'plotear.p'")
contains
subroutine eliptica(mat)
  real(8) e,mat(n,m)
  real(8), allocatable :: MAtant(:,:)
  integer i,j
  allocate (Matant(n,m))
  e=2*tol
  Matant=mat;
  do while (e>tol)
    do i=2,n-1
      do j=2,m-1
        mat(i,j)=(mat(i-1,j)+mat(i,j-1)+mat(i+1,j)+mat(i,j+1))/4.
      end do
    end do
    e=maxval(abs(mat-Matant))
    Matant=mat;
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
