!############### MODIFICAR DEL PROGRAMA ###############
!Método de Trapecios
!Dados dos puntos es posible aproximar por un polinomio interpolante de Newton de grado 1.
!Aproximando con un polinomio de 1er. Grado
!((La integral de f(x)dx de x0 a x1))= h\2*(y1+y2)
!Error= -h**3\12*f''(e1)     X0=<e1<=X1

PROGRAM Trapecio_discreto

  IMPLICIT NONE

integer n,i
real(8), allocatable :: y(:)
real(8) integral,h


write(*,*) 'numero de puntos,'
read(*,*) n
write(*,*) 'distancia de puntos equiespaciados'
read(*,*) h


allocate (y(n))

call ingreso_datos(n,y)

integral=0

do i=1, n-1
   integral = integral + area_intervalo(n,h,y,i)
   !write(*,*) area_intervalo(h,x),x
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

area_intervalo=(h/2.) * (y(i+1) + y(i))

end function area_intervalo

END PROGRAM



