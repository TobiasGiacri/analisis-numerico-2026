Program trapeciosf
IMPLICIT NONE
REAL(8) integral,h,Xi
integer i,n
REAL(8), ALLOCATABLE :: X(:),Y(:)
n=32 !cantidad de trapecios
ALLOCATE(X(n),Y(n))  
 Xi=0.0 !modificar x inicial dependiendo del intervalo
 h=0.09375 !intervalo dividido cantidad de trapecios
 DO i=1,n
  X(i)=Xi+((i-1)*h)
  Y(i)=f(X(i))
  END DO
  Write(*,*) X,Y
  CALL trapecios(Y,h,integral,n)
  WRITE(*,*) 'el valor de la intergral definida es ',integral

CONTAINS

FUNCTION f(x) !modificar funcion definida
REAL(8)x,f
f=x*x*x-2.0*x*x+x+2.0
END FUNCTION

SUBROUTINE trapecios(Y,h,integral,n)
REAL(8) integral,h,Y(n)
INTEGER n
integral=h*(Y(1)+(2*SUM(Y(2:n-1)))+Y(n))/2.0
END SUBROUTINE

End program
