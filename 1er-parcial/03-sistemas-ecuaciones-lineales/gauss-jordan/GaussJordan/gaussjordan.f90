
!########### MODIFICACION DEL PROGRAMA ###########
!	-Cambiar el orden de la matriz
!	-Ingresar la matriz y los terminos independientes 
!#######################################################################
! Este algoritmo lleva el sistema Ax=b a un sistema equivalente diagonal Dx=c
! El metodo hace operaciones entre filas de forma tal de diagonalizar la matriz.
!#######################################################################
PROGRAM metodos_directos
    IMPLICIT NONE
!----DECLARACION DE VARIABLES----------------------------------------------------
INTEGER, PARAMETER :: orden=4!ORDEN DE LA MATRIZ 

REAL(8), DIMENSION(orden,orden+1) :: amp
REAL(8), DIMENSION(orden,orden) :: a, b
REAL(8), DIMENSION(orden) :: x

!----SECCION EJECUTABLE-----------------------------------------------------------
CALL IngresaMatrizAmpliada(a,amp,b)


!--ACA SELECCIONO EL METODO-------------------------------------------------------
CALL GaussJordan(amp,x)
Call ImprimeSolucion(x)

CONTAINS

SUBROUTINE IngresaMatrizAmpliada(A,amp,B)
REAL(8), DIMENSION(orden,orden+1) :: amp
REAL(8), DIMENSION(orden,orden) :: A
REAL(8), DIMENSION(orden) :: B
INTEGER fila,columna
!##MATRIZ A##
A(2,1)=0.50  ;  A(2,2)=0.25  ;  A(2,3)=0.00  ;  A(2,4)=0.00  ;
A(1,1)=0.30  ;  A(1,2)=0.80  ;  A(1,3)=0.40  ;  A(1,4)=0.00  ;
A(4,1)=0.00  ;  A(4,2)=0.20  ;  A(4,3)=1.00  ;  A(4,4)=0.60  ;
A(3,1)=0.00  ;  A(3,2)=0.00  ;  A(3,3)=1.00  ;  A(3,4)=-3.00 ;

!##TERMINOS INDEPENDIENTES##
B(2)=0.32
B(1)=0.77
B(4)=-0.60
B(3)=-2.00

DO fila=1,orden
    DO columna=1,orden
        amp(fila,columna)=a(fila,columna)
    END DO
    amp(fila,orden+1)=b(fila)
END DO
END SUBROUTINE IngresaMatrizAmpliada

SUBROUTINE GaussJordan(amp,x)
REAL(8), DIMENSION(orden,orden+1) :: amp
REAL(8), DIMENSION(orden) :: x
REAL(8) aux
INTEGER fila,columna,operar
DO fila=1, orden
    CALL PivoteoParcial(amp,fila)
    DO columna=fila+1, orden+1
        amp(fila,columna)=amp(fila,columna)/amp(fila,fila)
    END DO
    amp(fila,fila)=1.0
    DO operar=fila+1, orden
        aux=amp(operar,fila)
        DO columna=fila+1, orden+1
            amp(operar,columna)=amp(operar,columna)-(amp(fila,columna)*aux)
        END DO
        amp(operar,fila)=0.0
    END DO
END DO
DO columna=orden+1,1,-1
    DO fila=columna-2,1,-1
        amp(fila,orden+1)=amp(fila,orden+1)-(amp(fila,columna-1)*amp(columna-1,orden+1))
    END DO
    DO fila=columna-2,1,-1
        amp(fila,columna-1)=0
    END DO
END DO
DO operar=1,orden
    x(operar)=amp(operar,orden+1)
END DO
END SUBROUTINE GaussJordan


SUBROUTINE Resuelve(amp,x)
REAL(8), DIMENSION(orden,orden+1) :: amp
REAL(8), DIMENSION(orden) :: x
REAL(8) suma
INTEGER fila,columna
x=0
x(orden)=amp(orden,orden+1)
DO fila=orden-1,1,-1
    suma=0.0
    DO columna=fila+1,orden
        suma=suma+amp(fila,columna)*x(columna)
    END DO
    x(fila)=amp(fila,orden+1)-suma
END DO
END SUBROUTINE Resuelve

SUBROUTINE PivoteoParcial(amp,fila)
REAL(8), DIMENSION(orden,orden+1) :: amp
REAL(8) maximo, auxiliar
INTEGER fila,nuevafila,h
maximo=0
nuevafila=fila
DO h=fila, orden+1-fila
    IF (ABS(amp(h,fila))>maximo) THEN
        maximo=ABS(amp(h,fila))
        nuevafila=h
    END IF
END DO
Write (*,*) 'En la columna ',fila,' cambio la fila ',fila,' por la ',nuevafila
DO h=fila,orden+1
   auxiliar=amp(fila,h)
   amp(fila,h)=amp(nuevafila,h)
   amp(nuevafila,h)=auxiliar
END DO
END SUBROUTINE PivoteoParcial

SUBROUTINE ImprimeSolucion(x)
REAL(8), DIMENSION(orden) :: x
INTEGER i
WRITE(*,*)'La solucion es:'
DO i=1,orden
    WRITE(*,'(A1,I2,A1,F10.4)')'X',i,'=',x(i)  
END DO
END SUBROUTINE ImprimeSolucion
end program




