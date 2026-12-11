MODULE Derivada
IMPLICIT NONE
!Cantidad de Ecuaciones, CONSTANTE GLOBAL
INTEGER, PARAMETER :: CantEc = 2

CONTAINS

FUNCTION vprima(v)
!Definición del Sistema de Ecuaciones Diferenciales
!Variables
REAL(8), DIMENSION(0:CantEc) :: v, vprima
REAL(8), PARAMETER :: a = 0.12, b = 0.02, c = 0.35, d = 0.011

!Cuerpo
vprima(0) = 1.0 !Le asignamos la derivada de x, la cual es siempre 1 (REAL)
!Forma de la Ecuacion Diferencial AQUI
!Recordar que x=v(0), y=v(1)
vprima(1) = a*v(1) -b*v(1)*v(2)
vprima(2) = -c*v(2) +d*v(1)*v(2)


END FUNCTION vprima

END MODULE Derivada

