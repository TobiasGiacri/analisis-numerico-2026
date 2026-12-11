!modulo derivada

MODULE Derivada

IMPLICIT NONE

!Cantidad de Ecuaciones, CONSTANTE GLOBAL
INTEGER, PARAMETER :: CantEc = 1

CONTAINS

FUNCTION vprima(v)
!Definición de la Ecuacion Diferencial
!Variables
REAL(8), DIMENSION(0:CantEc) :: v, vprima

!Cuerpo
vprima(0) = 1.0 !Le asignamos la derivada de x, la cual es siempre 1 (REAL)
!Forma de la Ecuacion Diferencial AQUI
!Recordar que x=v(0), y=v(1)
vprima(1) = -v(1) / (1.0 + v(0)*v(0))

END FUNCTION

END MODULE
