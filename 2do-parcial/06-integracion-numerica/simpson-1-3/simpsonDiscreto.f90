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

integer n,i,ii
real(8), allocatable :: y(:)
real(8) integral,h


write(*,*) 'numero de puntos,'
read(*,*) n
write(*,*) 'distancia de puntos equiespaciados'
read(*,*) h


allocate (y(n))

call ingreso_datos(n,y)

integral=0
ii=1
do i=1, (n-1)/2
   integral = integral + area_intervalo(n,h,y,ii)
   write (*,*)
   write (*,*) 'Valor de la integral correspondiente al subintervalo Nro', i
   write(*,*) area_intervalo(n,h,y,ii)
   read(*,*)
   ii=2*i+1
end do


write(*,*) '############  LA INTEGRAL VALE  ############ =',integral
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

area_intervalo = (h/3.) * (y(i) + 4*y(i+1) + y(i+2))

end function area_intervalo

END PROGRAM



