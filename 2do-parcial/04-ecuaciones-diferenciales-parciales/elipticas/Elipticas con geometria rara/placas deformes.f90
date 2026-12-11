PROGRAM elipticarara

  IMPLICIT NONE

! DECLARACION DE VARIABLES
REAL(8), ALLOCATABLE :: U(:,:),B(:),X(:)
INTEGER i,n,iter,maxiter,j
REAL(8) tol,error

! SECCION EJECUTABLE
n=8 !cantidad de nodos
ALLOCATE (U(n,n),B(n),X(n))

!DIAGONAL PRINCIPAL
DO i=1, n  
U(i,i)=4.0
END DO
!INGRESAR -1 en cada nodo
U(1,3)=-1.0
U(2,3)=-1.0
U(2,6)=-1.0
U(3,1)=-1.0
U(3,2)=-1.0
U(3,4)=-1.0
U(3,7)=-1.0
U(4,3)=-1.0
U(4,5)=-1.0
U(4,8)=-1.0
U(5,4)=-1.0
U(6,2)=-1.0
U(6,7)=-1.0
U(7,3)=-1.0
U(7,6)=-1.0
U(7,8)=-1.0
U(8,4)=-1.0
U(8,7)=-1.0

!INGRESO LAS CONDICIONES DE BORDE
B(1)=250.0 !suma de los valores adyacentes, 0 si alrededor hay 4 nodos
B(2)=50.0
B(3)=0.0
B(4)=100.0
B(5)=300.0
B(6)=0.0
B(7)=0.0
B(8)=100.0

maxiter = 1000
iter = 0
tol = 1e-3

CALL gaussseidel(U,B,X,n,tol,error,maxiter,iter)
DO j=1,n
WRITE(*,*) 'El nodo ' ,j, ' tiene una temperatura ',X(j)
End do
write(*,*) iter, error

CONTAINS

FUNCTION normaMv(v,n)
INTEGER i,n
REAL(8), DIMENSION(n), INTENT(IN) :: v
REAL(8) normaMv
normaMv=abs(v(1))
DO i=2,n
 IF (abs(v(i))>normaMv) THEN
  normaMv=abs(v(i))
 END IF
END DO
END FUNCTION

SUBROUTINE gaussseidel(A,B,X,n,tol,error,maxiter,iter) !BETA
REAL(8), DIMENSION(n,n), INTENT(IN) :: A
REAL(8), DIMENSION(n) :: B,X
REAL(8) S,tol, error
INTEGER i,j,n,iter,maxiter
X=0
iter=0
error=2*tol
DO WHILE ((error>tol).AND.(iter<maxiter))
 iter=iter+1
 DO i=1,n
  S=0
  DO j=1,i-1
   S=S+(A(i,j)*X(j))
  END DO  
  DO j=i+1,n
   S=S+(A(i,j)*X(j))
  END DO   
  X(i)=(B(i)-S)/A(i,i)
 END DO
 error=normaMv(B-MATMUL(A,X),n)
END DO
END SUBROUTINE 

END PROGRAM

