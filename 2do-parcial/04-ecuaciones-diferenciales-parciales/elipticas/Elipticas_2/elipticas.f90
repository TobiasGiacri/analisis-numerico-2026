
PROGRAM elipticas

IMPLICIT NONE
!Declaracion de variables
REAL(8),PARAMETER :: a=10. !Longitud de x                  
REAL(8),PARAMETER :: b=18. !Longitud de y
REAL(8),PARAMETER :: h=2. !subintervalo de x
REAL(8),PARAMETER :: k=2. !subintervalo de y
REAL(8),ALLOCATABLE :: u(:,:),c(:,:)
INTEGER :: nx,ny,orden

OPEN(UNIT=1,FILE='condicionesiniciales.txt',STATUS='REPLACE')
OPEN(UNIT=2,FILE='gausseidel.txt',STATUS='REPLACE')

nx=floor((a/h)+0.5)
ny=floor((b/k) +0.5)
ALLOCATE(u(0:ny,0:nx),c(0:ny,0:nx))
CALL datos (nx,ny,u,c,orden)
CALL armomatriz(nx,ny,orden,c,u)
CALL grafica(nx,ny,u)
CLOSE(UNIT=1,STATUS='KEEP')
CLOSE(UNIT=2,STATUS='KEEP')
DEALLOCATE(u,c)

CONTAINS
!Funciones y subrutinas
SUBROUTINE datos(nx,ny,u,c,orden)
  INTEGER :: i,j,nx,ny,orden
  REAL(8) :: u(0:ny,0:nx),c(0:ny,0:nx) , y, dy
  u=0.

!Condiciones de frontera
dy = b / ny
DO i = 0, ny
  y = i * dy
  u(i, 0) = 512.0 - (511.0 / 18.0) * y   ! Borde izquierdo
  u(i, nx) = 512.0 * 2.0 * (y / 18.0)    ! Borde derecho
END DO

u(0, :) = 512.    ! Borde inferior
u(ny, :) = 1.     ! Borde superior

!Nodos
c=1.0 !inicializa todo en 1
c(:,0)=0.0
c(0,:)=0.0
c(ny,:)=0.0
c(:,nx)=0.0

WRITE(1,*)'------------------------------------------------------------'
WRITE(1,*)'Condiciones iniciales:'
WRITE(1,*)
CALL imprimematrizen1(ny,nx,0,u)
WRITE(1,*)
WRITE(1,*)'------------------------------------------------------------'

orden=0
DO i=0,ny   
    DO j=0,nx     
        IF (c(i,j).ne.0) THEN !solo analizo los interiores
          orden=orden+1
          c(i,j)=orden
        END IF
    END DO
END DO
WRITE(1,*)'------------------------------------------------------------'
WRITE(1,*)'Los nodos son: '
WRITE(1,*)
CALL imprimematrizen1(ny,nx,0,c)
WRITE(1,*)
WRITE(1,*)'------------------------------------------------------------'
write(*,*)'se ingresaron los datos'
END SUBROUTINE datos


SUBROUTINE armomatriz(nx,ny,orden,c,u)
REAL(8) :: c(0:ny,0:nx),b(orden), a(orden,orden),u( 0:nY,0:nX ),aext(orden,orden+1),x(orden)
INTEGER :: nx,ny,i,j,p,t,q,orden,s

p=0
DO i=0,ny     
    DO j=0,nx
    IF (c(i,j).ne.0) THEN !solo analizo los interiores
        p=p+1
        b(p)=0.0
        a(p,p)=-4.0   !se multiplica por -4 segun la formula del gradiente cuadrado
        IF (c(i-1,j)==0) THEN !arriba
            b(p)=-u(i-1,j)+b(p)
        ELSE
            s=floor(c(i-1,j) +0.5)
            a(p,s)=1.0
        END IF
        IF (c(i+1,j)==0) THEN
            b(p)=-u(i+1,j)+b(p)
        ELSE
            s=floor(c(i+1,j) +0.5)
            a(p,s)=1.0
        END IF
        IF (c(i,j+1)==0) THEN
            b(p)=-u(i,j+1)+b(p)
        ELSE
            s=floor(c(i,j+1) +0.5) 
            a(p,s)=1.0
        END IF
        IF (c(i,j-1)==0) THEN
            b(p)=-u(i,j-1)+b(p)
        ELSE
            s=floor((c(i,j-1))+0.5)
            a(p,s)=1.0
        END IF
    END IF
    END DO
