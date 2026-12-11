!############## MODIFICACIONES EN EL PROGRAMA##########################

! 1) Cambiar la dimension de la matriz en la variable n
! 2) Cargar la matriz y los terminos independientes pivoteado a mano
! 3) Cambiar la tolerancia
! 4) En las lineas: 53,70,86 y 88
! Cambiar el tipo de error que se quiere:
! error1: |x(i)-x(i-1)|
! error2: |r|

!######################################################################
PROGRAM GaussSeidelprog
IMPLICIT NONE
REAL(8), ALLOCATABLE :: B(:),X(:),A(:,:) !B termi indep, A coeficientes, X vector solución
REAL(8)tol,error1,error2
INTEGER i,n,iter,maxiter

n=5 !nro de incognitas          !!!!!!!!!!!!!!!!!!!!!!!!! CAMBIAR
ALLOCATE (B(n),A(n,n),X(n)) !asigna espacio a las variables
tol=0.0001 !tolerancias/error
maxiter=100 !maxima cantidad de iteraciones 
 
 !*******************PIVOTEAR MANUALMENTE!con el otro progrma lo hago****************************************************************
A(2,1)=0. ;  A(2,2)=-5. ;  A(2,3)=0.   ;  A(2,4)=-4.  ;  A(2,5)=3.
A(1,1)=5. ;  A(1,2)=-2. ;  A(1,3)=0.   ;  A(1,4)=1.   ;  A(1,5)=2.
A(5,1)=0. ;  A(5,2)=0.  ;  A(5,3)=-5.  ;  A(5,4)=-2.  ;  A(5,5)=6.
A(3,1)=3. ;  A(3,2)=4.  ;  A(3,3)=-5.  ;  A(3,4)=-1.  ;  A(3,5)=1.
A(4,1)=3. ;  A(4,2)=0.  ;  A(4,3)=0.   ;  A(4,4)=-4.  ;  A(4,5)=-1. 

!A(6,1)=0.;  A(6,2)=-1. ;  A(6,3)=0.   ;  A(6,4)=-1.   ;  A(6,5)=4. ;   A(6,6)=-1.
!A(5,1)=0.;  A(5,2)=-1. ;  A(5,3)=0.   ;  A(5,4)=-1.   ;  A(5,5)=0. ;   A(5,6)=-1.
!A(6,1)=0.;  A(6,2)=-1. ;  A(6,3)=0.   ;  A(6,4)=-1.   ;  A(6,5)=4. ;   A(6,6)=-1..

!TERMINOS INDEPENDIENTES
B(2)=-12.  
B(1)=-14. 
B(5)=-25.  
B(3)=-11.  
B(4)=3.
!b(7)=
!b(8)=

Write(*,*) 'Es estrictamente diagonalmente dominante?'
Write(*,*) dd(A,n) !evalua si es diag dominante
READ(*,*) 

OPEN (unit=2,FILE='puntos.dat')
CALL GAUSSSEIDEL(A,b,X,n,tol,error1,error2,iter, maxiter) 
call system ("gnuplot -persist 'grafico.p'")  !llamado al graficador

CLOSE (2) 

CALL GAUSSSEIDEL(A,B,X,n,tol,error1,error2,iter, maxiter) !aplica metodo 
WRITE(*,*) 'la cantidad de iteraciones fue de ',iter !escribe cant iteraciones
Write(*,*) 'el error fue de ',error2                                 !!!!!!! CAMBIAR ERROR QUE QUIERO

DO i=1,n 
  WRITE(*,*)'X[',I,']= ',X(i)
END DO

CONTAINS

SUBROUTINE GAUSSSEIDEL(A,B,X,n,tol,error1,error2,iter,maxiter)
REAL(8), DIMENSION(n,n), INTENT(IN) :: A   !PASA LA MATRIZ no se modiicara
REAL(8), DIMENSION(n) :: B,X ,Xa  ! pasa los terminos indep y la solucion, se modificaran
REAL(8) tol, error1,error2
INTEGER i,j,n,iter,maxiter
X=0                                      !!!!!CAMBIARRRRRRRRRR???
iter=0 !inicializa contador de iteraciones
error1=2*tol !permite empezar a aplicar metodo
error2=2*tol
DO WHILE ((error2>tol).AND.(iter<maxiter))           !!!!!! CAMBIAR ERROR QUE QUIERO
 Xa=x ! Xa es el X anterior
 iter=iter+1
 DO i=1,n
  x(i)=b(i)
  DO j=1,i-1
   x(i)=x(i)-(A(i,j)*X(j)) !aca calcula las aproximaciones a la solucion final USANDO LAS INCOGNITAS YA CALCULADAS
  END DO 
  DO j=i+1,n
   x(i)=x(i)-(A(i,j)*X(j))
  END DO  
  X(i)=x(i)/A(i,i)
 END DO
 error1=normaMv(abs(Xa-X),n)            !***********************************VER QUE ERROR ME PIDE****error1=|x(i)-x(i-1)|error2=|r|
 error2=normaMv(B-MATMUL(A,X),n) !calcula la norma del error
 Write(*,*) 'el vector solucion en la iteracion ',iter, 'es ' ,x 
 Write(*,*) 'La norma del error es ',error2 !*****************CAMBIAR ERROR!*************
 Write(*,*) 'EL vector residuio es ',B-MATMUL(A,X)
 write (2,*) iter,error2                       !!****** CAMBIAR PARA VER Q GRAFICO 
 Write(*,*) '  '
END DO
END SUBROUTINE

FUNCTION normaMv(v,n) !calcula la norma del error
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

FUNCTION dd(A,n) !dice si es estric diagonal dom
LOGICAL dd
REAL(8) aux
INTEGER, INTENT(IN) :: n
REAL(8),DIMENSION(n,n) :: A
INTEGER i,j
dd=.TRUE.
DO i=1,n
 aux=0.0
 DO j=1,n
  aux=aux+ABS(a(i,j))
 END DO
 aux=aux-ABS(a(i,i))
 IF (aux>=ABS(a(i,i))) THEN
  dd=.FALSE.
 END IF
END DO
END FUNCTION

END PROGRAM

!para calcular valores de xi(k+1) desde i=1 hasta i=i-1 se utilizan los valores de la intraccion actual (k+1) (los recein calculados)
!ya qur se aproximan a la solucion generando una mejora en el metodo
!y utiliza los valores de la interaccioon anterior xi(k) para los i >=i
!ej: p/ calcul. x3(k+1) usa x1(k+1), x2(k+1) (calculados en la misma inter), y x4(k) de la intercaion anterior
