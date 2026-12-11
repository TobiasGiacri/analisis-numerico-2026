PROGRAM TRAPECIOCOMPUESTO
!Integración por trapecios para función discreta (puntos)
  IMPLICIT NONE

! DECLARACION DE VARIABLES
integer, parameter :: nt = 8 !2
integer  n
real(8) h
real(8), ALLOCATABLE :: V(:)

! SECCION EJECUTABLE
print *, 'El número de trapecios es ', nt
n=nt+1 !nº puntos=nºtrap+1
print *, 'Ingrese el paso h'
read *, h
ALLOCATE(V(n))

!V(1) = 0.0
!V(2) = 3.1399
!V(3) = 1.8358
V(1) = 0.0
V(2) = 2.1220
V(3) = 3.0244
V(4) = 3.2568
V(5) = 3.1399
V(6) = 2.8570
V(7) = 2.5140
V(8) = 2.1369
V(9) = 1.8358
print *, 'El valor aproximado de la integral es:'
print *, trapecios(n,h,V)
DEALLOCATE(V)

CONTAINS

! SUBRUTINAS Y FUNCIONES INTERNAS

FUNCTION trapecios(n,h,V)
integer  n
real(8) h,trapecios
real (8), DIMENSION(n) :: V

trapecios=h*(v(1) + 2*sum(v(2:(n-1))) + V(n))/2.
END FUNCTION trapecios
END PROGRAM

