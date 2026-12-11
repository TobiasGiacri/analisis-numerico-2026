!################# MODIFICAR DEL PROGRAMA ####################
!Aproximando con un polinomio de 2do. Grado, obtenemos: 

!((La integral de f(x)dx de x0 hasta x2))=(h\3)*(yo+4y1+y2)

!Error = error local (para equiespaciados) = - (1/90)*(h^5)*f````(e) 

!Entrada:
!         -Escribir en archivo datos.dat los valores de Y ordenados
!         -Debe ser un número impar de puntos para obtener un número par de intervalos 
!        => Puntos = 2*n+1 , n=1,2,3...
!         -La distancia de puntos equiespaciados se ingresa cuando se corre el programa
!
!Salida:
!        -Muestra por pantalla y en órden el valor de la integral en cada subintervalo 
!        -Da el valor final de la integral.
!
PROGRAM Simpsondiscreto

  IMPLICIT NONE

integer i,ii
real(8), allocatable :: y(:)
real(8) integral
real(8),parameter :: h=0.5
integer, parameter :: n=7

allocate (y(n))

call ingreso_datos(n,y)

integral=0
i=1
do while (i<n)
   ii=2+i
   integral = integral + area_intervalo(n,h,y,i)
   write (*,*) 'Valor de la integral correspondiente al subintervalo (',i,ii,')'
   write(*,*) area_intervalo(n,h,y,i)
   i=i+2
end do


write(*,*) 'LA INTEGRAL VALE: ',integral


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

area_intervalo =(h/3.) * (y(i) + 4*y(i+1) + y(i+2))
!h*(y(i)+4*SUM(y(2:ii-1:2))+2*SUM(y(3:ii-2:2))+y(n))/3.0


end function area_intervalo

END PROGRAM



