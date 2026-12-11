!######### MODIFICACIONES DEL PROGRAMA ########
!	-Dimension de la matriz n
!	-tol
!	-Pivotear a mano la matriz y los terminos independientes
!	-Ingresar la matriz pivoteada y los terminos independientes
PROGRAM cap3ej12
IMPLICIT NONE
REAL(8), allocatable:: B(:),X(:),A(:,:)
REAL(8) tol,error
INTEGER i,n,iter,maxiter
n=9                                   !dimension matriz
ALLOCATE (b(n),A(n,n),X(n))
tol=0.01                         !modificar tolerancia
maxiter=1000

!##MATRIZ A##
A(2,1)=0.7071 ;  A(2,2)=0.  ;  A(2,3)=1.  ;  A(2,4)=0.  ;  A(2,5)=0.5    ; A(2,6)=0.  ; A(2,7)= 0.  ; A(2,8)=0.  ; A(2,9)=0.
A(3,1)=0.     ;  A(3,2)=1.  ;  A(3,3)=0.  ;  A(3,4)=0.  ;  A(3,5)=0.     ; A(3,6)=-1. ; A(3,7)= 0.  ; A(3,8)=0.  ; A(3,9)=0.
A(4,1)=0.     ;  A(4,2)=0.  ;  A(4,3)=-1. ;  A(4,4)=0.  ;  A(4,5)=0.     ; A(4,6)=0.  ; A(4,7)= 0.  ; A(4,8)=0.  ; A(4,9)=0.
A(1,1)=0.7071 ;  A(1,2)=0.  ;  A(1,3)=0.  ;  A(1,4)=-1. ;  A(1,5)=-0.8660; A(1,6)=0.  ; A(1,7)= 0.  ; A(1,8)=0.  ; A(1,9)=0.
A(7,1)=0.     ;  A(7,2)=0.  ;  A(7,3)=0.  ;  A(7,4)=0.  ;  A(7,5)=0.8660 ; A(7,6)=1.  ; A(7,7)= 0.  ; A(7,8)=-1. ; A(7,9)=0.
A(6,1)=0.     ;  A(6,2)=0.  ;  A(6,3)=0.  ;  A(6,4)=1.  ;  A(6,5)=0.     ; A(6,6)=-1. ; A(6,7)= 0.  ; A(6,8)=0.  ; A(6,9)=-0.7071
A(8,1)=0.     ;  A(8,2)=0.  ;  A(8,3)=0.  ;  A(8,4)=0.  ;  A(8,5)=-0.5   ; A(8,6)=0.  ; A(8,7)= -1. ; A(8,8)=0.  ; A(8,9)=0.
A(9,1)=0.     ;  A(9,2)=0.  ;  A(9,3)=0.  ;  A(9,4)=0.  ;  A(9,5)=0.     ; A(9,6)= 0. ; A(9,7)= 0.  ; A(9,8)=1.  ; A(9,9)=0.7071
A(5,1)=0.     ;  A(5,2)=0.  ;  A(5,3)=0.  ;  A(5,4)=0.  ;  A(5,5)=0.     ; A(5,6)=0.  ; A(5,7)= 0.  ; A(5,8)=0.  ; A(5,9)=0.7071
!##TERMINOS INDEPENDIENTES##
b(2)=-1000.
b(3)=0.
b(4)=0.
b(1)=0.
b(7)=0.
b(6)=0.
b(8)=-500.
b(9)=0.
b(5)=500.
 Write(*,*) esdiagdom(A,n)
CALL gaussseidel(A,B,X,n,tol,error,maxiter,iter)
WRITE(*,*) 'la cantidad de iteraciones es ', iter
Write(*,*) 'el error es de ', error
DO i=1,n
  WRITE(*,*)'X[',I,']= ',X(i)
END DO 
Contains

SUBROUTINE gaussseidel(A,B,X,n,tol,error,maxiter,iter)
REAL(8), DIMENSION(n,n), INTENT(IN) :: A
REAL(8), DIMENSION(n) :: B,X
REAL(8) S,tol, error
INTEGER i,j,n,iter,maxiter
X=[1.0,1.0,1.0,1.0]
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

