MODULE CircuitoElectrico

IMPLICIT NONE

!Cantidad de Ecuaciones, CONSTANTE GLOBAL

INTEGER, PARAMETER :: CantEc = 2

CONTAINS

FUNCTION vprima(v)
!Definición del Sistema de Ecuaciones Diferenciales
!Variables
REAL(8), DIMENSION(0:CantEc) :: v, vprima
REAL(8), PARAMETER :: L = 200, C = 0.001, E = 1, R = 0

!Cuerpo
vprima(0) = 1.0 !Le asignamos la derivada de x, la cual es siempre 1 (REAL)
!Forma de la Ecuacion Diferencial AQUI
!Recordar que x=v(0), y=v(1)
vprima(1) = v(2)
vprima(2) = (E - v(1) / C - v(2) * R - v(1) / C) / L

END FUNCTION

END MODULE




