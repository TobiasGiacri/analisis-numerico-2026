Program ROmbergi

IMPLICIT NONE
INTEGER i,n,long
REAL(8) integral
REAL(8), ALLOCATABLE :: X(:),Y(:)
n=9
ALLOCATE(X(n),Y(n))
OPEN(1,FILE='puntos.dat')
  DO i=1,n
   READ(1,*)X(i)
   READ(1,*)Y(i)
  END Do
  CLOSE(1,STATUS='KEEP')
  
long=3 !cantidad de veces que se hace trapeios
   CALL romberg(Y,X,integral,n,long)
   WRITE(*,*) 'el valor de la integral es ',integral
DEALLOCATE(X,Y)
Contains
SUBROUTINE trapeciossinh(Y,X,integral,n)
REAL(8) integral,X(n),Y(n)
INTEGER i,n
integral=0.0
DO i=1,n-1
 integral=integral+((X(i+1)-X(i))*(Y(i+1)+Y(i))/2.0)
END DO
END SUBROUTINE
 
SUBROUTINE romberg(Y,X,integral,n,long)
REAL(8) integral,integralaux,Y(n),T(long+1,long+1),X(n)
REAL(8), ALLOCATABLE :: Yaux(:),Xaux(:)
INTEGER i,j,n,m,long,k,u, w
DO i=1,long+1
 m=((n-1)/(2**(long-i+1)))+1
 Write(*,*) m
 ALLOCATE(Yaux(m),Xaux(m))
 k=1
 w=2**(long-i+1)
 Do u=1,m
 Yaux(u)=Y(k)
 Xaux(u)=X(k)
 k=k+w
 ENd do
 Write(*,*) Xaux
 Write(*,*) Yaux
  Write(*,*) ' '
 CALL trapeciossinh(Yaux,Xaux,integralaux,m)
 T(i,1)=integralaux
 Write(*,*) T(i,1)
 DEALLOCATE(Yaux,Xaux) 
END DO 
DO j=2,long
 DO i=1,long+1
  T(i,j)=(((4**(j-1))*T(i+2,j-1))-T(i+1,j-1))/((4**(j-1))-1)
 END DO
END DO
integral=T(1,long)   
END SUBROUTINE

ENd program
