PROGRAM G4EJ2A

USE MetodosRaicesEcNoLin

IMPLICIT NONE

!Variables
REAL(8) a, b, x, tol
INTEGER opcion, maxiter

!Programa Principal
WRITE(*,*) 'Ingrese el limite inferior y superior del intervalo [a,b].'
READ(*,*) a, b
WRITE(*,'(A)', ADVANCE='NO') 'Ingrese la tolerancia máxima: '
READ(*,*) tol
WRITE(*,'(A)', ADVANCE='NO') 'Ingrese la semilla inicial x: '
READ(*,*) x
WRITE(*,'(A)', ADVANCE='NO') 'Ingrese la cantidad máxima de iteraciones: '
READ(*,*) maxiter
opcion=1
!CALL SYSTEM("clear") !Limpiamos el buffer de cualquier caracter o número que haya quedado
DO WHILE (opcion /= 0)
    WRITE(*,*) 'Ingrese el método por el cual desea encontrar la raíz de la función.'
    WRITE(*,*) '1. Bisección.'
    WRITE(*,*) '2. Punto Fijo.'
    WRITE(*,*) '3. Punto Fijo Sistemático.'
    WRITE(*,*) '4. Newton.'
    WRITE(*,*) '0. Finalizar.'
    WRITE(*,*)
    WRITE(*,'(A)', ADVANCE='NO') 'Opcion: '
    READ(*,*) opcion
    !CALL SYSTEM("clear")
    
    SELECT CASE (opcion)
        CASE(1)
            CALL Biseccion (a, b, tol)
        CASE(2)
            CALL PuntoFijo (x, tol, maxiter)
        CASE(3)
            CALL PuntoFijoSistematico (x, a, b, tol, maxiter)
        CASE(4)
            CALL Newton (x, tol, maxiter)
    END SELECT
END DO

CONTAINS

END PROGRAM

