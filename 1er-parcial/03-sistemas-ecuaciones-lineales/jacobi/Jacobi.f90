!######### MODIFICACIONES DEL PROGRAMA ########
!	-Dimension de la matriz n
!	-tol
!	-Pivotear a mano la matriz y los terminos independientes
!	-Ingresar la matriz y los terminos independientes

PROGRAM cap3ej12
IMPLICIT NONE
REAL(8), ALLOCATABLE :: B(:),X(:),A(:,:)
REAL(8)tol,error
INTEGER i,n,iter,maxiter
n=4
ALLOCATE (B(n),A(n,n),X(n))
tol=0.0001
maxiter=100

!##MATRIZ A##
A(1,1)=5.0000  ;  A(1,2)=-1.5000  ;  A(1,3)=0.0000  ;  A(1,4)=0.0000  ;
A(2,1)=3.0000  ;  A(2,2)=8.0000   ;  A(2,3)=4.0000  ;  A(2,4)=0.0000  ;
A(3,1)=0.0000  ;  A(3,2)=2.0000   ;  A(3,3)=-7.5000 ;  A(3,4)=5.0000  ;
A(4,1)=0.0000  ;  A(4,2)=0.0000   ;  A(4,3)=1.0000  ;  A(4,4)=-8.0000 ;

!##TERMINOS INDEPENDIENTES##
B(1)=2.2000
B(2)=7.7000
B(3)=-6.0000
B(4)=-3.0000


Write(*,*) esdiagdom(A,n)
CALL jacobi(A,B,X,n,tol,error,maxiter,iter)
WRITE(*,*) 'la cantidad de iteraciones fue de ',iter
Write(*,*) 'el error fue de ',error
DO i=1,n
  WRITE(*,*)'X[',I,']= ',X(i)
END DO 
Contains
SUBROUTINE jacobi(A,B,X,n,tol,error,maxiter,iter) 
REAL(8), DIMENSION(n,n), INTENT(IN) :: A
REAL(8), DIMENSION(n) :: B,X,Xa
REAL(8) S,tol, error
INTEGER i,j,n,iter,maxiter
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
 Write(*,*) 'el vector solucion en la iteracion ',iter, 'es ' ,x
 Write(*,*) 'el error es ',error
 Write(*,*) 'EL vector residuio es ',B-MATMUL(A,X)
END DO
END SUBROUTINE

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

FUNCTION esdiagdom(A,n)
LOGICAL esdiagdom
REAL(8) aux
INTEGER, INTENT(IN) :: n
REAL(8),DIMENSION(n,n) :: A
INTEGER i,j
esdiagdom=.TRUE.
DO i=1,n
 aux=0.0
 DO j=1,n
  aux=aux+ABS(a(i,j))
 END DO
 aux=aux-ABS(a(i,i))
 IF (aux>=ABS(a(i,i))) THEN
  esdiagdom=.FALSE.
 END IF
END DO
END FUNCTION

END PROGRAM


