PROGRAM G5EJ9

IMPLICIT NONE

!Variables
!######################################################################
INTEGER, PARAMETER :: N = 19
!######################################################################
REAL(8), DIMENSION(0:N+1) :: u, u_ant
REAL(8), PARAMETER :: pi = 3.14159265359
REAL(8) deltaX, deltaT, x, r
INTEGER i, max_iter, opcion

!Propiedades de la sustancia estudiada (Urea)
REAL(8), PARAMETER :: D = 0.017 ! D = difusividad

!Programa Principal

deltaX = 1.0

!###############################CAMBIAR SEGUN EL PROBLEMA#######################################
!Método Explícito
!r = 0.5 
!Método de Crank-Nicolson
r = 1.

deltaT = (r * deltaX **2) / D !deltaT estará en función de deltaX, esta fórmula sirve para esta E.D.(ecuación de difusión)
WRITE(*,'(A, F8.5)') 'Δx = ', deltaX
WRITE(*,'(A, F8.5)') 'Δt = ', deltaT

!Corte del ciclo
max_iter = 11 !Debemos llegar hasta los 10 minutos = 600 segundos

!Condiciones de Frontera
u(0) = 2.
u_ant(0) = 2.
u(N+1) = 0. !Reactivo que hace desaparecer la urea instantáneamente
u_ant(N+1) = 0.

!Condiciones Iniciales
x = deltaX
DO i=1, N
    u_ant(i) = 0.02
    x = x + deltaX
END DO

!Menu
opcion = 1
DO WHILE (opcion /= 0)
    WRITE(*,*) 'Ingrese el método por el cual desea resolver la EDPP.'
    WRITE(*,*) '1. Método Explícito.'
    WRITE(*,*) '2. Crank-Nicolson.'
    WRITE(*,*) '0. Finalizar.'
    WRITE(*,*)
    WRITE(*,'(A)', ADVANCE='NO') 'Opcion: '
    READ(*,*) opcion    
    SELECT CASE (opcion)
        CASE(1)
            CALL MetodoExplicito(N, r, u, u_ant, deltaX, deltaT, max_iter)
        CASE(2)
            CALL Crank_Nicolson(N, r, u_ant, deltaX, deltaT, max_iter)
    END SELECT
END DO

CONTAINS

SUBROUTINE MetodoExplicito(N, r, u, u_ant, deltaX, deltaT, max_iter)

!Variables
REAL(8), DIMENSION(0:N+1) :: u, u_ant
REAL(8) deltaX, deltaT, x, t, r
INTEGER N, i, j, iter, max_iter

!Cuerpo
!######################################################################
x = 0.
t = 0.
!######################################################################
OPEN (UNIT=2, FILE='Concentraciones-MetExp.txt')
WRITE(2,*) '  Tiempo             Valores de Concentración calculados en'
WRITE(2,*)
WRITE(2,'(A)', ADVANCE='NO') '     t       '
DO i=0, N+1
    WRITE(2,'(A, F5.2, A)', ADVANCE='NO') 'x=', x ,'  '
    x = x + deltaX
END DO
WRITE(2,'(A)') '(cm)'
WRITE(2,*) !Bajamos en la línea del archivo
WRITE(2,'(F8.3, A)', ADVANCE='NO') t, '  '
!Grabamos las condiciones iniciales en el archivo
DO j=0, N+1
    WRITE(2,'(F9.4)', ADVANCE='NO') u_ant(j)
END DO
WRITE(2,*)
t = t + deltaT
iter = 1
DO WHILE (iter <= max_iter)
    DO i=1, N !Recorremos todo el vector
        u(i) = r * (u_ant(i-1) + u_ant(i+1)) + (1. - 2. * r) * u_ant(i)
    END DO
    WRITE(2,'(F8.3, A)', ADVANCE='NO') t, '  '
    DO j=0, N+1 
        WRITE(2,'(F9.4)', ADVANCE='NO') u(j)
    END DO
    WRITE(2,*)
    u_ant = u
    t = t + deltaT
    iter = iter + 1