END DO
DO t=1,orden  !arma la matriz extendida
    DO q=1,orden+1
        IF (q<(orden+1)) THEN
            aext(t,q)=a(t,q)
        ELSE
            aext(t,q)=b(t)
        END IF
    END DO
END DO
WRITE(1,*)'------------------------------------------------------------'
WRITE(1,'(A/)')'La matriz ampliada a resolver es: '
CALL imprimematrizen1(orden,orden+1,1,aext)
WRITE(1,*)
WRITE(1,*)'------------------------------------------------------------'
CALL gaussseidel(orden,aext,x)
p=0
DO i=0,ny   
    DO j=0,nx     
        IF (c(i,j).ne.0) THEN !solo analizo los interiores
            p=p+1
            u(i,j)=x(p)
        END IF
    END DO
END DO
WRITE(1,*)'------------------------------------------------------------'
WRITE(1,'(A/)')'La distribucion de temperatura es: '
CALL imprimematrizen1(ny,nx,0,u)
WRITE(1,*)
WRITE(1,*)'------------------------------------------------------------'
 
END SUBROUTINE armomatriz


SUBROUTINE gaussseidel(n,matamp,x)
INTEGER :: MaxIt,iter,i,n
LOGICAL :: sigue
REAL(8) :: t1,matamp(n,n+1),x(n),nr,x_(n),er

WRITE(2,'(A/)')'Resolucion de Gauss Seidel'
maxit=999999
t1=0.0001
X=0. ! trabajo con el vector nulo
sigue=.true.
iter=0
x_=0
DO WHILE (sigue)
    DO i=1,n
        x(i)=((matamp(i,i))**(-1))*(matamp(i,n+1)-sumatoria(matamp,x,i,n))
    END DO
    iter=iter+1
    nr=maxval(abs(matmul(matamp(:,1:n),x)-matamp(:,n+1)))
    er=(maxval(abs(x-x_))/maxval(abs(x)))
    x_=x
    WRITE(2,*) '.....................................'
    WRITE(2,*) 'Interacion: ',iter
    WRITE(2,*) 'Norma del residuo: ',nr
    CALL imprimevector(n,x)
    WRITE(2,*) '.....................................'
    WRITE(2,*)
    IF (nr<t1) THEN
        WRITE(2,*)'la solucion cumple con la cota norma M, se aproxima en ',log10(t1**(-1)),' cifras decimales.'
        sigue=.false.
    END IF
    IF (iter==MaxIt) then
      sigue=.false.
      WRITE(2,*) 'No se asegura la convergencia en ',iter,' iteraciones.'
    END IF
END DO
WRITE(2,*) iter
END SUBROUTINE gaussseidel


FUNCTION sumatoria(m,x,i,n)
INTEGER :: i,j,n
REAL(8) :: sumatoria,m(n,n+1),x(n)

sumatoria=0
DO j=1, n
    IF (j/=i) THEN
        sumatoria=sumatoria + m(i,j)*x(j)
    END IF
END DO

END FUNCTION sumatoria


SUBROUTINE imprimevector(n,v)
INTEGER :: i,n
REAL(8),DIMENSION(n) :: v

DO i=1,n
    WRITE(2,'(f12.7)',ADVANCE='NO')v(i)
END DO

END SUBROUTINE imprimevector


SUBROUTINE imprimematrizen1(fila,columna,inicio,matriz)
INTEGER :: fila,columna,inicio,i,j
REAL(8) :: matriz(inicio:fila,inicio:columna)
DO i=inicio,fila
    DO j=inicio,columna
        WRITE (1,'(F10.4)',ADVANCE='NO')matriz(i,j)
    END DO
    WRITE(1,*)
END DO

END SUBROUTINE imprimematrizen1


SUBROUTINE grafica(nx, ny, u)
  INTEGER :: i, j, nx, ny
  REAL(8) :: u(0:ny, 0:nx)
  REAL(8) :: x, y

  OPEN(UNIT=8, FILE='solucion.txt', STATUS='REPLACE')
  DO i = 0, ny
    DO j = 0, nx
      x = j *h  ! Ajustar según el delta x
      y = i * k   ! Ajustar según el delta y
      WRITE(8, *) x, y, u(i, j)
    END DO
    WRITE(8,*)
  END DO
  CLOSE(UNIT=8, STATUS='KEEP')
  CALL SYSTEM("gnuplot -persist temp.p")
END SUBROUTINE grafica
END PROGRAM

