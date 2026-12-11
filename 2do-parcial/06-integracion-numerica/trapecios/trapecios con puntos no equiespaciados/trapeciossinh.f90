PROGRAM integracion
IMPLICIT NONE
INTEGER i,n
REAL(8) integral
REAL(8), ALLOCATABLE :: X(:),Y(:)
n=9 !cantidad de puntos
ALLOCATE(X(n),Y(n))
  OPEN(2,FILE='puntos.dat') !se lee vertical, una x una y, una x una y
  DO i=1,n
   READ(2,*)X(i)
   READ(2,*)Y(i)
   END DO
   Write(*,*) X,Y
  CLOSE(2,STATUS='KEEP')
   CALL trapeciossinh(X,Y,integral,n)
   WRITE(*,*) 'EL valor de la integral definida es ',integral

CONTAINS

SUBROUTINE trapeciossinh(X,Y,integral,n)
REAL(8) integral,X(n),Y(n)
INTEGER i,n
integral=0.0
DO i=1,n-1
 integral=integral+((X(i+1)-X(i))*(Y(i+1)+Y(i))/2.0)
END DO
END SUBROUTINE

END PROGRAM
