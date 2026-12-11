PROGRAM Ej_Jacobi
IMPLICIT NONE
INTEGER, PARAMETER ::n=4
REAL(8), DIMENSION (n) :: B, X
REAL(8), DIMENSION (n,n) :: A
REAL(8)tol,error
INTEGER iter,maxiter
tol=0.001
maxiter=3

!Matriz A
A(1,1)=9.;  A(1,2)=-2.;  A(1,3)=0.;  A(1,4)=1.; 
A(2,1)=1.;  A(2,2)=-8. ; A(2,3)=0.;  A(2,4)=1.;
A(3,1)=0. ; A(3,2)=1. ; A(3,3)=-6.;  A(3,4)=0.;
A(4,1)=0.;  A(4,2)=3. ; A(4,3)=1.;  A(4,4)=7.;

!Terminos independientes
b(1)=16.
b(2)=20.
b(3)=4.
b(4)=14.

!Main
CALL Jacobi(A,B,X,n,tol,error,maxiter,iter)
Write(*,*) 'el error fue de ',error
Write(*,*) 'Vector solucion:',X

CONTAINS

SUBROUTINE Jacobi(A,B,X,n,tol,error,maxiter,iter) 
  REAL(8), DIMENSION(n,n), INTENT(IN) :: A
  REAL(8), DIMENSION(n) :: B,X,Xa
  REAL(8) S,tol, error
  INTEGER i,j,n,iter,maxiter

  !Valores iniciales
  X=1.
  iter=0
  error=2*tol
  DO WHILE ((error>tol).AND.(iter<maxiter))
   iter=iter+1
   Xa=X
   DO i=1,n
     S=0
     DO j=1,i-1
       S=S+(A(i,j)*Xa(j))
     END DO  
     DO j=i+1,n
       S=S+(A(i,j)*Xa(j))
     END DO   
     X(i)=(B(i)-S)/A(i,i)
   END DO
   error=normaMv(B-MATMUL(A,X),n)
   Write(*,*) '-----ITERACION',iter
   Write(*,*) 'X =',x
   Write(*,*) 'error =',error
  END DO
  
END SUBROUTINE Jacobi

FUNCTION NormaMV(v,n)
INTEGER i,n
REAL(8), DIMENSION(n), INTENT(IN) :: v
REAL(8) normaMv
normaMv=abs(v(1))
DO i=2,n
 IF (abs(v(i))>normaMv) THEN
  normaMv=abs(v(i))
 END IF
END DO
END FUNCTION NormaMV

END PROGRAM Ej_Jacobi


