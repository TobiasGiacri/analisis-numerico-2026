!#######################################################################
!#                 OJO con la cantidad de puntos ¡¡                    #
!#   Si pones un punto de menos, te lo borra del archivo puntos.dat    #
!# RECORDAR PONER EL PASO PARA GRAFICAR     
! EN SPLINE.DAT TE DA LA TABLA DE VALORES PARA GRAFICAR A MANO         #
!EN COEFICIENTES.DAT TE DA LOS COEFICIENTES DE LOS N-1 POLINOMIOS QUE USO PARA GRAFICAR
!COEFICIENTES TAMBIÉN SON DADOS POR PANTALLA Y SE VEN MÁS CLARAMENTE
!#######################################################################
!############### MODIFICACIONES DEL PROGRAMA #################
!	- Cantidad de puntos
!	- Puntos en archivo
!	- Paso para graficar
!	- Si quiero saber cuanto vale la funcion en un punto debo ir a la 
!	  subrutina funcion y completar todo lo que me pide

PROGRAM Spline

  IMPLICIT NONE

INTEGER,PARAMETER :: n=4                     !CANTIDAD DE PUNTOS EN EL ARCHIVO
REAL(8),ALLOCATABLE :: a(:),b(:),c(:),d(:),x(:),h(:)

ALLOCATE(a(0:n-1),b(0:n-1),c(0:n-1),d(0:n-1),x(0:n-1),h(0:n-1))
!##### LOS DATOS SE INGRESAN POR ARCHIVO######
CALL ingreso_datos(n,a,x) !ingresa los datos
!CALL Puntos_Dato(n,a,x)
CALL formar_h(n,h,x) !forma h
CALL thomas(n,c,h,a) !calcula c
CALL formar_d(n,c,h,d)
CALL formar_b(n,a,c,h,b)
CALL graficar(n,a,b,c,d,x)
CALL coeficientes(n,a,b,c,d,x)
CALL funcion(n,a,b,c,d)


CONTAINS
!#######################################################################
SUBROUTINE Puntos_Dato (n,a,x)
INTEGER n,i
REAL(8) a(0:n-1), x(0:n-1)

a(0)=0
a(1)=21
a(2)=25
a(3)=22
!~ a(4)=9
!~ a(5)=7
!~ a(6)=3
!~ a(7)=0
!~ a(8)=

x(0)=48
x(1)=57
x(2)=62
x(3)=67
!~ x(4)=15
!~ x(5)=23
!~ x(6)=30
!~ x(7)=33
!~ x(8)=

OPEN(UNIT=2,FILE='puntos2.dat',STATUS='REPLACE')
    WRITE(*,*) 'Puntos para generar Spline Cubico (x,y)'
    DO i=0, n-1
        WRITE(2,'(2F12.6)',ADVANCE='NO') x(i),a(i)
    END DO
    CLOSE(2,STATUS='KEEP')
END SUBROUTINE

!###################################################

SUBROUTINE ingreso_datos(n,a,x)
INTEGER n,i
REAL(8) a(0:n-1),x(0:n-1)
    OPEN(UNIT=2,FILE='puntos.dat',STATUS='old')
    WRITE(*,*) 'Puntos para generar Spline Cubico (x,y)'
    DO i=0, n-1
        READ(2,*) x(i),a(i)
    END DO
    CLOSE(2,STATUS='KEEP')
END SUBROUTINE ingreso_datos

!#######################################################################
SUBROUTINE formar_h(n,h,x)
INTEGER n,i
REAL(8) h(0:n-1),x(0:n-1)
DO i=0, (n-1)
    h(i)=x(i+1) - x(i) 
END DO
END SUBROUTINE formar_h

!#######################################################################
SUBROUTINE formar_d(n,c,h,d)
INTEGER n,i
REAL(8) c(0:n-1),h(0:n-1),d(0:n-1)
DO i=0, n-2
    d(i)=(3*h(i))**(-1)*(c(i+1) - c(i))
END DO
END SUBROUTINE formar_d
!#######################################################################

SUBROUTINE formar_b(n,a,c,h,b)
INTEGER n,i
REAL(8) a(0:n-1),c(0:n-1),h(0:n-1),b(0:n-1)
DO i=0, n-2
    b(i)=(h(i))**(-1)*(a(i+1)-a(i))-(h(i)/3.)*(2*c(i)+c(i+1))
END DO
END SUBROUTINE formar_b

!#######################################################################
SUBROUTINE graficar(n,a,b,c,d,x)
INTEGER n,i
REAL(8) a(0:n-1),b(0:n-1),c(0:n-1),d(0:n-1),x(0:n-1),y,xx,dx
OPEN(UNIT=1,FILE='spline.dat',STATUS='unknown')
OPEN(UNIT=2,FILE='puntos.dat',STATUS='unknown')
DO i=0, n-1
    WRITE(2,'(2F70.60)',advance='no') x(i), a(i)
    WRITE(2,*)
END DO

