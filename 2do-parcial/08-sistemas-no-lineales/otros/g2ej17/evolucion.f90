MODULE Evolucion

IMPLICIT NONE

!Cantidad de Ecuaciones, CONSTANTE GLOBAL
INTEGER, PARAMETER :: CantEc = 3

CONTAINS

FUNCTION vprima(v)
!Definición del Sistema de Ecuaciones Diferenciales
!Variables
REAL(8), DIMENSION(0:CantEc) :: v, vprima
REAL(8), PARAMETER :: k0= 0.5 , k1 = 0.5, k2 = 0.25, k3 = 0.25, k4 = 0.5

!Cuerpo
vprima(0) = 1.0 !Le asignamos la derivada de x, la cual es siempre 1 (REAL)
!Forma de la Ecuacion Diferencial AQUI
!Recordar que x=v(0), y=v(1)
vprima(1) = k0 *(45.- v(1)) + k1 *(v(2)-v(1))
vprima(2) = k1 *(v(1) - v(2)) + k2(35. - v(2)) + k3*(v(3) - v(2))+ 20*sin(v(1))
vprima(3)= k3*( v(2) - v(3) )+ k4*(35. - v(3)) 

END FUNCTION

END MODULE

