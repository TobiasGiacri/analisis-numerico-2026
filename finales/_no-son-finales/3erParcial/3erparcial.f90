!################# MODIFICACIONES EN EL PROGRAMA #######################

!Este programa esta diceñado para encontrar la solucion de un sistema
!de ecuaciones no lineales.                                          

! 1) Cambiar la tolerancia
! 2) Colocar en n el orden del sistema de ecuaciones
! 3) Seleccionar el metodo para resolver
! 4) Cargar las funciones en la subroutine "funcion":
!      Se cargan las funciones igualadas a cero 
!      Donde x= x(1) e y=x(2)
! 5) Cargar el Jacobiano en la subroutine "jacobiano"
! 6) En la subroutine del metodo elegido cargar las condiciones iniciales

!#######################################################################
PROGRAM sistemasnolineales
IMPLICIT NONE
REAL(8),PARAMETER :: tolerancia=1.E-7
! En el paremetro tolerancia se coloca el maximo error.               
INTEGER,PARAMETER :: maxiter=400
!En el paremetro maxiter se coloca la maxima cantidad iteraciones                                     
INTEGER,PARAMETER :: n=2
!En n se coloca el orden del sistema de ecuaciones no lineales
INTEGER,PARAMETER :: metodo=1
!En el parametro metodo se selecciona lo que se desea realizar:     
!1: Metodo Punto fijo sistematico.
!2: Metodo Newton.
!3: Metodo Quasi Newton.

OPEN(UNIT=1,FILE='resolucion.dat',STATUS='REPLACE')
OPEN(UNIT=2,FILE='jacinv.dat',STATUS='REPLACE')


SELECT CASE(metodo) 
    CASE(1)
        CALL puntofijo
        WRITE(*,*)'La resolucion se encuentra en archivo resolucion.dat'
    CASE(2)
        CALL newtonraphson
        WRITE(*,*)'La resolucion se encuentra en archivo resolucion.dat'
    CASE(3)
        CALL quasinewton
        WRITE(*,*)'La resolucion se encuentra en archivo resolucion.dat'
END SELECT

CLOSE(UNIT=1,STATUS='KEEP')
CLOSE(UNIT=2,STATUS='KEEP')


CALL SYSTEM ("C:\gnuplot\bin\gnuplot.exe -persist graficos2.p ") !!modificar funciones en script y=(x)
CONTAINS
SUBROUTINE funcion(f,x) !AGREGAR FUNCIONES=0
REAL(8) f(n),x(n)

f(2)=sqrt(1-x**2)-atan(exp(x)-x)   (x(1)**2)+(x(2)**2)-4
f(1)=1-x**2   tan(x(2))+(2*x(1))-(2.7183**x(1))


!~ f(3)=x(1)**2 + x(2)**2 - 4*x(3)
END SUBROUTINE funcion

SUBROUTINE jacobiano(jac,x)   !MODIFICAR JACOBIANO:
! derivada f1 respecto de x1, respecto de x2.....respecto de xn              ( F1x=jac(1,1)      F1y=jac(1,2) )
! ..3                                                                        (                                )
! derivada fn respecto de x1, respecto de x2.....respecto de xn              ( F2x=jac(2,1)      F2y=jac(2,2) )
REAL(8) jac(n,n),x(n)

 jac(1,1)=2-(2.7183**x(1))
 jac(1,2)=1/(cos(x(2))**2)
!~  Jac(1,3)=2*x(3)
 jac(2,1)=2*x(1)
 jac(2,2)=2*x(2)
!~  Jac(2,3)=2*x(3)
!~  Jac(3,1)=2*x(1)                              ## Si se va a NaN cambiar las filas para que no diverja
!~  Jac(3,2)=2*x(2)
!~  Jac(3,3)=-4.
 
END SUBROUTINE

SUBROUTINE IngresaMatrisAmpliadaConIdentidad(a,amp,b)
REAL(8), DIMENSION(n,n*2) :: amp
REAL(8), DIMENSION(n,n) :: a,b
INTEGER fila,columna
!CREA MATRIZ IDENTIDAD
b=0
DO fila=1,n
    b(fila,fila)=1
END DO
!CREA LA MATRIZ AMPLIADA
DO fila=1,n
    DO columna=1,n
        amp(fila,columna)=a(fila,columna)
        amp(fila,n+columna)=b(fila,columna)
    END DO
END DO
END SUBROUTINE IngresaMatrisAmpliadaConIdentidad

SUBROUTINE GaussJordan(amp,b)
REAL(8), DIMENSION(n,n*2) :: amp
REAL(8), DIMENSION(n,n) :: b
REAL(8) aux
INTEGER fila,columna,operar
DO fila=1,n
    CALL PivoteoParcial(amp,fila)
    DO columna=fila+1,n*2
        amp(fila,columna)=amp(fila,columna)/amp(fila,fila)
    END DO
    amp(fila,fila)=1.0
    DO operar=fila+1,n
        aux=amp(operar,fila)
        DO columna=fila+1,n*2
            amp(operar,columna)=amp(operar,columna)-(amp(fila,columna)*aux)
        END DO
        amp(operar,fila)=0
    END DO
END DO
DO fila=n,2,-1
     DO operar=fila-1,1,-1
         amp(operar,:)=amp(operar,:)-(amp(fila,:)*amp(operar,fila))
     END DO
 END DO

