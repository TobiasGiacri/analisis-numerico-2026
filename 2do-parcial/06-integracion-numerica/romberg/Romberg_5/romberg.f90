!Aunque el método de los trapecios es muy sencillo de aplicar, carece de la exactitud requerida habitualmente.

! La integración de Romberg es un método que utiliza inicialmente los valores obtenidos por el método de los 
!trapecios y posteriormente aplica el proceso conocido como extrapolación de Richardson para obtener correcciones 
!a las aproximaciones anteriores.

!Error global = (a-b)/12 ·h2·f''( ?)  =(a-b)3/(12·n2) ·f''( ?)

!! Entrada= Funcion (en subrutina discretizacion) !!
!
!
!
!
PROGRAM Romberg
  IMPLICIT NONE
  
real(8),allocatable::v(:)
real(8) a,b,integral,h
integer q,n



write(*,*)'Número de intervalos = 2**n con n natural: '
read(*,*)q
write(*,*)'Limite Inferior: '
read(*,*)a
write(*,*)'Limite Superior: '
read(*,*)b

n=1+q                                        ! n=numero de puntos discretizados
h=(b-a)/q                                    ! h=longitud de cada subintervalo de discretizacion
allocate (v(0:n))


call discretizacion(a,n,h,v)
integral=trapecios(n,h,v)
write(*,*) 'Integral aproximada por trapecios: ',integral 
integral=romber(n,h,v)
write(*,*) 'Integral aproximada por Romberg: ',integral 
CONTAINS
  
subroutine discretizacion(a,n,h,v)
real(8) v(n)
real(8) a,x,h
integer n,i


x=a
do i=1,n

v(i)= 0.235+101062.588*x+4314990133.99*(x**2)-935161458941254.88*(x**3)+2.813E19*(x**4)
!write (*,*) size(v),i,x,v(i)

x=x+h

end do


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
step=n-1  !    STEP = numero de intervalos , n= numero de puntos
nt=((log(real(step)))/(log(2.0))) !!     nt= dimension incial
!write(*,*), 'muestro la dimension inicial==',nt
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



