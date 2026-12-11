PROGRAM parabolicas 
IMPLICIT NONE
INTEGER n,m,i,j,op
REAL(8) dx,l,dt,C,p,k,r,t
REAL(8), ALLOCATABLE :: U(:,:) !recordar que t es (j-1)dt y x es (i-1) dx 

!Devuelve valores en un archivo. Formato: primer columna son los tiempos. Cada columna es la variacion de la temperatura en funcion
!del tiempo, cada fila es la variacion de temperatura en funcion de la posicion
l=0.25 !longitud
dx=0.025 !paso en x
n=INT(l/dx)+2
print*,l/dx !SI DA MENOS QUE EL ENTERO SUMAR 2, SINO SUMAR 1.
C=385 !C (que afecta a la derivada temporal)'
p=8960 !p (que afecta a la derivada temporal)'
k=400 !k (que afecta a la derivada espacial)'
WRITE(*,*)'Ingrese 1 si conoce el radio, 2 si conoce deltat'
READ(*,*)op
SELECT CASE(op)

 CASE(1)
  WRITE(*,*)'Ingrese el valor del radio'
  READ(*,*)r
  dt=(r*C*p*(dx**2))/k
  WRITE(*,*)'El delta t es '
  WRITE(*,*)dt
 CASE(2)
  WRITE(*,*)'Ingrese el valor de delta t' 
  READ(*,*)dt
  r=(k*dt)/(C*p*((dx)**2))
  WRITE(*,*)'El radio es ',r
END SELECT

WRITE(*,*)'Ingrese el numero de iteraciones temporales'
READ(*,*)m
m=m+1
ALLOCATE(U(n,m))
WRITE(*,*)'Ingrese 1 para resolver por metodo explicito, 2 para resolver por metodo de crank-Nicolson o 3 para salir'
READ(*,*)op
DO WHILE (op.NE.3)
 SELECT CASE(op)
  CASE(1)
  !CONDICIONES DE FRONTERA (i es x, j es tiempo)
   U(1,:)=0.0
   U(n,:)=0.0
   !COndiciones iniciales
    DO i=2,n-1
  U(i,1)=400*(i-1)*dx 
  END DO
  !CONDICIONES INICALES
   !DO i=2,n-1 
    !IF (dx*(i-1)<=1.0) THEN !se usa un if y se divide el intervalo si hay funcion a tramos
     !U(i,1)=100.0*dx*(i-1)
    !ELSE
     !U(i,1)=100.0*(2-(dx*(i-1)))
    !END IF
   !END DO                 
   CALL explicito(U,r,n,m)
   OPEN(UNIT=2, FILE='Pexplicito.dat',STATUS='REPLACE')
   t=0
   DO j=1,m
    WRITE(2,'(F15.5)', ADVANCE='NO') t
    DO i=1,n
     WRITE(2,'(F15.9)',advance='no') U(i,j)
    END DO 
    WRITE(2,*)
    t=t+dt
   END DO     
   CLOSE(2, STATUS='KEEP')
  CASE(2)
  !CONDICIONES DE FRONTERA
   U(1,:)=0.0
   U(n,:)=0.0
   !COndiciones iniciales
    DO i=2,n-1
   U(i,1)=400*(i-1)*dx
  END DO
   !DO i=2,n-1 
    !IF (dx*(i-1)<=1.0) THEN
     !U(i,1)=100.0*dx*(i-1)
    !ELSE
     !U(i,1)=100.0*(2-(dx*(i-1)))
    !END IF
   !END DO            
   CALL cranknicolson(U,r,n,m)
   OPEN(UNIT=3, FILE='PCN.dat',STATUS='REPLACE')
   t=0
   DO j=1,m
    WRITE(3,'(F15.5)', ADVANCE='NO') t
    DO i=1,n
     WRITE(3,'(F15.9)',ADVANCE='NO') U(i,j)
    END DO 
    WRITE(3,*)
    t=t+dt
   END DO      
 END SELECT
 WRITE(*,*)'Ingrese 1 para resolver por metodo explicito, 2 para resolver por metodo de Crank-Nicolson o 3 para salir'
 READ(*,*)op
END DO
!DEALLOCATE(U)

CONTAINS

SUBROUTINE explicito(T,r,n,m)
REAL(8) r,T(n,m)
INTEGER n,m,i,j
DO j=2,m
 DO i=2,n-1
  T(i,j)=(r*T(i+1,j-1))+((1-(2*r))*T(i,j-1))+(r*T(i-1,j-1))
 END DO
END DO
END SUBROUTINE  

SUBROUTINE cranknicolson(T,r,n,m)
REAL(8), DIMENSION(n,m) :: T
REAL(8), DIMENSION(n-2) ::  B, X
REAL(8), DIMENSION(n-2,n-2) :: aux
REAL(8) r
INTEGER n,m,i,j
aux=0.0
DO i=1,n-2
aux(i,i)=2.0+(2.0*r)
END DO
aux(1,2)=-r
aux(n-2,n-3)=-r
DO i=2,n-3
aux(i,i-1)=-r
aux(i,i+1)=-r
END DO
DO j=1,m-1
 B(1)=(r*T(1,j))+(r*T(3,j))+((2.0-(2.0*r))*T(2,j))+(r*T(1,j+1))
 B(n-2)=(r*T(n-2,j))+(r*T(n,j))+((2.0-(2.0*r))*T(n-1,j))+(r*T(n,j+1))
 DO i=2,n-3
  B(i)=(r*T(i,j))+(r*T(i+2,j))+((2.0-(2.0*r))*T(i+1,j))
 END DO 
 CALL thomas(aux,B,X,n-2)
 DO i=2,n-1
  T(i,j+1)=X(i-1)
 END DO
END DO
END SUBROUTINE
 
SUBROUTINE thomas(A,B,X,n)
INTEGER i,n
REAL(8), DIMENSION (n) :: D,L,U,B,X
REAL(8), DIMENSION (n,n) :: A
DO i=1,n
D(i)=A(i,i)
END DO
L(1)=0
DO i=2,n
 L(i)=A(i,i-1)
END DO  
U(n)=0
DO i=1,n-1
 U(i)=A(i,i+1)
END DO 
DO i=1,n-1
 IF (d(i).ne.0) THEN
  U(i)=U(i)/D(i)
  B(i)=B(i)/D(i)
  D(i)=1
  D(i+1)=D(i+1)-L(i+1)*U(i)
  B(i+1)=B(i+1)-L(i+1)*B(i)
  L(i+1)=0
 END IF  
END DO
X(n)=B(n)/D(n)
i=n-1
DO WHILE (i.ge.1)
 X(i)=B(i)-U(i)*X(i+1)
 i=i-1
END DO
END SUBROUTINE

END PROGRAM
