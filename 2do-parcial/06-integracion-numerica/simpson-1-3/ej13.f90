PROGRAM Ej13
IMPLICIT NONE
INTEGER, PARAMETER :: n=3
REAL vi(n),tol
INTEGER it
!modificar el valor de n (cantidad de ecuaciones)
!modificar los valores iniciales
!Modificar el vector de funciones(igualado a cero)
!Modificar el jacobiano derivando parcialmente

Vi(1)=2.5
vi(2)=0.2
vi(3)=1.6

it=100
tol=0.000005

call newtonvec(vi,it,tol)

CONTAINS

FUNCTION vf(v)
REAL vf(n),v(n)

vF(1)=v(1)**2+v(2)**2+v(3)**2-9
vf(2)=v(1)*v(2)*v(3)-1
vf(3)=v(1)+v(2)-v(3)**2-1

END FUNCTION

FUNCTION jacobiano(V)
REAL V(n), jacobiano (n,n)
!Derivadas de f1 con respecto a cada variable
jacobiano(1,1)=2*v(1)
jacobiano(1,2)=2*v(2) 
jacobiano(1,3)=2*v(3) 
!derivadas de f2 con respecto a cada variable
jacobiano(2,1)=v(2)*v(3)  
jacobiano(2,2)=v(1)*v(3)
jacobiano(2,3)=v(1)*v(2)
!Derivadas f3 con respecto a cada variable
jacobiano(3,1)=1
jacobiano(3,2)=1
jacobiano(3,3)=-2*v(3) 

END FUNCTION

SUBROUTINE newtonvec(vi,it,tol)
INTEGER it,i
REAL V(n),vi(n), DV(n), J(n,n), tol, e
v=vi
i=0
e=2*tol
DO WHILE ((e>tol).AND.(i<it))
 J=jacobiano(V)
 DV=VF(V)
 DV=gauss(J,DV,n)
 V=V-DV
 e=normaMv(DV,n)
 i=i+1

WRITE(*,'(A11,I3)')'iteracion:',i
WRITE(*,'(A15,3f10.5)')'las raices son ',v
 WRITE(*,'(A12,f15.10)')'el error es ',e
PRINT*
END DO 

END SUBROUTINE

FUNCTION gauss(A,B,n)
REAL, DIMENSION(n,n) :: A,B
REAL, DIMENSION(n,n+1) :: AA
REAL, DIMENSION(n) :: gauss
REAL pivot,suma
INTEGER k,i,n
CALL amp(A,B,AA,n)
DO k=1,n-1
 CALL pivoteo(AA,k,n,pivot)
 AA(k,:)=AA(K,:)/pivot
 DO i=k+1,n
  AA(i,:)=AA(i,:)-(AA(k,:)*AA(i,k))
 END DO
END DO  
gauss(n)=AA(n,n+1)/AA(n,n)
DO i=n-1,1,-1
 suma=0
 DO k=i+1,n
  suma=suma+AA(i,k)*gauss(k)
 END DO
 gauss(i)=AA(i,n+1)-suma
END DO
END FUNCTION 

SUBROUTINE amp(A,B,AA,n)
INTEGER n
REAL, DIMENSION (n), INTENT(IN) :: B
REAL, DIMENSION (n,n), INTENT(IN) :: A
REAL, DIMENSION (n,n+1) :: AA
AA(:,1:n)=A
AA(:,n+1)=B
END SUBROUTINE

SUBROUTINE pivoteo (AA,k,n,pivot)
INTEGER k,i,n,filap
REAL, DIMENSION (n,n+1) :: AA
REAL, DIMENSION (n+1) :: aux
REAL pivot
pivot=AA(k,k)
filap=k
DO i=k+1,n
 IF (abs(aa(i,k))>abs(pivot)) THEN
  pivot=AA(i,k)
  filap=i
 END IF
END DO  
aux(:)=AA(k,:)
AA(k,:)=AA(filap,:)
AA(filap,:)=aux(:)
END SUBROUTINE

FUNCTION normaMv(v,n)
INTEGER i,n
REAL, DIMENSION(n), INTENT(IN) :: v
REAL normaMv
normaMv=abs(v(1))
DO i=2,n
 IF (abs(v(i))>normaMv) THEN
  normaMv=abs(v(i))
 END IF
END DO
END FUNCTION


END PROGRAM
