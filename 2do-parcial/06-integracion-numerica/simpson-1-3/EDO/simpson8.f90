!################# MODIFICAR DEL PROGRAMA #############
!Se aproxima con un polinomio interpolante de grado 3 y se obtiene:

!((La integral de f(x)dx de x0 hasta x3))=(3h\8)*(yo+3y1+3y2+y3)

!Error local=  - (3/80)*(h^5)*f''```(e) 


PROGRAM nombreProg

  IMPLICIT NONE

integer n,i,ii
real(8), allocatable :: y(:)
real(8) integral,h


write(*,*) 'numero de puntos, - MULTIPLO DE 3 + 1 -'
read(*,*) n
write(*,*) 'distancia de puntos equiespaciados'
read(*,*) h


allocate (y(n))

call ingreso_datos(n,y)

integral=0
ii=1
do i=1, (n-1)/3
   integral = integral + area_intervalo(n,h,y,ii)
   write(*,*)'area del intervalo (x[',ii,'], x[',ii+3,'] = ', area_intervalo(n,h,y,ii)
   !read(*,*)
   ii=ii + 3
end do


write(*,*) 'La integral vale,',integral
read(*,*)


CONTAINS

subroutine ingreso_datos(n,y)

integer n,i
real(8) y(n)

open(unit=1,file='datos.dat',status='old')

do i=1, n
   read(1,*) y(i)
end do

close(1)

end subroutine

function area_intervalo(n,h,y,i)

integer n,i
real(8) y(n),area_intervalo,h

area_intervalo = (3.*h/8.) * (y(i) + 3*y(i+1) + 3*y(i+2) + y(i+3))

end function area_intervalo

END PROGRAM



