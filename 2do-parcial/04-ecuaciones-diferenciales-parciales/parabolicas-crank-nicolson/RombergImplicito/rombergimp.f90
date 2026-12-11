PROGRAM romberg
IMPLICIT NONE
  
real(8),allocatable::v(:)
real(8) integral,h
integer q,n


  q=8 !intervalos o trapecios
  write(*,*)'Numero de intervalos = 2**n con n natural:',q
  h=0.5
  

  n=1+q      ! n= numero de puntos discretizados
  allocate (v(0:n))


  call discretizacion(v,n)

  integral=romber(n,h,v)
  write(*,*) 'el resultado de la integral por Romberg es=',integral 
CONTAINS
  
subroutine discretizacion(y,n)
real(8) y(n)
integer n

y(1) = 1.07                  !PUNTOS
y(2) = 3.3
y(3) = 4.5
y(4) = 1.07
y(5) = 3.3
y(6) = 4.5
y(7) = 5.53
y(8) = 5.32
y(9) = 2.5


end subroutine  

function trapecios(n,h,v)
  real(8) v(n),trapecios,h
  integer n
  trapecios=h*(v(1)+2*sum(v(2:n-1))+v(n))/2.0 
end function

function romber(n,h,v)
  integer n,i,j,nt,nv,step
  real(8) h,romber,v(n)
  real(8),allocatable::t(:)
  step=n-1   !STEP = numero de intervalos , n= numero de puntos
  nt=floor(((log(real(step)))/(log(2.0)))) !!     nt= dimension incial
  !write(*,*)'muestro la dimension inicial==',nt
  allocate(t(0:nt))
  !write(*,*),size(t)
  do i=0,nt
    t(i)=trapecios(int(2.**i)+1,(step*h),v(::step))  
    !write(*,*),t(i)
    step=step/2
  end do
  nv=nt-1
  do j=2,nt+1
    do i=0,nv
      t(i)=(4**(j-1)*t(i+1)-t(i))/(4**(j-1)-1)
    end do
    nv=nv-1
  end do
  romber=t(0)
end function

END PROGRAM
