PROGRAM SistemasEcuacionesNoLineales


IMPLICIT NONE

!Variables
!#################################
INTEGER, PARAMETER :: cant_ec = 2
!#################################
REAL(8) V_inic(cant_ec), tol
INTEGER opcion, max_iter
REAL(8), PARAMETER :: pi = 3.14159265358979

    !Programa Principal
    
    !####################
    V_inic = 0.
    tol = 0.00001
    max_iter = 500
    !####################
    
    !WRITE(*,*) 'Ingrese el vector inicial V (semilla inicial).'
    !READ(*,*) V_inic
    !WRITE(*,'(A)', ADVANCE='NO') 'Ingrese la tolerancia máxima: '
    !READ(*,*) tol
    !WRITE(*,'(A)', ADVANCE='NO') 'Ingrese la cantidad máxima de iteraciones: '
    !READ(*,*) max_iter
    opcion = 1 !Para que entre al ciclo
    !CALL SYSTEM("clear") !Limpiamos el buffer de cualquier caracter o número que haya quedado
    DO WHILE (opcion /= 0)
        WRITE(*,*) 'Ingrese el método por el cual desea encontrar la raíz de la función.'
        WRITE(*,*) '1. Punto Fijo Sistemático.'
        WRITE(*,*) '2. Newton.'
        WRITE(*,*) '3. Newton Modificado o Quasi-Newton.'
        WRITE(*,*) '0. Finalizar.'
        WRITE(*,*)
        WRITE(*,'(A)', ADVANCE='NO') 'Opcion: '
        READ(*,*) opcion
        !CALL SYSTEM("clear")
        
        SELECT CASE (opcion)
            CASE(1)
                CALL PuntoFijoSistematico (V_inic, cant_ec, tol, max_iter)
            CASE(2)
                CALL NewtonSist (V_inic, cant_ec, tol, max_iter)
            CASE(3)
                CALL NewtonSistModificado (V_inic, cant_ec, tol, max_iter)
        END SELECT
    END DO

CONTAINS

FUNCTION m_jacob(V, cant_ec)
!Esta función calcula la matriz Jacobiana evaluada en V
!V es un vector de n variables
!Variables
REAL(8) V(cant_ec), m_jacob(cant_ec, cant_ec)
INTEGER cant_ec

!Cuerpo
m_jacob(1,1) = 1.0-exp(v(1))
m_jacob(1,2) = 1.0 /cos((v(2)))**2
m_jacob(2,1) = 2.*V(1)
m_jacob(2,2) = 2.*V(2)


END FUNCTION m_jacob

FUNCTION v_func(V, cant_ec)

!Varibles
REAL(8) V(cant_ec), v_func(cant_ec)
INTEGER cant_ec

!Cuerpo
v_func(1) = tan (v(2))+v(1)-exp(v(1))
v_func(2) = v(1)**2+v(2)**2-1

END FUNCTION v_func

FUNCTION v_deriv(V, cant_ec)

!Varibles
REAL(8) V(cant_ec), v_deriv(cant_ec)
INTEGER cant_ec

!Cuerpo
v_deriv(1) = 1.-exp(v(1))
v_deriv(2) = 2.*v(2)

END FUNCTION v_deriv

SUBROUTINE PuntoFijoSistematico(V_inic, cant_ec, tol, max_iter)

!Variables
REAL(8) V_inic(cant_ec), V(cant_ec), DV(cant_ec), J(cant_ec, cant_ec), tol, error
INTEGER cant_ec, iter, max_iter, pivote(cant_ec), info

!Cuerpo
iter = 0
error = 2. * tol
V = V_inic
OPEN (UNIT=2, FILE='PuntoFijoSistematico.txt', STATUS='REPLACE')
WRITE(2,*) 'Iteración    Vector                                             Error'
WRITE(2, '(I6, 4F17.11)') iter, V, error
J = m_jacob(V, cant_ec) !Calcula la matriz Jacobiana
CALL DGETRF(cant_ec, cant_ec, J, cant_ec, pivote, info) !Transforma la matriz Jacobiana en una matriz LU
CALL DGETRI(cant_ec, J, cant_ec, pivote, DV, cant_ec, info) !Calcula la inversa de la matriz Jacobiana
DO WHILE((error > tol) .AND. (iter < max_iter))
    DV = v_func(V, cant_ec) !Evalúa las funciones en el punto actual
    V = V - matmul(J, DV) !Calcula los nuevos valores
    error = maxval(abs(DV)) !Calcula el error
    iter = iter + 1
    WRITE(2, '(I6, 4F17.11)') iter, V, error
