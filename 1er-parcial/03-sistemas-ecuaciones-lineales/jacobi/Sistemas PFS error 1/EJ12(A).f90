PROGRAM Eje12A
!CALCULO DE ERROR CON LA DIFERENCIA ENTRE ITERACIONES
IMPLICIT NONE

INTEGER, PARAMETER :: n=2
REAL tol, v(n), vi(n)
INTEGER it
!modificar ecucaciones(igualadas a cero) y valor de n
!modificar jacobiano
!resultados en archivo
tol=0.00005
it=100

OPEN(21,FILE='ejercicio(A)',STATUS='replace')

WRITE(21,*)'EJERCICIO A)-'
vi(1)=0
vi(2)=0
WRITE(21,'(A27,2F10.5)')'los valores iniciales son: ',vi
 
CALL PFS(v,vi,tol,it) 

CONTAINS

FUNCTION F(v)
REAL v(n),f(n)

f(1)=v(1)**2 - 10*v(1) + v(2)**2 +8
f(2)=v(1)*v(2)**2 + v(1) - 10*v(2) +8

END FUNCTION

FUNCTION jacobiano(v)
real jacobiano(n,n)
real v(n)

!derivadas parciales de f1 con respecto a x,y
jacobiano(1,1)=2*v(1)-10
jacobiano(1,2)=2*v(2)
!derivadas parciales de f2 con respecto a x,y
jacobiano(2,1)=v(2)**2+1
jacobiano(2,2)=2*v(1)*v(2)-10

END FUNCTION

FUNCTION inv(A)
REAl A(n,n),m(n,n),inv(n,n),aux(n,n)
REAL pivot
INTEGER k,i
M=A
aux=0.0
DO i=1,n
 aux(i,i)=1.0
END DO
DO k=1,n-1
pivot=M(k,k)
M(k,:)=M(k,:)/pivot
aux(k,:)=aux(k,:)/pivot
 DO i=k+1,n
 aux(i,:)=aux(i,:)-(aux(k,:)*M(i,k))
  M(i,:)=M(i,:)-(M(k,:)*M(i,k))  
 END DO
END DO
aux(n,:)=aux(n,:)/M(n,n)  
M(n,:)=M(n,:)/M(n,n)
DO k=1,n-1
 DO i=n-k,1,-1
  aux(i,:)=aux(i,:)-(aux(n-k+1,:)*M(i,n-k+1)) 
  M(i,:)=M(i,:)-(M(n-k+1,:)*M(i,n-k+1))
 END DO
END DO 
inv=aux
END FUNCTION

FUNCTION normaMv(v,n)
INTEGER n
REAL normaMv, v(n)

normaMv=maxval(abs(v))
 
END FUNCTION 

SUBROUTINE PFS(v,vi,tol,it)
REAL tol,v(n),dv(n),vi(n),e,lambda(n,n),j(n,n),AUX(N)
INTEGER it,i

v=vi
e=2*tol
i=0
j=jacobiano(v)
lambda=inv(j)
DO WHILE ( (i<=it).and.(e>=tol))
AUX=V
dv=f(v)
v=v-matmul(lambda,dv)
 i=i+1
 e=normaMv(V-AUX,n)
 WRITE(21,'(A19,I3)')'nro de iteraciones: ',i
 WRITE(21,'(A15,3f20.10)')'las raices son ',v
 WRITE(21,'(A12,f10.8)')'el error es ',e
 WRITE(21,*)
END DO 

END SUBROUTINE

END PROGRAM

