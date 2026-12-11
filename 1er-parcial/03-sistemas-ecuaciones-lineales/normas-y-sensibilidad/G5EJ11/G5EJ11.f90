PROGRAM G5EJ11

IMPLICIT NONE

!Variables
!######################################################################
INTEGER, PARAMETER :: N = 7
!######################################################################
REAL(8), DIMENSION(0:N+1) :: u, u_ant
REAL(8), PARAMETER :: pi = 3.14159265359
REAL(8) deltaX, deltaT, vel_inicial, x
INTEGER i, max_iter

!Propiedades de la sustancia estudiada (Urea)
REAL(8), PARAMETER :: Constante = 4. ! Constante = T.g/w donde T es la tensión aplicada, g es la gravedad y w es el peso.

!Programa Principal

deltaX = 6.0
deltaT = deltaX / sqrt(Constante) !deltaT estará en función de deltaX, esta fórmula sirve para esta E.D (Ecuación de la Cuerda Unidimensional).
WRITE(*,'(A, F8.5)') 'Δx = ', deltaX
WRITE(*,'(A, F8.5)') 'Δt = ', deltaT

!Corte del ciclo
max_iter = 35

!Condiciones de Frontera
u(0) = 0.  !En los extremos hay dos nodos, estos puntos están fijos.
u_ant(0) = 0.
u(N+1) = 0.
u_ant(N+1) = 0.

!Condiciones Iniciales
x = deltaX
DO i=1, N
    u_ant(i) = x * (x - 48.) / 48**2
    x = x + deltaX
END DO

!Condiciones Iniciales Particulares
u_ant(2) = 2.
u_ant(5) = -1.
vel_inicial = 0.

CALL Hiperbolica(N, u, u_ant, vel_inicial, deltaX, deltaT, max_iter)
WRITE(*,*) 'El archivo se generó correctamente.'

CONTAINS

SUBROUTINE Hiperbolica(N, u, u_ant, vel_inicial, deltaX, deltaT, max_iter)

!Variables
REAL(8), DIMENSION(0:N+1) :: u, u_ant, u_antx2
REAL(8) deltaX, deltaT, vel_inicial, x, t
INTEGER N, i, j, iter, max_iter

!Cuerpo
!######################################################################
x = 0.
t = 0.
!######################################################################
OPEN (UNIT=2, FILE='PosicionesCuerda.txt')
WRITE(2,*)  'Iteraciones  Tiempo                       Valores de Posición' 
WRITE(2,*)
WRITE(2,'(A)', ADVANCE='NO') '    Iter        t       '
DO i=0, N+1
    WRITE(2,'(A, F5.2, A)', ADVANCE='NO') 'x=', x ,'  '
    x = x + deltaX
END DO
WRITE(2,*) '(cm)'
WRITE(2,*) !Bajamos en la línea del archivo
iter = 0
WRITE(2,'(I6, F15.6)', ADVANCE='NO') iter, t
!Grabamos las condiciones iniciales en el archivo
DO j=0, N+1
    WRITE(2,'(F9.4)', ADVANCE='NO') u_ant(j)
END DO
WRITE(2,*)
t = t + deltaT
iter = 1
!Primera iteración
WRITE(2,'(I6, F15.6)', ADVANCE='NO') iter, t
DO i=1, N
    u(i) = 0.5 * (u_ant(i-1) + u_ant(i+1)) + vel_inicial * deltaT
END DO
DO j=0, N+1 
        WRITE(2,'(F9.4)', ADVANCE='NO') u(j)
    END DO
WRITE(2,*)
t = t + deltaT
u_antx2 = u_ant !Actualizamos los vectores
u_ant = u
iter = 2
!Resto de iteraciones
DO WHILE (iter <= max_iter)
    DO i=1, N !Recorremos todo el vector
        u(i) = u_ant(i+1) + u_ant(i-1) - u_antx2(i)
    END DO
    WRITE(2,'(I6, F15.6)', ADVANCE='NO') iter, t
    DO j=0, N+1 
        WRITE(2,'(F9.4)', ADVANCE='NO') u(j)
    END DO
    WRITE(2,*)
    u_antx2 = u_ant !Actualizamos los vectores
    u_ant = u
    t = t + deltaT
    iter = iter + 1
END DO
CLOSE(2)

END SUBROUTINE Hiperbolica

END PROGRAM

