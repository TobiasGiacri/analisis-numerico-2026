!############################ Elipticas ################################

!-Poseen condiciones de borde.
!-No dependen del tiempo.
!-Se aplican para resolver problema estacionarios.
!-Las matrices resultantes son ralas o de banda

!##################### MODIFICACION DEL PROGRAMA ########################
! 1) Cargar la longitud en x en la variable a.
! 2) Cargar la longitud en y en la variable b.
! 3) Cargar el delta x en h y el delta y en k.
! 4) Cargar las condiciones de contorno de la placa.
! 5) En la subroutine gausseidel modificar la tolerancia en t1.

!LA SOLUCION DE LA DISTRIBUCION DE TEMPERATURAS ESTA EN EL ARCHIVO condicionesiniciales.txt
! al final de todo
! NO ABRIR NUNCA EL ARCHIVO solucion.txt

PROGRAM elipticas

IMPLICIT NONE
!####DECLARACION DE VARIABLES###########################################
REAL(8),PARAMETER :: a=5.
!#######################################################################
!# En el parametro "a" se coloca la longitud en x.                     #
!#######################################################################
REAL(8),PARAMETER :: b=4.
!#######################################################################
!# En el parametro "b" se coloca la longitud en y.                     #
!#######################################################################
REAL(8),PARAMETER :: h=1.
!#######################################################################
!# En el parametro "h" se coloca la longitud del subintervalo en x.    #
!#######################################################################
REAL(8),PARAMETER :: k=1.
!#######################################################################
!# En el parametro "k" se coloca la longitud del subintervalo en y.    #
!#######################################################################
REAL(8),ALLOCATABLE :: u(:,:),c(:,:)
INTEGER :: nx,ny,orden

OPEN(UNIT=1,FILE='condicionesiniciales.txt',STATUS='REPLACE')
OPEN(UNIT=2,FILE='gausseidel.txt',STATUS='REPLACE')

WRITE(1,'(A/)')'ESTE ARCHIVO FUE HECHO PARA COMPROBAR SI SE INGRESARON BIEN LOS DATOS'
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
!###FUNCIONES Y SUBRUTINAS##############################################
SUBROUTINE datos(nx,ny,u,c,orden)
INTEGER :: i,j,nx,ny,orden
REAL(8) :: u(0:ny,0:nx),c(0:ny,0:nx)   !NY Y NX ES LA LONG FINAL DEL INTERVALO
u=0.
!seguir un sentido para no saltearse ninguno  U(y,x) ojo, "y" arranca de arriba para abajo 
!0 1  2  3  4 j
!1 -  -  -  -
!2 -  -  -  -
!3 -  -  -  -
!i
!####CONDICIONES DE FRONTERAS###########################################
!u(0,:)=5. !superior  
!u(:,nx)=50. !derecha

u(0,1) = 60.
u(0,2) = 120.
u(0,3) = 180.
u(0,4) = 240.
u(0,5) = 300.

u(1,nx) = 225.
u(2,nx) = 150.
u(3,nx) = 75.

u(:,0)=0. !izquierda
u(ny,:)=0. !inferior
!####NODOS NO TOCAR#####################################################
c=1.0 !inicializa todo en 1
c(:,0)=0.0
c(0,:)=0.0
c(ny,:)=0.0
c(:,nx)=0.0

!#######################################################################

WRITE(1,*)'------------------------------------------------------------'
WRITE(1,*)'Las condiciones iniciales son:'
WRITE(1,*)
CALL imprimematrizen1(ny,nx,0,u)
WRITE(1,*)
WRITE(1,*)'------------------------------------------------------------'
!esto es para armar los contornos, hago ceros los contornos y unos los interiores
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
!#######################################################################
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
!#######################################################################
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
!#######################################################################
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
!#######################################################################
SUBROUTINE imprimevector(n,v)
INTEGER :: i,n
REAL(8),DIMENSION(n) :: v

DO i=1,n
    WRITE(2,'(f12.7)',ADVANCE='NO')v(i)
END DO

END SUBROUTINE imprimevector
!#######################################################################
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
!#######################################################################
SUBROUTINE grafica(nx,ny,u)
INTEGER :: i,j,nx,ny,z
REAL(8) :: u(0:ny,0:nx)

OPEN(UNIT=8,FILE='solucion.txt',STATUS='REPLACE')
DO j=0,nx
    DO i=0,ny
    z=ny-i
    WRITE(8,*)j,z,u(i,j)
    END DO
    WRITE(8,*)
END DO
CLOSE(UNIT=8,STATUS='KEEP')

call system ("gnuplot -persist temp.p")

END SUBROUTINE grafica
!#######################################################################

END PROGRAM

