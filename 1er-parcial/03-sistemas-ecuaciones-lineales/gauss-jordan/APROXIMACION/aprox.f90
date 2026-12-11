PROGRAM interpolacion
IMPLICIT NONE
INTEGER i,n,m,op
REAL(8) Xf,Yf,H,varianza
REAL(8), ALLOCATABLE :: a(:),b(:),c(:),d(:),pol(:),X(:),Y(:)
n=13!CANTIDAD DE PUNTOS A LEER

!LOS PUNTOS SE ESCRIBEN EN ARCHIVO!!!!

ALLOCATE(X(n),Y(n))
OPEN(1,FILE='puntos.dat')
DO i=1,n
 READ(1,'(F7.4)',ADVANCE='NO')X(i) !HACER COINCIDIR FORMATO DE LECTURA CON FORMATO DE LOS NUMEROS EN EL ARCHIVO
 READ(1,'(F7.4)')Y(i)
END DO
CLOSE(1,STATUS='KEEP') 
h=1.0 !Si estas equiespaciados
Xf=64.57 !A INTERPOLAR, NO IMPORTA PARA SPLINE CUBICO NI CUADRADOS MINIMOS SALVO QUE LO PIDA
WRITE(*,*)'Ingrese 1 para interpolar por metodo directo, 2 por Lagrange, 3 por Newton ascendente' 
WRITE(*,*)'4 por Newton descendente, 5 por Newton divididas, 6 para spline cubico, 7 para cuadrados minimos o 8 para salir'
WRITE(*,*)'Acordate que para ptos equiespaciados: 1-3-4 / los demas no necesariamente'
READ(*,*)op
DO WHILE (op.NE.8)
 SELECT CASE(op)
  CASE(1)
   CALL directo(X,Y,Xf,Yf,n)
   WRITE(*,*)Yf
  CASE(2)
   CALL lagrange(X,Y,Xf,Yf,n)
   WRITE(*,*)Yf
  CASE(3)
   CALL newtonasc(X,Y,h,Xf,Yf,n)
   WRITE(*,*)Yf
  CASE(4)
   CALL newtondesc(X,Y,h,Xf,Yf,n)
   WRITE(*,*)Yf
  CASE(5)
   CALL newtondivididas(X,Y,Xf,Yf,n)
   WRITE(*,*)Yf
  CASE(6)
   ALLOCATE(a(n),c(n),b(n-1),d(n-1))
   CALL splinecubico(X,Y,a,b,c,d,n)
   print*,'A(el ultimo no sirve)'
   WRITE(*,*)a 
   WRITE(*,*)
   print*,'B'
   WRITE(*,*)b
   WRITE(*,*)
   print*,'C(el ultimo no sirve)'
   WRITE(*,*)c
   WRITE(*,*)
   print*,'D'
   WRITE(*,*)d
   WRITE(*,*)         
   !CALL aproxspline(Xf,Yf,X(1),h,a,b,c,d,n)
   !WRITE(*,*)Yf
   DEALLOCATE(a,b,c,d)
  CASE(7)
   WRITE(*,*)'grado del polinomio'
   READ(*,*)m !1GRADO DEL POLINOMIO DE CUADRADOS MINIMOS
   ALLOCATE(pol(m+1))
   CALL cuadmin(X,Y,pol,varianza,n,m) !recordar volver a ejecutar cuando se cambia el grado del polimonio!!!
   WRITE(*,*)pol
   WRITE(*,*)'varianza',varianza
   !CALL aproxcuadmin(Xf,Yf,pol,m)
   !WRITE(*,*)Yf
   DEALLOCATE(pol)  
END SELECT
 WRITE(*,*)'Ingrese 1 para interpolar por metodo directo, 2 por Lagrange, 3 por Newton ascendente' 
 WRITE(*,*)'4 por Newton descendente, 5 por Newton divididas, 6 para spline cubico, 7 para cuadrados minimos o 8 para salir'
 READ(*,*)op
END DO

CONTAINS