!#####RECORDAR PONER EL PASO PARA GRAFICAR#######
dx=0.05                                            !PASO PARA GRAFICAR
DO i=0, n-1
    xx=x(i)
    y=a(i) + b(i)*(xx-x(i)) + c(i)*(xx-x(i))**2 + d(i)*(xx-x(i))**(3.0)
    WRITE(*,'(2F70.60)',advance='no')xx,y
    WRITE(*,*)
    WRITE(1,*)
    DO WHILE (xx<x(i+1)) !(xx<x(i+1)) cuando decrece Y y (xx>x(i+1)) cuando Y crece
        y=a(i) + b(i)*(xx-x(i)) + c(i)*(xx-x(i))**2+ d(i)*(xx-x(i))**(3.0)
        WRITE(1,'(2F70.60)',advance='no') xx,y
        WRITE(1,*)
        xx=xx+dx !- solo para el catodo
    END DO
END DO
CLOSE(UNIT=1,STATUS='keep')
CLOSE(UNIT=2,STATUS='keep')
CALL SYSTEM ("gnuplot -persist 'GraficoSpline.p' ")
END SUBROUTINE graficar
!#######################################################################
SUBROUTINE coeficientes(n,a,b,c,d,x)
INTEGER n,i
REAL(8) a(0:n-1),b(0:n-1),c(0:n-1),d(0:n-1),x(0:n-1)
OPEN(UNIT=3,FILE='coeficientes.dat',STATUS='replace')
WRITE(*,*) 'Lista de coeficientes, ai + bi(x-xi) + ci(x-xi)**2 + di(x-xi)**3'
WRITE(*,*)
WRITE(3,*) 'Lista de coeficientes, ai + bi(x-xi) + ci(x-xi)**2 + di(x-xi)**3'
WRITE(3,*)
WRITE(*,'(5A10)') 'x(i)','f(xi)=ai','b(i)','c(i)','d(i)'
DO i=0, n-1 !originalmente aca decia n-2 pero sino no t muestra el ultimo punto
    WRITE(*,'(5F10.4)',advance='no') x(i),a(i),b(i),c(i),d(i)
    WRITE(*,*)
    WRITE(3,'(5F10.4)',advance='no') x(i),a(i),b(i),c(i),d(i)
    WRITE(3,*)
END DO
CLOSE(UNIT=3,STATUS='keep')
END SUBROUTINE coeficientes
!#######################################################################
SUBROUTINE sistema_thomas(n,l,d,u,b,a,h)
INTEGER n,i
REAL(8) l(n),d(n),u(n),b(n),a(0:n-1),h(0:n-1)
d(1)=1
d(n)=1
DO i=2, n-1
   d(i)=2*(h(i-2) + h(i-1))
END DO
l(n)=0
DO i=2,n-1
    l(i)=h(i-2)
END DO
u(1)=0
DO i=2, n-1
    u(i)=h(i-1)
END DO
b(1)=0
b(n)=0
DO i=2, n-1
    b(i)=(3./h(i-1))*(a(i)-a(i-1)) - (3./h(i-2))*(a(i-1)-a(i-2))
    b(2)=3/h(1) * ( a(2)-a(1) ) - 3/h(0) * ( a(1) - a(0) )
END DO
END SUBROUTINE
!#######################################################################
SUBROUTINE thomas(orden,c,h,a)
INTEGER(4) orden,i
REAL(8), DIMENSION (orden) :: d,l,u,b,x
REAL(8) a(0:orden-1),h(0:orden-1),c(0:orden-1)
CALL sistema_thomas(orden,l,d,u,b,a,h)
DO i=1,orden-1
    IF (d(i).ne.0) THEN
        u(i)=u(i)/d(i)
        b(i)=b(i)/d(i)
        d(i)=1
        d(i+1)=d(i+1)-l(i+1)*u(i)
        b(i+1)=b(i+1)-l(i+1)*b(i)
        l(i+1)=0
    END IF
END DO
X(orden)=B(orden)/D(orden)
i=orden-1
DO WHILE (i.ge.1)
    x(i)=B(i)-U(i)*x(i+1)
    i=i-1
END DO
DO i=0, orden-1
    c(i)=x(i+1)
END DO  
END SUBROUTINE thomas
!#######################################################################
SUBROUTINE funcion(n,a,b,c,d)
REAL(8) a(0:n-1),b(0:n-1),c(0:n-1),d(0:n-1), func
INTEGER n
!VALOR DEL PUNTO DEL QUE QUIERO CONOCER EL VALOR DE LA FUNCION
REAL(8), PARAMETER:: valor=60.         !valor del cual se desea calcular la funcion
!VALOR DEL PUNTO INICIAL DEL POLINOMIO CON EL QUE VOY A CALCULAR
REAL(8), PARAMETER ::equis=57.           !valor del punto con cuyo polinimio se calculara la funcion
!SE PONE EL VALOR DE I CORRESPONDIENTE AL PTO DONDE ARRANCA EL POLINIMIO A USAR o sea que el primer punto es 0 y empezas a contar desde ahi
INTEGER, PARAMETER:: i=1                !punto nº (van del 0 al n-1)
func= a(i) +b(i)*(valor-equis) + c(i)*((valor-equis)**2) +d(i)*((valor-equis)**3)
!ai + bi(x-xi) + ci(x-xi)**2 + di(x-xi)**3'
WRITE(*,*) 'El valor de la funcion en ',valor, ' es'
WRITE(*, '(F70.60)') func
END SUBROUTINE funcion
!#######################################################################
END PROGRAM

