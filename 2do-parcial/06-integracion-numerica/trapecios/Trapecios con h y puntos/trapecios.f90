PROGRAM integracion
IMPLICIT NONE
INTEGER i,n
REAL(8) integral,h
REAL(8), ALLOCATABLE :: X(:),Y(:)
n=9 !cantidad de puntos
ALLOCATE(X(n),Y(n))
  OPEN(2,FILE='puntos.dat') !se lee vertical, una x una y, una x una y
  DO i=1,n
   READ(2,*)X(i)
   READ(2,*)Y(i)
   END DO
   Write(*,*) X,Y
  h=X(2)-X(1) !SI ESTAN EQUIESPACIADOS
  !h=0.4 !si es dato h y no se calcula
  CLOSE(2,STATUS='KEEP')
   CALL trapecios(Y,h,integral,n)
   WRITE(*,*) 'el valor de la integral definida es ', integral
   
CONTAINS

SUBROUTINE trapecios(Y,h,integral,n)
REAL(8) integral,h,Y(n)
INTEGER n
integral=h*(Y(1)+(2*SUM(Y(2:n-1)))+Y(n))/2.0
END SUBROUTINE

End program

