!############## MODIFICACIONES EN EL PROGRAMA##########################

! 1) Cambiar la dimension de la matriz en la variable n
! 2) Cargar la matriz y los terminos independientes pivoteado a mano
! 3) Cambiar la tolerancia
! 4) En las lineas: 53,71,86 y 88
! Cambiar el tipo de error que se quiere:
! error1: |x(i)-x(i-1)|
! error2: |r|

!######################################################################
PROGRAM JACOBIPROG
IMPLICIT NONE
 
REAL(8), ALLOCATABLE :: b(:),X(:), A(:,:)
REAL(8)tol,error2,error1
INTEGER i,n,iter,maxiter
n=9             !!!CAMBIARRRRR NRO DE INCOGNITAS       
ALLOCATE (b(n),A(n,n),X(n))
tol=0.0001                         !modificar tolerancia
maxiter=100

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
Write(*,*) 'La matriz es estrictamente diagonalmente dominante?' 
Write(*,*) dd(A,n)
READ(*,*)

OPEN (unit=2,FILE='puntos.dat')
CALL jacobi(A,b,X,n,tol,error1,error2,iter, maxiter) 
call system ("gnuplot -persist 'grafico.p'")  !llamado al graficador

CLOSE (2) 

CALL jacobi(A,b,X,n,tol,error1,error2,iter, maxiter) 
WRITE(*,*) 'la cantidad de iteraciones fue de ',iter
Write(*,*) 'el error fue de ',error2                !!!!!!!!CAMBIAR QUE ERROR QUIERO
DO i=1,n
  WRITE(*,*)'X[',I,']= ',X(i)
END DO

 
Contains

SUBROUTINE jacobi(A,b,X,n,tol,error1,error2,iter,maxiter)
REAL(8), DIMENSION(n,n), INTENT(IN) :: A
REAL(8), DIMENSION(n) :: b,X,Xa
REAL(8) tol, error1,error2
INTEGER i,j,n,iter,maxiter
X=[1.,1.,1.,1.]              !!!!CAMBIARRRRR

iter=0
error1=2*tol
error2=2*tol
DO WHILE ((error2>tol).AND.(iter<maxiter))           !!!!!!!!!!!!CAMBIAR QUE ERROR QUIERO ANALIZAR
 iter=iter+1 !iteraciones
 Xa=X !x anterior
 DO i=1,n
   X(i)=b(i)
   DO j=1,i-1
     X(i)=X(i)-(A(i,j)*Xa(j))
   END DO 
   DO j=i+1,n
     X(i)=X(i)-(A(i,j)*Xa(j))
   END DO  
   X(i)=X(i)/A(i,i)
 END DO
 error1=normaMv(abs((Xa-X)/Xa),n)       !SI ME PIDEN LO DIVIDO POR  /Xa)
 error2=normaMv(b-MATMUL(A,X),n)    !ERROR RESIDUO
 write (2,*) iter,error1
 Write(*,*) 'el vector solucion en la iteracion ',iter, 'es ' ,x
 Write(*,*) 'el error es ',error1        !CAMBIAR ERROR!
 Write(*,*) 'EL vector residuio es ',B-MATMUL(A,X)  
 WRITE (*,*) '  '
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

FUNCTION dd(A,n)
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

!para calcular xi(k+1) se usan todas las componentes de la interaccion enterior x(k)
!en gral si gauussseidel converge simepre que lo hace jacobi.
!si un sit.lineal Ax=b tiene una matriz de coef estrictamente dominantes y cada ec. se resuelve p/ su var.estrictamente dominante
!entonces la interaccion gausseiedel convergira a la solucion exacta x p/ cuallq. eleccion de x a la cero
!A es estrictamente dominate cuando la sumatoria de kos j |aij|<|aii| con jdist de i , el error deberia is decreciendo avanzando
! las interacion
!el met de g-s puede conver o no en caso de que la matriz no sea estrictamente diagonalemnte dominante
!pero en caso de qeu si lo sea , entonces i o si conver, es condicionSUFICIENTEE, no necesaruia
