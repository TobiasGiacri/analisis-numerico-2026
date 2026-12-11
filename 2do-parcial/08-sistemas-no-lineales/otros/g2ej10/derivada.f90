MODULE Derivada

IMPLICIT NONE

!Cantidad de Ecuaciones, CONSTANTE GLOBAL

!"$$%&$%/(&/(/$&$%&
INTEGER, PARAMETER :: CantEc = 2   !Debemos cambiar la CantEc
!%$&/(%&/·&$"$%%"%%$·%·%$%
CONTAINS

FUNCTION vprima(v)
!Definición del Sistema de Ecuaciones Diferenciales
!Variables
REAL(8), DIMENSION(0:CantEc) :: v, vprima

!Cuerpo
vprima(0) = 1.0 !Le asignamos la derivada de x, la cual es siempre 1 (REAL)
!Forma de la Ecuacion Diferencial AQUI
!Recordar que x=v(0), y=v(1)
vprima(1) = -0.5 * v(1)
vprima(2) = 4.0 - 0.1 * v(1) - 0.3 * v(2)

END FUNCTION

END MODULE
