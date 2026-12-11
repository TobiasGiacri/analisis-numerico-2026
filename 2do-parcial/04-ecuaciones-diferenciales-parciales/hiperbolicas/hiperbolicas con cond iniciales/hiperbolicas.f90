PROGRAM hiperbolicas
IMPLICIT NONE
INTEGER n,m,i,j
REAL(8) dx,l,dt,T,g,w
REAL(8), ALLOCATABLE :: U(:,:)
l=1.0 !longitud
dx=0.1 !paso en x
n=INT(l/dx)+2
w=1.0 !w (que afecta a la derivada temporal)'
T=1.0 !T (que afecta a la derivada espacial)'
g=1.0 !g (que afecta a la derivada espacial)'
dt=dx/sqrt(T*g/w) !r=(t*g*(dt**2))/(w(dx**2))
WRITE(*,*)'Ingrese el numero de iteraciones temporales'
READ(*,*)m
m=m+1
ALLOCATE(U(n,0:m))
!CONDICIONES INICIALES Y DE BORDE
U(1,:)=0.0
U(n,:)=0.0
U(2,1)=15.0
U(3,1)=30.0
U(4,1)=45.0
U(5,1)=60.0
U(6,1)=50.0
U(7,1)=40.0
U(8,1)=30.0
U(9,1)=20.0
U(10,1)=10.0

!DO i=2,n-1
 !IF ((i-1)*dx<20) THEN
  !U(i,1)=(((i-1)*dx)-20.0)*(-0.03)
 !ELSE
  !U(i,1)=(80.0-((i-1)*dx))/100.0
 !END IF
!END DO
     
DO i=2,n-1
 U(i,2)=(0.5*(U(i+1,1)+U(i-1,1)))+(vi((i-1)*dx)*dt)
END DO
DO j=3,m
 DO i=2,n-1
  U(i,j)=U(i+1,j-1)+U(i-1,j-1)-U(i,j-2)
 END DO
END DO
   OPEN(UNIT=2, FILE='hiperbolicas.dat',STATUS='REPLACE')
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

CONTAINS

FUNCTION vi(x) !VELOCIDAD INICIAL DE LA CUERDA, SI ES CERO NO MODIFICAR
REAL(8)x,vi   
vi=0.0*x
END FUNCTION

END PROGRAM