END DO
CLOSE(2)

END SUBROUTINE MetodoExplicito

SUBROUTINE Thomas(d, u, l, X, B)

!Variables
REAL(8), DIMENSION(:) :: d, u, l, X, B
INTEGER N, i

!Cuerpo
N = SIZE(d)
!Etapa de Triangulación
DO i=1, N-2
    u(i) = u(i) / d(i)
    B(i) = B(i) / d(i)
    d(i) = 1.
    d(i+1) = d(i+1) - l(i) * u(i)
    B(i+1) = B(i+1) - l(i) * B(i)
END DO
i = N-1
u(i) = u(i) / d(i)
B(i) = B(i) / d(i)
d(i) = 1.
d(i+1) = d(i+1) - l(i) * u(i)
B(i+1) = B(i+1) - l(i) * B(i)

!Sustitución Regresiva
X(N) = B(N) / d(N)
DO i=N-1, 1, -1
    X(i) = B(i) - u(i) * X(i+1)
END DO

END SUBROUTINE Thomas   

SUBROUTINE Crank_Nicolson(N, r, u_ant, deltaX, deltaT, max_iter)

!Variables
REAL(8), DIMENSION(0:N+1) :: u_ant
REAL(8), ALLOCATABLE :: diag(:), upper(:), lower(:), VecSol(:), B(:)
REAL(8) deltaX, deltaT, x, t, r
INTEGER N, i, j, iter, max_iter

!Cuerpo
!######################################################################
x = 0.
t = 0.
!######################################################################
ALLOCATE(diag(N), upper(N), lower(N), VecSol(N), B(N))
OPEN (UNIT=2, FILE='Concentraciones-Crank-Nicolson.txt')
WRITE(2,*) '  Tiempo             Valores de Concentración calculados en'
WRITE(2,*)
WRITE(2,'(A)', ADVANCE='NO') '     t       '
DO i=0, N+1
    WRITE(2,'(A, F5.2, A)', ADVANCE='NO') 'x=', x ,'  '
    x = x + deltaX
END DO
WRITE(2,'(A)') '(cm)'
WRITE(2,*) !Bajamos en la línea del archivo
WRITE(2,'(F8.3, A)', ADVANCE='NO') t, '  '
!Grabamos las condiciones iniciales en el archivo
DO j=0, N+1
    WRITE(2,'(F9.4)', ADVANCE='NO') u_ant(j)
END DO
WRITE(2,*)
t = t + deltaT
B = 0.
iter = 1
DO WHILE (iter <= max_iter)
    
    !Llenamos las 3 diagonales de la matriz tridiagonal
    diag = 2. + 2. * r
    upper = -r
    upper(N) = 0.
    lower = -r
    lower(1) = 0.
    
    !Llenamos el vector de términos independientes.
    B(1) = u_ant(0) + (2. - 2. * r) * u_ant(1) + u_ant(2) + u_ant(0)
    B(N) = u_ant(N-1) + (2. - 2. * r) * u_ant(N) + u_ant(N+1) + u_ant(N+1)
    DO i=2, N-1
        B(i) = u_ant(i-1) + (2. - 2. * r) * u_ant(i) + u_ant(i+1) !Acá no hay peligro de caerme ya que los vectores van de (0,N+1) 
    END DO

    CALL Thomas(diag, upper, lower, VecSol, B) !El vector X va con cualquier cosa, no importa. El método no trabaja con una solución inicial.
    
    DO i=1, N
        u_ant(i) = VecSol(i)
    END DO
    WRITE(2,'(F8.3, A)', ADVANCE='NO') t, '  '
    DO j=0, N+1
        WRITE(2,'(F9.4)', ADVANCE='NO') u_ant(j)
    END DO
    WRITE(2,*)
    t = t + deltaT
    iter = iter + 1
END DO
CLOSE(2)

END SUBROUTINE Crank_Nicolson

END PROGRAM


