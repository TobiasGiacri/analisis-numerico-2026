Program RUNGEKUTTA4
IMPLICIT NONE
Integer, parameter :: cant_ec = 3

OPEN (UNIT=2, FILE='puntos.dat', STATUS='REPLACE') ! abre el archivo de puntos

CALL HACERUNGE ! aplica el método
CLOSE (2, STATUS='KEEP') ! cierra el archivo de puntos
!~ CALL SYSTEM ('gnuplot -persist 'GRAFICOS.p'') ! llama al gnuplot usando el script
CALL SYSTEM ('C:\gnuplot\bin\gnuplot.exe -persist GRAFICOS.p')
CONTAINS

SUBROUTINE HACERUNGE ! aplica el método de Runge-Kutta
REAL(8) :: h
REAL(8), DIMENSION (0:cant_ec) :: vecx, k1, k2, k3, k4

h = 0.01 ! valor inicial del paso
vecx(0) = 0.0 ! tiempo inicial
vecx(1) = 1.3 ! x(0)
vecx(2) = 2.4 ! y(0)
vecx(3) = 2.8 ! z(0)

WRITE(2, *) vecx, h ! escribe en archivo

DO WHILE (vecx(0) <= 40.0) ! intervalo de tiempo de 0 a 40
    h = ajustapaso(h, vecx) ! ajusta el paso de acuerdo a la tolerancia deseada
    k1 = h * vecnew(vecx) ! k1, k2, k3 y k4 son distintas estimaciones de la derivada
    k2 = h * vecnew(vecx + k1 / 2.0)
    k3 = h * vecnew(vecx + k2 / 2.0)
    k4 = h * vecnew(vecx + k3)
    vecx = vecx + (k1 + 2.0 * k2 + 2.0 * k3 + k4) / 6.0 ! calcula el siguiente paso
    
    vecx(0) = vecx(0) + h ! avanza el tiempo
    WRITE(2, *) vecx, h ! escribe en archivo
    WRITE(*, *) vecx, h ! escribe en pantalla
END DO

END SUBROUTINE

FUNCTION vecnew(vecx) ! calcula las derivadas
REAL(8), DIMENSION (0:cant_ec) :: vecx, vecnew
REAL(8) :: s, r, b

s = 10.0
r = 28.0
b = 8.0 / 3.0

vecnew(0) = -s * vecx(1) + s * vecx(2)   ! x'
vecnew(1) = -vecx(1) * vecx(3) + r * vecx(1) - vecx(2)   ! y'
vecnew(2) = vecx(1) * vecx(2) - b * vecx(3)   ! z'

END FUNCTION vecnew

FUNCTION ajustapaso(h, vecx) ! ajusta el paso
REAL(8) :: h, tol, ajustapaso
REAL(8), DIMENSION (0:cant_ec) :: vecx, k1, k2, k3, k4, vec1, vec2
LOGICAL :: ok

tol = 0.01 ! tolerancia
ok = .TRUE.
DO WHILE (ok)
    k1 = h * vecnew(vecx)
    k2 = h * vecnew(vecx + k1 / 2.0)
    k3 = h * vecnew(vecx + k2 / 2.0)
    k4 = h * vecnew(vecx + k3)
    vec1 = vecx + (k1 + 2.0 * k2 + 2.0 * k3 + k4) / 6.0

    k1 = (h / 2.0) * vecnew(vecx)
    k2 = (h / 2.0) * vecnew(vecx + k1 / 2.0)
    k3 = (h / 2.0) * vecnew(vecx + k2 / 2.0)
    k4 = (h / 2.0) * vecnew(vecx + k3)
    vec2 = vecx + (k1 + 2.0 * k2 + 2.0 * k3 + k4) / 6.0

    IF (MAXVAL(ABS(vec2 - vec1)) >= tol) THEN ! compara con la tolerancia
        h = h / 2.0
    ELSE
        ok = .FALSE.
    END IF
END DO

ajustapaso = h

END FUNCTION ajustapaso

END PROGRAM
