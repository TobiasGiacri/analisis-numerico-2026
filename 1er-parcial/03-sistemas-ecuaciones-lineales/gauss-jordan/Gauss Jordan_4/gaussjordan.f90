!########### MODIFICACION DEL PROGRAMA ###########
!	-Cambiar el orden de la matriz
!	-Ingresar la matriz y los terminos independientes 

PROGRAM metodos_directos
    IMPLICIT NONE
!----DECLARACION DE VARIABLES----------------------------------------------------
INTEGER, PARAMETER :: orden=5!ORDEN DE LA MATRIZ 

REAL(8), DIMENSION(orden,orden+1) :: amp
REAL(8), DIMENSION(orden,orden) :: a, b
REAL(8), DIMENSION(orden) :: x

!----SECCION EJECUTABLE-----------------------------------------------------------
CALL IngresaMatrisAmpliada(a,amp,b)


!--ACA SELECCIONO EL METODO-------------------------------------------------------
CALL GaussJordan(amp,x)
Call ImprimeSolucion(x)

CONTAINS

SUBROUTINE IngresaMatrisAmpliada(a,amp,b)
REAL(8), DIMENSION(orden,orden+1) :: amp
REAL(8), DIMENSION(orden,orden) :: a
REAL(8), DIMENSION(orden) :: b
INTEGER fila,columna
!MATRIZ a
A(1,1)=4 ;  A(1,2)=-2. ;  A(1,3)=0  ;  A(1,4)=1   ;  A(1,5)=2
A(2,1)=0 ;  A(2,2)=-4;  A(2,3)=0   ;  A(2,4)=-5   ; A(2,5)=3
A(3,1)=3 ;  A(3,2)=0;  A(3,3)=-6   ;  A(3,4)=-1   ; A(2,5)=1
A(4,1)=4 ;  A(4,2)=0;  A(4,3)=0   ;  A(4,4)=-4  ;  A(4,5)=-1
A(5,1)=0 ;  A(5,2)=0;  A(5,3)=-6   ;  A(5,4)=-2  ;  A(5,5)=6
!##TERMINOS INDEPENDIENTES##
b(1)=5
b(2)=3
b(3)=-37
b(4)=14
b(5)=-52
!b(6)=6.

DO fila=1,orden
    DO columna=1,orden
        amp(fila,columna)=a(fila,columna)
    END DO
    amp(fila,orden+1)=b(fila)
END DO
END SUBROUTINE IngresaMatrisAmpliada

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




!Este algoritmo lleva al sistema Ax=b a un sistema equivalente diagonal
!Ix=c   donde i es la matriz identidad, por ende x=c.
!Gauss hace lo mismo pero lleva el sistema de Ax=c a Dx=c donde D es la matriz triangular   superior , ose los numero 
!abajo de la diagonal son 0 

!El metodo hace operaciones entre filas de forma tal de diagonalizar la
!matriz
! Para transformar la matriz A en la matriz identidad falta transformar
!en cero los elementos que quedan sobre la diagonal.