DO fila=1,n
    DO columna=1,n
        b(fila,columna)=amp(fila,n+columna)
    END DO
END DO
END SUBROUTINE GaussJordan

SUBROUTINE PivoteoParcial(amp,fila)
REAL(8),DIMENSION(n,n*2) :: amp
REAL(8) :: maximo, auxiliar
INTEGER fila,nuevafila,h
maximo=0
nuevafila=fila
DO h=fila,n
    IF (ABS(amp(h,fila))>maximo) THEN
        maximo=ABS(amp(h,fila))
        nuevafila=h
    END IF
END DO
DO h=fila,n*2
   auxiliar=amp(fila,h)
   amp(fila,h)=amp(nuevafila,h)
   amp(nuevafila,h)=auxiliar
END DO
END SUBROUTINE PivoteoParcial

SUBROUTINE salida(x,error,iter)
INTEGER :: i,iter
REAL(8) :: x(n),error
WRITE(1,*)'Iteracion: ',iter
DO i=1,n
    WRITE(1,'(A,I2,A,F15.10)')'X(',i,')= ',x(i)
END DO
WRITE(1,'(A,F12.10)')'Error: ',error
WRITE(1,*)'.........................................'
END SUBROUTINE salida

SUBROUTINE imprimematriz(filas,columnas,mat)
INTEGER :: i,j,filas,columnas
REAL(8),DIMENSION(filas,columnas) :: mat
DO i=1,filas
    DO j=1,columnas
        WRITE(2,'(f15.9)',ADVANCE='NO')mat(i,j)
    END DO
    WRITE(2,*)
END DO
WRITE(2,*)'------------------------------'
END SUBROUTINE imprimematriz

SUBROUTINE puntofijo    !AGREGAR SOL INICIAL

INTEGER :: iter
REAL(8),DIMENSION(n,2*n) :: amp
REAL(8),DIMENSION(n,n) :: jac,jacinv,lamda
REAL(8),DIMENSION(n) :: f,x
REAL(8) :: error
WRITE(1,'(A/)')' RESOLUCION MEDIANTE PUNTO FIJO '
!Aca se coloca la solucion inicial, debe ser lo mas aproximada a la real.
x(1)=-0.53
x(2)=0.51
!~ x(3)=1.
CALL jacobiano(jac,x)
CALL IngresaMatrisAmpliadaConIdentidad(jac,amp,jacinv)
CALL GaussJordan(amp,jacinv)
lamda=(-1.0)*(jacinv)
iter=0
CALL funcion(f,x)
error=MAXVAL(ABS(f))
CALL salida(x,error,iter)
DO WHILE ((iter<maxiter).and.(error>tolerancia))
    CALL funcion(f,x)
    x=x+MATMUL(lamda,f)
    CALL funcion(f,x)
    error=MAXVAL(ABS(f))
    
    iter=iter+1
    CALL salida(x,error,iter)
END DO
END SUBROUTINE puntofijo

SUBROUTINE newtonraphson     !AGREGAR SOL INICIAL
INTEGER :: iter
REAL(8),DIMENSION(n,2*n) :: amp
REAL(8),DIMENSION(n,n) :: jac,jacinv,lamda
REAL(8),DIMENSION(n) :: f,x
REAL(8) :: error
WRITE(1,'(A/)')' RESOLUCION MEDIANTE NEWTON RAPHSON '
!Aca se coloca la solucion inicial, debe ser lo mas aproximada a la real.
!SOLUCION INICIAL
x(1)=-0.53
x(2)=0.51
!~ x(3)=1.

CALL funcion(f,x)
error=MAXVAL(ABS(f))
iter=0
DO WHILE ((iter<maxiter).and.(error>tolerancia))
    CALL jacobiano(jac,x)
    CALL IngresaMatrisAmpliadaConIdentidad(jac,amp,jacinv)
    CALL GaussJordan(amp,jacinv)
    CALL imprimematriz(n,n,jacinv)
    lamda=-1.*jacinv
    x=x+MATMUL(lamda,f)
    CALL funcion(f,x)
    error=MAXVAL(ABS(f))
    iter=iter+1
    CALL salida(x,error,iter)
END DO
END SUBROUTINE newtonraphson

SUBROUTINE quasinewton      !AGREGAR SOL INICIAL
INTEGER :: iter,i
REAL(8),DIMENSION(n,n) :: jac(n,n)
REAL(8),DIMENSION(n) :: f,x
REAL(8) :: error
WRITE(1,'(A/)')' RESOLUCION MEDIANTE QUASI NEWTON '
!Aca se coloca la solucion inicial, debe ser lo mas aproximada a la real.
x(1)=-0.53
x(2)=0.51
!~ x(3)=0.3
CALL funcion(f,x)
error=MAXVAL(ABS(f))
iter=0
DO WHILE ((iter<maxiter).and.(error>tolerancia))
    CALL jacobiano(jac,x)
    DO i=1,n
        x(i)=x(i)-f(i)/jac(i,i)
    END DO
    CALL funcion(f,x)
    error=MAXVAL(ABS(f))
    iter=iter+1
    CALL salida(x,error,iter)
END DO
END SUBROUTINE quasinewton

END PROGRAM
