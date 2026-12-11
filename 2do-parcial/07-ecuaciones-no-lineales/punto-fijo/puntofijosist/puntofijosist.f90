PROGRAM PuntoFijoSist


IMPLICIT NONE

!Variables
REAL(8) a, b, x, tol
INTEGER  maxiter

!Programa Principal
WRITE(*,*) 'Ingrese el limite inferior y superior del intervalo [a,b].'
READ(*,*) a, b
WRITE(*,'(A)', ADVANCE='NO') 'Ingrese la tolerancia máxima: '
READ(*,*) tol
WRITE(*,'(A)', ADVANCE='NO') 'Ingrese la semilla inicial x: '
READ(*,*) x
WRITE(*,'(A)', ADVANCE='NO') 'Ingrese la cantidad máxima de iteraciones: '
READ(*,*) maxiter

CALL PuntoFijoSistematico (x, a, b, tol, maxiter)

CONTAINS

FUNCTION f(x)

!Variables
REAL(8), INTENT(IN) :: x;
REAL(8) f

!Cuerpo
f =  sin(x**2)-2+cosh(x) !INGRESO FUNCION ORIGINAL

END FUNCTION f

FUNCTION df(x)

!Variables
REAL(8), INTENT(IN) :: x;
REAL(8) df

!Cuerpo
df = 2*x*cos(x**2)+sinh(x) !INGRESO DERIVADA DE FUNCION ORIGINAL

END FUNCTION df

FUNCTION MaxDeriv (a, b)

!Variables
REAL(8), INTENT(IN) :: a, b
REAL(8) h, maxderiv, derivada, incr

maxderiv = abs(df(a))
incr = abs(b - a) / 100.
h = a + incr
DO WHILE (h < b)
    derivada = abs(df(h))
    IF (derivada > maxderiv) THEN
        maxderiv = derivada
    END IF
    h = h + incr
END DO
IF (df(b) < 0) THEN
    maxderiv = -maxderiv
END IF

END FUNCTION MaxDeriv

SUBROUTINE PuntoFijoSistematico (x, a, b, tol, maxiter)

!Variables
REAL(8), INTENT(IN) :: tol
REAL(8) x, xant, a, b, error, error2, lambda
INTEGER iter, maxiter

!Cuerpo
iter = 0
error = 2. * tol
lambda = 1. / MaxDeriv(a,b)
OPEN (UNIT=2, FILE='PuntoFijoSistematico.txt', STATUS='REPLACE')
WRITE(2,*) 'Iteración     x            f(x)       Error en f(x)   Error en x'
DO WHILE(error > tol .AND. iter <= maxiter)
    xant = x
    x = x - lambda * f(x)
    !Verificamos que la funcion converja
    error = abs(f(x)) ! Con la función original la imagen de la supuesta raiz sí tiende a cero
    error2 = abs(x - xant)
    iter = iter + 1
    WRITE(2, '(I6, 4F15.9)') iter, x, f(x), error, error2 !Escribimos antes de este IF ya que los errores podrían quedar con el mismo valor
    IF (error < error2) THEN
        error = error2 ! Le asigno el mayor de los errores
    END IF
END DO
WRITE(*,'(A, F10.6)') 'La raiz de la funcion en el intervalo es ', x
WRITE(*,'(A, I4)') 'La cantidad de iteraciones realizadas fue ', iter
CLOSE(2)

END SUBROUTINE PuntoFijoSistematico

END PROGRAM




