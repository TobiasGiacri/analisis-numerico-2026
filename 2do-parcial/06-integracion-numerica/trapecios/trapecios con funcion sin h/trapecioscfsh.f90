PROGRAM integracion
IMPLICIT NONE
INTEGER i,n
REAL(8) integral,h,xi
REAL(8), ALLOCATABLE :: X(:),Y(:)
n=32 !cantidad de TRAPECIOS
ALLOCATE(X(n),Y(n))
 Xi=0.0 !modificar x inicial dependiendo del intervalo
 h=0.03125 !intervalo dividido cantidad de trapecios, se usa h solo para calcular los valores, no el valor de la integral total
 DO i=1,n
  X(i)=Xi+((i-1)*h)
  Y(i)=f(X(i))
  END DO
  Write(*,*) X,Y
CALL trapeciossinh(X,Y,integral,n)
   WRITE(*,*) 'EL valor de la integral definida es ',integral
CONTAINS

FUNCTION f(x) !modificar funcion definida
REAL(8)x,f
f=1.0/(2.0+x)
END FUNCTION

SUBROUTINE trapeciossinh(X,Y,integral,n)
REAL(8) integral,X(n),Y(n)
INTEGER i,n
integral=0.0
DO i=1,n-1
 integral=integral+((X(i+1)-X(i))*(Y(i+1)+Y(i))/2.0)
END DO
END SUBROUTINE

END PROGRAM
