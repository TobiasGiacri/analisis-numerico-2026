PROGRAM TRAPECIOCOMPUESTO
IMPLICIT NONE
integer, parameter :: nt=4                                              !NUMERO DE TRAPECIOS
integer  n
real(8) h
real(8), ALLOCATABLE :: V(:)

print *, 'El número de trapecios es ', nt
n=nt+1                                      !nº puntos=nºtrap+1
h=0.25                                                                    !PASO

ALLOCATE(V(n))

V(1) = 0.9162                                                               !PUNTOS
V(2) = 0.8109
V(3) = 0.6931
V(4) = 0.5596
V(5) = 0.4055
!V(6) = 2.8570
!V(7) = 2.5140
!V(8) = 2.1369
!V(9) = 1.8358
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