SUBROUTINE directo(X,Y,Xf,Yf,n)
REAL(8), DIMENSION(n) :: X,Xaux,Y,B
REAL(8), DIMENSION(n,n) :: A
REAL(8), DIMENSION(n,n+1) :: AA
REAL(8) Xf,Yf
INTEGER i,j,n
B=Y
DO i=1,n
 DO j=1,n
  A(i,j)=X(i)**(j-1)
 END DO
END DO
CALL amp(A,B,AA,n)
CALL gaussjordan(AA,Xaux,n) !Xaux son los coefincientes del polinomio 
WRITE(*,*)Xaux
Yf=0.0
DO i=1,n
 Yf=Yf+(Xaux(i)*(Xf**(i-1)))
END DO 
END SUBROUTINE

SUBROUTINE lagrange(X,Y,Xf,Yf,n)
REAL(8), DIMENSION(n) :: X,Y
REAL(8) Xf,Yf,L
INTEGER i,k,n
Yf=0.0
DO k=1,n
 L=1.0
 DO i=1,n
  IF (i.NE.k) THEN
   L=L*(Xf-X(i))/(X(k)-X(i))
  END IF
 END DO !L son los coeficientes de Lagrange
 WRITE(*,*)k,L
 Yf=Yf+(L*Y(k))
END DO   
END SUBROUTINE

SUBROUTINE newtondivididas(X,Y,Xf,Yf,n)
REAL(8), DIMENSION(n) :: X,Y
REAL(8), DIMENSION(n,n+1) :: M
REAL(8) Xf,Yf,aux
INTEGER i,D,n
M(:,1)=X(:)
M(:,2)=Y(:)
!D=j-2
DO D=1,n-1
 DO i=1,n-D
  M(i,D+2)=(M(i+1,D+1)-M(i,D+1))/(M(D+i,1)-M(i,1))
 END DO
END DO !COEFICIENTES DE NEWTON DIVIDIDAS
DO i=2,n+1
 WRITE(*,*)M(1,i)
END DO 
Yf=M(1,2)
aux=1.0
DO i=1,n-1
 aux=aux*(Xf-M(i,1))
 Yf=Yf+(aux*M(1,i+2))
END DO   
END SUBROUTINE

SUBROUTINE newtonasc(X,Y,h,Xf,Yf,n)
REAL(8), DIMENSION(n) :: X,Y
REAL(8), DIMENSION(n,n+1) :: M
REAL(8) Xf,Yf,aux,s,h
INTEGER i,D,n
M(:,1)=X(:)
M(:,2)=Y(:)
!D=j-2
DO D=1,n-1
 DO i=1,n-D
  M(i,D+2)=M(i+1,D+1)-M(i,D+1)
 END DO
END DO !COEFICIENTES DE NEWTON ASCENDENTE
!DO i=2,n+1
 !WRITE(*,*)'M(1,i)
!END DO 
s=(Xf-X(1))/h
Yf=M(1,2)
aux=1.0
DO i=1,n-1
 aux=aux*(s-i+1.0)/REAL(i)
 Yf=Yf+(aux*M(1,i+2))
END DO   
END SUBROUTINE

SUBROUTINE newtondesc(X,Y,h,Xf,Yf,n)
REAL(8), DIMENSION(n) :: X,Y
REAL(8), DIMENSION(n,n+1) :: M
REAL(8) Xf,Yf,aux,s,h
INTEGER i,D,n
M(:,1)=X(:)
M(:,2)=Y(:)
!D=j-2
DO D=1,n-1
 DO i=1,n-D
  M(i,D+2)=M(i+1,D+1)-M(i,D+1)
 END DO
END DO !COEFICIENTES DE NEWTON DESCENDENTES
!DO i=2,n+1
 !WRITE(*,*)M(n-i+2)
!END DO 
s=(X(n)-Xf)/h
Yf=M(n,2)
aux=1.0
DO i=1,n-1
 aux=aux*(s-i+1.0)/REAL(i)
 Yf=Yf+(aux*M(n-i,i+2)*((-1.0)**i))
END DO   
END SUBROUTINE

SUBROUTINE splinecubico(X,Y,a,b,c,d,n)
REAL(8) X(n),Y(n),H(n-1),a(n),b(n-1),c(n),d(n-1),U(n,n),aux(n)
INTEGER i,n
DO i=1,n-1
 H(i)=X(i+1)-X(i)
