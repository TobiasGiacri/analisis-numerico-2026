!############### MODIFICAR DEL PROGRAMA ###############
!Método de Trapecios
!Dados dos puntos es posible aproximar por un polinomio interpolante de Newton de grado 1.
!Aproximando con un polinomio de 1er. Grado
!((La integral de f(x)dx de x0 a x1))= h\2*(y1+y2)
!Error= -h**3\12*f''(e1)     X0=<e1<=X1

PROGRAM TRAPECIOCOMPUESTO
IMPLICIT NONE
integer, parameter :: nt=9   !NUMERO DE TRAPECIOS
integer  n
real(8) h
real(8), ALLOCATABLE :: V(:)

print *, 'El numero de trapecios es ', nt
n=nt+1                       !nº puntos=nºtrap+1
h=0.5                        !PASO

ALLOCATE(V(n))

V(1) = 1.07 
V(2) = 3.3
V(3) = 4.5
V(4) = 1.07
V(5) = 3.3
V(6) = 4.5
V(7) = 5.53
V(8) = 5.32
V(9) = 2.5
print *, 'El valor aproximado de la integral es:'
print *, trapecios(n,h,V)

DEALLOCATE(V)


CONTAINS

FUNCTION trapecios(n,h,V)
integer  n
real(8) h,trapecios,V(n)

  trapecios=h*(v(1)+2*sum(v(2:(n-1)))+V(n))/2.

END FUNCTION trapecios


END PROGRAM

