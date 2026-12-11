PROGRAM integracion
IMPLICIT NONE
INTEGER i,n
REAL(8) integral,h,Xi
REAL(8), ALLOCATABLE :: X(:),Y(:)
n=16 !cantidad de parabolas
ALLOCATE(X(n+1),Y(n+1))  
  Xi=1.0 !modificar x inicial dependiendo del intervalo
  h=0.0625 !intervalo dividido cantidad de parabolas
  DO i=1,n+1
   X(i)=Xi+((i-1)*h)
   Y(i)=f(X(i))
  END DO
  Write(*,*) X,Y
   CALL terciosimpson(Y,h,integral,n)
   WRITE(*,*) 'el valor de la integral definida es ' ,integral
CONTAINS

FUNCTION f(x) !funcion definida
REAL(8)x,f
f=(log10(1.0+x))/x
END FUNCTION

SUBROUTINE terciosimpson(Y,h,integral,n)
REAL(8) integral,h,Y(n)
INTEGER i,n
integral=0.0
DO i=1,n+1-2,2
 integral=integral+h*(Y(i+2)+(4*Y(i+1))+Y(i))/3.0
END DO
END SUBROUTINE

END PROGRAM

