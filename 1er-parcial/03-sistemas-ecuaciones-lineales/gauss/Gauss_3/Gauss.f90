PROGRAM metodos_directos
    IMPLICIT NONE
!----DECLARACION DE VARIABLES----------------------------------------------------
INTEGER, PARAMETER :: orden=5!ORDEN DE LA MATRIZ 

REAL(8), DIMENSION(orden,orden+1) :: amp
REAL(8), DIMENSION(orden,orden) :: A, B
REAL(8), DIMENSION(orden) :: x

!----SECCION EJECUTABLE-----------------------------------------------------------
CALL IngresaMatrizAmpliada(A,amp,B)

!--ACA SELECCIONO EL METODO-------------------------------------------------------
CALL Gauss(amp,x)
Call ImprimeSolucion(x)
CALL VerificarSolucion(A,x,B)

CONTAINS
! RESUELVO PONIENDO LA A Y LA B TAL CUAL ESTAN EN EL EJERCICIO, solo lo resuelve!!
SUBROUTINE IngresaMatrizAmpliada(A,amp,B)
REAL(8), DIMENSION(orden,orden+1) :: amp
REAL(8), DIMENSION(orden,orden) :: A
REAL(8), DIMENSION(orden) :: B
INTEGER fila,columna
!MATRIZ a
A(1,1)=0. ;  A(1,2)=-5. ;  A(1,3)=0.   ;  A(1,4)=-4.  ;  A(1,5)=3.
A(2,1)=5. ;  A(2,2)=-2. ;  A(2,3)=0.   ;  A(2,4)=1.   ;  A(2,5)=2.
A(3,1)=0. ;  A(3,2)=0.  ;  A(3,3)=-5.  ;  A(3,4)=-2.  ;  A(3,5)=6.
A(4,1)=3. ;  A(4,2)=4.  ;  A(4,3)=-5.  ;  A(4,4)=-1.  ;  A(4,5)=1.
A(5,1)=3. ;  A(5,2)=0.  ;  A(5,3)=0.   ;  A(5,4)=-4.  ;  A(5,5)=-1. 

!A(6,1)=0.;  A(6,2)=-1. ;  A(6,3)=0.   ;  A(6,4)=-1.   ;  A(6,5)=4. ;   A(6,6)=-1.
!A(5,1)=0.;  A(5,2)=-1. ;  A(5,3)=0.   ;  A(5,4)=-1.   ;  A(5,5)=0. ;   A(5,6)=-1.
!A(6,1)=0.;  A(6,2)=-1. ;  A(6,3)=0.   ;  A(6,4)=-1.   ;  A(6,5)=4. ;   A(6,6)=-1..

!TERMINOS INDEPENDIENTES
B(1)=-12.  
B(2)=-14. 
B(3)=-25.  
B(4)=-11.  
B(5)=3.

DO fila=1,orden
    DO columna=1,orden
        amp(fila,columna)=A(fila,columna)
    END DO
    amp(fila,orden+1)=B(fila)
END DO
END SUBROUTINE IngresaMatrizAmpliada

SUBROUTINE Gauss(amp,x)
REAL(8), DIMENSION(orden,orden+1) :: amp
REAL(8), DIMENSION(orden) :: x
REAL(8) aux
INTEGER fila,columna,operar
DO fila=1, orden
    CALL PivoteoParcial(amp,fila)   ! Si no quiero con pivoteo parcial lo saco
    DO columna=fila+1, orden+1
        amp(fila,columna)=amp(fila,columna)/amp(fila,fila)
    END DO
    amp(fila,fila)=1.0
    DO operar=fila+1, orden
        aux=amp(operar,fila)
        DO columna=fila+1, orden+1
            amp(operar,columna)=amp(operar,columna)-(amp(fila,columna)*aux)
        END DO
        amp(operar,fila)=0
    END DO
END DO
CALL Resuelve(amp,x)
END SUBROUTINE Gauss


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

SUBROUTINE PivoteoParcial(amp,fila) ! INTERCAMBIO FILas, no altera para nada el sistema.
REAL(8), DIMENSION(orden,orden+1) :: amp
REAL(8) maximo, auxiliar
INTEGER fila,nuevafila,h
maximo=0
nuevafila=fila
DO h=fila, orden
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
CALL ImprimeMatriz(amp)
   
