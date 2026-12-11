MODULE Sistema_MRA

IMPLICIT NONE

!Cantidad de Ecuaciones, CONSTANTE GLOBAL
INTEGER, PARAMETER :: CantEc = 6

CONTAINS

FUNCTION vprima(v)
!Definición del Sistema de Ecuaciones Diferenciales
!Variables
REAL(8), DIMENSION(0:CantEc) :: v, vprima
REAL(8), PARAMETER :: K1 = 1, K2 = 1, K3 = 1, M1 = 1, M2 = 1, M3 = 1, B1 = 0.1, B2 = 0.1, F3 = -0.1 !No hay asignación múltiple en Fortran
REAL(8) F1

!Cuerpo
IF (v(0) <= 1) THEN
    F1 = 1.0
ELSE
    F1 = 0
END IF

vprima(0) = 1.0 !Le asignamos la derivada de x, la cual es siempre 1 (REAL)
!Forma de la Ecuacion Diferencial AQUI
!Recordar que x=v(0), y=v(1)
vprima(1) = v(2) !y'1
vprima(2) = (F1 + B1 * v(4) + K2 * v(3) - B1 * v(2) - K1 * v(1)) / M1 !y''1
vprima(3) = v(4) !y'2
vprima(4) = (B1 * v(2) + K1 * v(1) + K2 * v(5) - B1 * v(4) -(K1 + K2) * v(3)) / M2 !y''2
vprima(5) = v(6) !y'3
vprima(6) = (F3 + K2 * v(3) - B2 * v(6) -(K2 + K3) * v(5)) / M3 !y''3

END FUNCTION

END MODULE





