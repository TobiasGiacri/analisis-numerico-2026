pROGRAM SistemasEcuacionesNoLineales_Newton
IMPLICIT NONE
INTEGER, PARAMETER :: n=3
REAL vi(n),tol
INTEGER it
!modificar el valor de n (cantidad de ecuaciones)
!modificar los valores iniciales
!Modificar el vector de funciones(igualado a cero)
!Modificar el jacobiano derivando parcialmente

vi(1)=1. !x  VALORES CERCANOS A LA SUPUESTA SOLUCION (VALOR X DE LA INTERSECCION)
vi(2)=1. !y  
vi(3)=1. !z

it=1000
tol=0.0001   !TOLERANCIA

call newtonvec(vi,it,tol)

CONTAINS
!-----------------------------------------------------------------------
FUNCTION vf(v)
REAL vf(n),v(n)

vf(1)=(v(1)**2)+(v(2)**2)+(v(3)**2)-1                   !******LAS FUNCIONES TIENEN QUE ESTAR IGUALAS A CERO!
vf(2)=(v(1)**2)+(v(3)**2)-0.25 !!!! V(2) es y , V(1) es x 
vf(3)=(v(1)**2)+(v(2)**2)-4*v(3)

END FUNCTION
!-----------------------------------------------------------------------
FUNCTION jacobiano(V)
REAL V(n), jacobiano (n,n)
jacobiano(1,1)=2*v(1)    !!!deriva de vf(1) con respexto a x
jacobiano(1,2)=2*v(2)                !!!!deriva de vf(1) con respexto a y
jacobiano(1,3)=2*v(3) 
!derivadas de f2 con respecto a cada variable
jacobiano(2,1)=2*v(1)
jacobiano(2,2)=0.
jacobiano(2,3)=2*v(3)
!Derivadas f3 con respecto a cada variable
jacobiano(3,1)=2*v(1)
jacobiano(3,2)=2*v(2)
jacobiano(3,3)=-4.

END FUNCTION
!-----------------------------------------------------------------------
SUBROUTINE newtonvec(vi,it,tol)
INTEGER it,i
REAL V(n),vi(n), DV(n), J(n,n), tol, e, VA(n), er
v=vi
i=0
e=2*tol
DO WHILE ((e>tol).AND.(i<it))
 VA=V                  !Solo para error en x  
 J=jacobiano(V)
 DV=VF(V)
 WRITE(*,'(A15,3f20.15)')'F', dv
 DV=gauss(J,DV,n)
 V=V-DV
 e=maxval(abs(V-VA))   !Error en x
 !er=maxval(abs(V-VA)/V)
!~  e=normaMv(DV,n)       !Error en y
 i=i+1

WRITE(*,'(A11,I3)')'iteracion:', i
WRITE(*,'(A15,3f20.15)')'las raices son ', v
WRITE(*,'(A12,f15.10)')'el error abs es ', e
!WRITE(*,'(A12,f15.10)')'el error rel es ', er 
PRINT*
END DO 

END SUBROUTINE
!-----------------------------------------------------------------------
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
!-----------------------------------------------------------------------
SUBROUTINE amp(A,B,AA,n)
INTEGER n
REAL, DIMENSION (n), INTENT(IN) :: B
REAL, DIMENSION (n,n), INTENT(IN) :: A
REAL, DIMENSION (n,n+1) :: AA
AA(:,1:n)=A
AA(:,n+1)=B
END SUBROUTINE
!-----------------------------------------------------------------------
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
!-----------------------------------------------------------------------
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
!-----------------------------------------------------------------------
END PROGRAM

!encontrar la solucion de un sist. de n ec. no lineales con n incognitas. Encontrar la solucion significa halla el vector X
!X=(x1,x2,x3,..,xn) tal que F(X)=0

!!!dado : f(x,y)=0 g(x,y)=0 , el sistema posee una solucion S=(s,t)
!det de la matriz jacob no nulo p/ (x.y)=(s,t), ya que en el esquema iterativo se invierte la matriz jacob por lo tanto de ser no nulo
!Xk+1=Xk-|J(xk)|**-1.F(Xk)

!el metodo puede interpretarse en termino de una "linealizacion". consiste basicamente en sustituir f(x+h) por la contidad 
!f(x)+f'(x).h=0 p/ determinar asi el valor del incremento (coreccion) h
!!!fx(x,y).h+fy(x,y).k=-f(x,y)  gx(x,y).h+gy(x,y).k=-g(x,y) h=(s-x) k=(t-y)
!los valores h(VALOR DEL INCREMENTO) y k son la solucion del sist de ec lineales y puedel estimar mediante el 
!!!METODOS INDIRECTOS O DIRECTOS , teniendo en cuenta q se RESUELVE un SIST DE ECUACIONES LINEALES EN CADA ITERACION
!solucion: s=x+h t=y+k
!pues p/ esos (x,y) el sist linela tendra unica solucion h=h(x,y) k=k(x,y). el pto ((x+h(x,y)), (y+k(x,y)))

!metodo robusto, convergencia cuadratica
!realiza elevada cand de evaluaciones funcionales(evalua la matriz jacobiana en cada iteracion)
!PUEDE DIVERGIR SI EL PUNTO DE PARTIDA ESTA ALEJADO DE LA SOLUCION.
!si la anct de avriables es elevada, se dificulta la obtencion de un valor incicial

