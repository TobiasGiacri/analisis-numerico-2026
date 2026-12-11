!           Modificaciones
! 1. Modificar cantidad de trapecios (par?)
! 2. Modificar f(x)

PROGRAM TRAPECIOCOMPUESTO
IMPLICIT NONE
integer :: n, i, opc
real(8) :: h, a, b, x
real(8), ALLOCATABLE :: V(:)

! N�mero de trapecios
n = 8
n = n + 1   ! n�mero de puntos = n�mero de trapecios + 1

print *, 'Indique que dato posee:'
print *, '1) intervalo a-b'
print *, '2) h'
read *, opc

select case(opc)
  case(1)
    print *, 'Ingrese el valor de a y b'
    read *, a, b
    h = (b - a) * 1.0 / (n - 1)
    x = a
  case(2)
    print *, 'Ingrese el valor de h'
    read *, h
    print *, 'Ingrese el valor de x0'
    read *, a
    x = a
end select

ALLOCATE(V(n))

! Calcular los valores de la funci�n en los puntos
Do i = 1, n
  V(i) = f(x)
  x = x + h
end do 

print *, 'El valor aproximado de la integral es:'
print *, trapecios(n, h, V)

DEALLOCATE(V)

CONTAINS

FUNCTION f(x)
real(8) :: x, f

  f = sin(x**2) - 2 + cosh(x)
  ! f = cos(x)   ! FUNCION A EVALUAR (comentada por claridad)

END FUNCTION

FUNCTION trapecios(n, h, V)
integer :: n
real(8) :: h, trapecios
real(8), DIMENSION(n) :: V

  trapecios = h * (V(1) + 2.0 * sum(V(2:(n-1))) + V(n)) / 2.0

END FUNCTION

END PROGRAM
