PROGRAM PFSis
IMPLICIT NONE
!cACLULO DE ERROR CON EL VALOR ABSOLUTO DE LA FUNCION EN EL PUNTO

INTEGER, PARAMETER :: n=3
REAL tol, v(n),vi(n)
INTEGER it

vi(1)=0.1
vi(2)=0.1
vi(3)=-0.1

tol=0.00005

it=100
 
CALL PFS(v,vi,tol,it) 

CONTAINS

FUNCTION F(v)
REAL v(n),f(n)

f(1)=3*v(1)-cos(v(2)*v(3))-0.5
f(2)=v(1)**2-81*((v(2)+0.1)**2)+sin(v(3))+1.06
f(3)=exp(-v(1)*v(2))+20*v(3)+(10*3.1416-3)/3.0

END FUNCTION

FUNCTION jacobiano(v)
real jacobiano(n,n)
real v(n)

!derivadas parciales de f1 con respecto a x,y,z
jacobiano(1,1)=3
jacobiano(1,2)=sin(v(2)*v(3))*v(3)
jacobiano(1,3)=sin(v(2)*v(3))*v(2)
!derivadas parciales de f2 con respecto a x,y,z
jacobiano(2,1)=2*v(1)
jacobiano(2,2)=-162*(v(2)+0.1)
jacobiano(2,3)=cos(v(3))
!derivadas parciales de f3 con respecto a x,y,z
jacobiano(3,1)=-v(2)*exp(-v(1)*v(2))
jacobiano(3,2)=-v(1)*exp(-v(1)*v(2))
jacobiano(3,3)=20.0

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
REAL tol,v(n),dv(n),vi(n),e,lambda(n,n),j(n,n)
INTEGER it,i

v=vi
e=2*tol
i=0
j=jacobiano(v)
lambda=inv(j)
DO WHILE ( (i<=it).and.(e>=tol))
dv=f(v)
v=v-matmul(lambda,dv)
 i=i+1
 e=normaMv(f(v),n)
 WRITE(*,'(A19,I3)')'nro de iteraciones: ',i
 WRITE(*,'(A15,3f10.5)')'las raices son ',v
 WRITE(*,'(A12,f10.5)')'el error es ',e
END DO 

END SUBROUTINE

END PROGRAM

