PROGRAM simpson
IMPLICIT NONE
INTEGER i,n
REAL(8) integral,h
REAL(8), ALLOCATABLE :: X(:),Y(:)
n=9
ALLOCATE(X(n),Y(n))
  OPEN(2,FILE='puntos.dat') !se lee vertical, una x una y, una x una y
  DO i=1,n
   READ(2,*)X(i)
   READ(2,*)Y(i)
   END DO
   Write(*,*) X,Y
  h=X(2)-X(1) !SI ESTAN EQUIESPACIADOS, SINO USAR trapeciossinh
   !h=0.4
   CALL terciosimpson(Y,h,integral,n)
   WRITE(*,*) 'el valor de la integral definida es ',integral
 
CONTAINS
 
SUBROUTINE terciosimpson(Y,h,integral,n)
REAL(8) integral,h,Y(n)
INTEGER i,n
integral=0.0
DO i=1,n-2,2
 integral=integral+h*(Y(i+2)+(4*Y(i+1))+Y(i))/3.0
END DO
END SUBROUTINE

END PROGRAM

