PROGRAM G5EJ8
IMPLICIT NONE
!Variables
!######################################################################
INTEGER, PARAMETER :: N = 7
!######################################################################
REAL(8), DIMENSION(0:N+1) :: u, u_ant
REAL(8), PARAMETER :: pi = 3.14159265359
REAL(8) deltaX, deltaT, x, r
INTEGER i, max_iter
!Propiedades de la sustancia estudiada
REAL(8), PARAMETER :: k = 217, c = 907, rho = 2700
open(unit=3,file='Puntos.txt',status='replace')
!Programa Principal
deltaX = 0.50
deltaT=1410 !si delta t es dato
!Método Explícito
r = 0.5 !si no tengo que buscar valor de r
!r= (deltaT*k)/(c*rho*((deltaX)**2)) !si r es incognita
!deltaT = (r * c * rho * (deltaX) **2) / k !
!deltaT estará en función de deltaX, esta fórmula sirve para esta E.D.(ecuación del intercambiador de calor de flujo laminar)
WRITE(*,'(A, F28.5)') 'deltaX = ', deltaX
WRITE(*,'(A, F28.5)') 'deltaT = ', deltaT
WRITE(*,'(A, F28.5)') 'r = ', r
!Corte del ciclo
max_iter = 500
!Condiciones de Frontera

!Condiciones de borde en base a funciones
Do i=0,N        !CONDCIONES DE BORDE (verificar que no incumplan las iniciales)
   u(i+1)=250-(i*deltat)/1000   !En donde va t poner (i*deltat)
  end do
u(0) = 250.
u_ant(0) = 250.

! u(N+1) = 250
u_ant(N+1) = 250 !no toco
!Condiciones Iniciales
x = deltaX
DO i=1, N
u_ant(i) = (50*(x**2))-(200*x)+250
u_ant(i+1)= 250.
x = x + deltaX
END DO
CALL MetodoExplicito(N, r, u, u_ant, deltaX, deltaT, max_iter)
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
OPEN (UNIT=2, FILE='Temperaturas-MetExp.txt')
WRITE(2,*) ' Tiempo Distribución de Temperaturas calculadas en'
WRITE(2,*)
WRITE(2,'(A)', ADVANCE='NO') ' t '
DO i=0, N+1
WRITE(2,'(A, F5.2, A)', ADVANCE='NO') 'x=', x ,' '
x = x + deltaX
END DO
WRITE(2,*) !Bajamos en la línea del archivo
WRITE(2,'(F8.3, A)', ADVANCE='NO') t, ' '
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
WRITE(2,'(F10.3, A)', ADVANCE='NO') t, ' '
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
END PROGRAM