END SUBROUTINE PivoteoParcial

SUBROUTINE ImprimeMatriz(amp)
REAL(8), DIMENSION(orden,orden+1) :: amp

WRITE(*,'(F10.4,6X)',advance='NO') amp(1,1)
WRITE(*,'(F10.4,6X)',advance='no') amp(1,2)
WRITE(*,'(F10.4,6X)',advance='no') amp(1,3)
WRITE(*,'(F10.4,6X)',advance='no') amp(1,4)
WRITE(*,'(F10.4,6X)',advance='no') amp(1,5)
WRITE(*,'(F10.4,6X)') amp(1,6)

WRITE(*,'(F10.4,6X)',advance='no') amp(2,1)
WRITE(*,'(F10.4,6X)',advance='no') amp(2,2)
WRITE(*,'(F10.4,6X)',advance='no') amp(2,3)
WRITE(*,'(F10.4,6X)',advance='no') amp(2,4)
WRITE(*,'(F10.4,6X)',advance='no') amp(2,5)
WRITE(*,'(F10.4,6X)') amp(2,6)

WRITE(*,'(F10.4,6X)',advance='no') amp(3,1)
WRITE(*,'(F10.4,6X)',advance='no') amp(3,2)
WRITE(*,'(F10.4,6X)',advance='no') amp(3,3)
WRITE(*,'(F10.4,6X)',advance='no') amp(3,4)
WRITE(*,'(F10.4,6X)',advance='no') amp(3,5)
WRITE(*,'(F10.4,2X)') amp(3,6)

WRITE(*,'(F10.4,6X)',advance='no') amp(4,1)
WRITE(*,'(F10.4,6X)',advance='no') amp(4,2)
WRITE(*,'(F10.4,6X)',advance='no') amp(4,3)
WRITE(*,'(F10.4,6X)',advance='no') amp(4,4)
WRITE(*,'(F10.4,6X)',advance='no') amp(4,5)
WRITE(*,'(F10.4,2X)') amp(4,6)

WRITE(*,'(F10.4,6X)',advance='no') amp(5,1)
WRITE(*,'(F10.4,6X)',advance='no') amp(5,2)
WRITE(*,'(F10.4,6X)',advance='no') amp(5,3)
WRITE(*,'(F10.4,6X)',advance='no') amp(5,4)
WRITE(*,'(F10.4,6X)',advance='no') amp(5,5)
WRITE(*,'(F10.4,2X)') amp(5,6)

END SUBROUTINE ImprimeMatriz

SUBROUTINE ImprimeSolucion(x)
REAL(8), DIMENSION(orden) :: x
INTEGER i
WRITE(*,*)'La solucion es:'
DO i=1,orden
    WRITE(*,'(A1,I2,A1,F10.6)')'X',i,'=',x(i)  
END DO
END SUBROUTINE ImprimeSolucion

SUBROUTINE VerificarSolucion(a,x,b)
REAL(8), DIMENSION(orden,orden) :: a
REAL(8), DIMENSION(orden) :: b,x,r
INTEGER i
WRITE(*,'(A40/)')'El residuo para la solucion obtenida es:' 
r=(MATMUL(a,x))-b  
DO i=1,orden
    WRITE(*,*)'r',i,'=',r(i)
END DO
END SUBROUTINE VerificarSolucion

end program

!El método lleva al sitema Ax=b a un sistema equivalente triangular superior Tx=c haciendo operanciones entre filas,
!luego se aplica una sustitución regresiva. En el algoritmo de eliminación guassiana los elementos de la diagonal 
!son importantes porque didivden las filas, se llaman pivotes.
!hago pivoteo si tengo numeros pequeños en la diagonal prinicial ya que dividir por estos hace que se amplie el error
!tactica de pivoteo: se busca que los elementos de mayor valor abs se encuentren en los pivotes, 
!para evitar la emplificacion de los errores producidos por trabajar con aritmetica finita

!CON PIVOTEO MEASEGURO QUE CONVERGA EL SISTEMA

!Métodos directos: encuentra la solución única de un sistema de ecuaciones lineal exactamente en un número finito de pasos. 
!Llevan el sistema Ax=b a sistemas equivalentes (que tienen la misma solución) más fáciles de resovler.
