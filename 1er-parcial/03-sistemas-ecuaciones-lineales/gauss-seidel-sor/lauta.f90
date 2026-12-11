PROGRAM Ej06
IMPLICIT NONE
INTEGER,PARAMETER :: n=6,maxiter=1000
REAL,PARAMETER :: tol=0.005,Pi=3.1415
REAL,ALLOCATABLE :: u(:)
INTEGER i
i=0
ALLOCATE (u(n))
OPEN(UNIT=1,FILE='temperaturas.dat',STATUS='replace') 
u(1)=0
u(2)=SIN(0.2Pi)
u(3)=SIN(0.4Pi)
u(4)=SIN(0.6Pi)
u(5)=SIN(0.8Pi)
u(6)=0
CALL EscribeVec(u,i)
DO i=1,10
  CALL sist(u)
  u(6)=0
  CALL EscribeVec(u,i)
END DO
CLOSE(1,STATUS='keep')
CALL SYSTEM("gnuplot -persist script.txt")

CONTAINS
 
SUBROUTINE sist(T)
  REAL error,T(n),Tant(n)
  INTEGER i,iter
  iter=0
  error=2tol
  DO WHILE ((error>tol).AND.(iter<maxiter)) !Comienza el ciclo iterativo de Gauss seidel
    Tant=T !Guardo u en iteración anterior
    DO i=2,n
      T(i)=0.2((Tant(i-1)+Tant(i+1)))+(1-20.2)Tant(i)
    END DO
    error= MAXVAL(ABS(Tant-T))!Recalculo el error
    iter=iter+1
  END DO
END SUBROUTINE

SUBROUTINE EscribeVec(X,i)
  REAL X(n)
  INTEGER j,i
  REAL t
  t=0
  DO j=1,n
    WRITE(1,'(F6.4,X,F6.4,X,F6.4)')t,i*0.5,X(j)
    t=t+0.2
  END DO
  WRITE (1,'(x)')
END SUBROUTINE

END PROGRAM
