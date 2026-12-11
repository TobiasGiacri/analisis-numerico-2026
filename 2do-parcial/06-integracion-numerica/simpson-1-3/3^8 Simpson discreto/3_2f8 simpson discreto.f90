!################# MODIFICAR DEL PROGRAMA #############
!Se aproxima con un polinomio interpolante de grado 3 y se obtiene:

!((La integral de f(x)dx de x0 hasta x3))=(3h\8)*(yo+3y1+3y2+y3)

!Error local=  - (3/80)*(h^5)*f''```(e) 


PROGRAM nombreProg

  IMPLICIT NONE

integer n,i,ii
real(8), allocatable :: y(:)
real(8) integral,h

n=7 !PUNTOS= CANTIDAD DE TRAPECIOS + 1

h=0.5 !DISTANCIA DE PUNTOS EQUIESPACIADOS

allocate (y(n))

call ingreso_datos(n,y)

integral=0
i=1
do while (i<n)
   ii=i + 3
   integral = integral + area_intervalo(n,h,y,i)
   write (*,*) 'Valor de la integral correspondiente al subintervalo (',i,ii,')'
   write(*,*) area_intervalo(n,h,y,i)
   i=i+3
end do


write(*,*) 'La integral vale,',integral


CONTAINS

subroutine ingreso_datos(n,y)

integer n
real(8) y(n)

y(1) = 1.07                  !PUNTOS
y(2) = 3.3
y(3) = 4.5
y(4) = 1.07
y(5) = 3.3
y(6) = 4.5
y(7) = 5.53
!y(8) = 5.32
!y(9) = 2.5


end subroutine

function area_intervalo(n,h,y,i)

integer n,i
real(8) y(n),area_intervalo,h

area_intervalo = (3.*h/8.) * (y(i) + 3*y(i+1) + 3*y(i+2) + y(i+3))

end function area_intervalo

END PROGRAM