END DO
WRITE(*,*) 'La solución del sistema de ecuaciones no lineales es:'
WRITE(*,'(A, F12.8)') 'x = ', V(1)
WRITE(*,'(A, F12.8)') 'y = ', V(2)
IF (cant_ec == 3) THEN
    WRITE(*,'(A, F12.8)') 'z = ', V(3)
END IF
WRITE(*,'(A, I4)') 'La cantidad de iteraciones realizadas fue ', iter
CLOSE(2)

END SUBROUTINE PuntoFijoSistematico

SUBROUTINE NewtonSist(V_inic, cant_ec, tol, max_iter)

!Variables
REAL(8) V_inic(cant_ec), V(cant_ec), DV(cant_ec), J(cant_ec, cant_ec)
REAL(8) tol, error
INTEGER cant_ec, iter, max_iter, pivote(cant_ec), info

!Cuerpo
iter = 0
error = 2. * tol
V = V_inic
OPEN (UNIT=2, FILE='NewtonSistemas.txt', STATUS='REPLACE')
WRITE(2,*) 'Iteración    Vector                                             Error'
WRITE(2, '(I6, 4F17.11)') iter, V, error
DO WHILE((error > tol) .AND. (iter < max_iter))
    J = m_jacob(V, cant_ec) !Calcula la matriz Jacobiana
    DV = v_func(V, cant_ec) !Evalúa las funciones en el punto actual
    CALL DGESV(cant_ec, 1, J, cant_ec, pivote, DV, cant_ec, info) !Calcula el nuevo incremento DV
    V = V - DV !Calcula los nuevos valores
    error = maxval(abs(DV)) !Calcula el error
    iter = iter + 1
    WRITE(2, '(I6, 4F17.11)') iter, V, error
END DO
WRITE(*,*) 'La solución del sistema de ecuaciones no lineales es:'
WRITE(*,'(A, F12.8)') 'x = ', V(1)
WRITE(*,'(A, F12.8)') 'y = ', V(2)
IF (cant_ec == 3) THEN
    WRITE(*,'(A, F12.8)') 'z = ', V(3)
END IF
WRITE(*,'(A, I4)') 'La cantidad de iteraciones realizadas fue ', iter
CLOSE(2)

END SUBROUTINE NewtonSist

SUBROUTINE NewtonSistModificado(V_inic, cant_ec, tol, max_iter)

!Variables
REAL(8) V_inic(cant_ec), V(cant_ec), DV(cant_ec)
REAL(8) tol, error
INTEGER cant_ec, iter, max_iter

!Cuerpo
iter = 0
error = 2. * tol
V = V_inic
OPEN (UNIT=2, FILE='NewtonSistemasModif.txt', STATUS='REPLACE')
WRITE(2,*) 'Iteración    Vector                                             Error'
WRITE(2, '(I6, 4F17.11)') iter, V, error
DO WHILE((error > tol) .AND. (iter < max_iter))
    DV = v_func(v, cant_ec) / v_deriv(V, cant_ec) !Calcula los incrementos
    V = V - DV !Calcula los nuevos valores
    error = maxval(abs(DV)) !Calcula el error
    iter = iter + 1
    WRITE(2, '(I6, 4F17.11)') iter, V, error
END DO
WRITE(*,*) 'La solución del sistema de ecuaciones no lineales es:'
WRITE(*,'(A, F12.8)') 'x = ', V(1)
WRITE(*,'(A, F12.8)') 'y = ', V(2)
IF (cant_ec == 3) THEN
    WRITE(*,'(A, F12.8)') 'z = ', V(3)
END IF
WRITE(*,'(A, I4)') 'La cantidad de iteraciones realizadas fue ', iter
CLOSE(2)

END SUBROUTINE NewtonSistModificado



END PROGRAM