END DO
a=Y
U(1,1)=1.0
U(n,n)=1.0
aux(1)=0.0
aux(n)=0.0
DO i=2,n-1
 U(i,i)=2.0*(h(i)+h(i-1))
 U(i,i-1)=h(i-1)
  U(i,i+1)=h(i)
 aux(i)=(3.0*(a(i+1)-a(i))/h(i))-(3.0*(a(i)-a(i-1))/h(i-1))
END DO
CALL thomas(U,aux,c,n)
c(1)=0.0
c(n)=0.0
DO i=1,n-1
b(i)=((a(i+1)-a(i))/h(i))-(((2*c(i))+c(i+1))*(h(i)/3.0))
END DO
DO i=1,n-1
 d(i)=(c(i+1)-c(i))/(3*h(i))
END DO 
END SUBROUTINE

SUBROUTINE aproxspline(Xf,Yf,Xi,h,a,b,c,d,n)
REAL(8) Xf,Xi,aux,h,Yf,a(n),b(n-1),c(n-1),d(n)
INTEGER n,m
aux=Xi
DO WHILE (Yf<=aux)
 aux=aux+h
END DO
m=INT((aux-Xi)/h)
Yf=a(m)+(b(m)*Xf)+(c(m)*Xf*Xf)+(d(m)*Xf*Xf*Xf) 
END SUBROUTINE

SUBROUTINE cuadmin(X,Y,pol,varianza,n,m)
REAL(8) X(n),Y(n),pol(m+1),U(m+1,m+1),B(m+1),UU(m+1,m+2),varianza,p
INTEGER i,j,k,n,m
DO i=1,m+1
 DO j=1,m+1
  DO k=1,n
   U(i,j)=U(i,j)+(X(k)**(i+j-2))
  END DO
 END DO
END DO
DO i=1,m+1
 DO k=1,n
  B(i)=B(i)+(Y(k)*(X(k)**(i-1)))
 END DO
END DO
CALL amp(U,B,UU,m+1)
CALL gaussjordan(UU,pol,m+1)
varianza=0.0
DO i=1,n
 p=pol(1)
 DO k=2,m+1
  p=p+(pol(k)*(X(i)**(k-1)))
 END DO
 varianza=varianza+(((Y(i)-p)**2)/(n-m-1))
END DO          
END SUBROUTINE

SUBROUTINE aproxcuadmin(Xf,Yf,pol,m)
REAL(8) Xf,Yf,pol(m+1)
INTEGER i,m
Yf=pol(1)
DO i=2,m+1
Yf=Yf+(pol(i)*(Xf**(i-1)))
END DO
END SUBROUTINE

SUBROUTINE amp(A,B,AA,n)
INTEGER n
REAL(8), DIMENSION (n), INTENT(IN) :: B
REAL(8), DIMENSION (n,n), INTENT(IN) :: A
REAL(8), DIMENSION (n,n+1) :: AA
AA(:,1:n)=A
AA(:,n+1)=B
END SUBROUTINE

SUBROUTINE pivoteo (AA,k,n,pivot)
INTEGER k,i,n,filap
REAL(8), DIMENSION (n,n+1) :: AA
REAL(8), DIMENSION (n+1) :: aux
REAL(8) pivot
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

SUBROUTINE gaussjordan(AA,X,n)
REAL(8), DIMENSION(n,n+1) :: AA
REAL(8), DIMENSION(n) :: X
REAL(8) pivot
INTEGER k,i,n
DO k=1,n-1
 CALL pivoteo(AA,k,n,pivot)
 AA(k,:)=AA(K,:)/pivot
 DO i=k+1,n
  AA(i,:)=AA(i,:)-(AA(k,:)*AA(i,k))
 END DO
END DO
CALL pivoteo(AA,n,n,pivot)
AA(n,:)=AA(n,:)/pivot  
DO k=1,n-1
 DO i=n-k,1,-1
  AA(i,:)=AA(i,:)-(AA(n-k+1,:)*AA(i,n-k+1))
 END DO
END DO  
DO i=1,n
X(i)=AA(i,n+1)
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

