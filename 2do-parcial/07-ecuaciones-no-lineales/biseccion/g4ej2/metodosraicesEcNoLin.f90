MODULE MetodosRaicesEcNoLin

IMPLICIT NONE

CONTAINS

FUNCTION f(x)

!Variables
REAL(8), INTENT(IN) :: x;
REAL(8) f

!Cuerpo
f =  x * exp(x) - 1
 
END FUNCTION f

FUNCTION df(x)

!Variables
REAL(8), INTENT(IN) :: x;
REAL(8) df

!Cuerpo
df =  exp(x) * (1. + x)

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

FUNCTION g(x)

!Variables
REAL(8), INTENT(IN) :: x;
REAL(8) g

!Cuerpo
g =  0.5 * exp(x/3.)-sin(x)

END FUNCTION g

SUBROUTINE Biseccion(a, b, tol)

!Variables
REAL(8), INTENT(IN) :: tol
REAL(8) a, b, n, m, error
INTEGER iter

iter = 1
error = 2. * tol
n = ceiling(log((b-a)/tol - 2.))
write(*,*) n
OPEN (UNIT=2, FILE='Biseccion.txt', STATUS='REPLACE')
WRITE(2,*) 'Iteración     m            f(m)        Máximo Error' 
DO WHILE((error > tol) .AND. (iter <= n))
    m = (a+b) / 2.
    IF (f(a) * f(m) < 0) THEN
        b = m
    ELSE
        a = m
    END IF
    error = abs(f(m))
    WRITE(2, '(I6, 3F15.9)') iter, m, f(m), error 
    iter = iter + 1
END DO
WRITE(*,'(A, F10.6)') 'La raiz de la funcion en el intervalo es ', m
WRITE(*,'(A, I4)') 'La cantidad de iteraciones realizadas fue ', iter
CLOSE(2)

END SUBROUTINE Biseccion

SUBROUTINE PuntoFijo (x, tol, maxiter)

!Variables
REAL(8), INTENT(IN) :: tol
REAL(8) x, xant, error, error2
INTEGER iter, maxiter

!Cuerpo
iter = 0
error = 2. * tol
OPEN (UNIT=2, FILE='PuntoFijo.txt', STATUS='REPLACE')
WRITE(2,*) 'Iteración   x     f(x)    Error en f(x)   Error en x' 
DO WHILE(error > tol .AND. iter <= maxiter)
    xant = x
    x = g(x)
    !Verificamos que la funcion converja
    error = abs(f(x)) ! Con la función original la imagen de la supuesta raiz sí tiende a cero
    error2 = abs(x - xant)
    IF (error < error2) THEN
        error = error2 ! Le asigno el mayor de los errores
    END IF
    iter = iter + 1
    WRITE(2, '(I5, 4F15.9)') iter, x, f(x), error, error2 
END DO
WRITE(*,'(A, F10.6)') 'La raiz de la funcion en el intervalo es ', x
WRITE(*,'(A, I4)') 'La cantidad de iteraciones realizadas fue ', iter
CLOSE(2)

END SUBROUTINE PuntoFijo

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
WRITE(2,*) 'Iteración   x     f(x)    Error en f(x)   Error en x' 
DO WHILE(error > tol .AND. iter <= maxiter)
    xant = x
    x = x - lambda * f(x)
    !Verificamos que la funcion converja
    error = abs(f(x)) ! Con la función original la imagen de la supuesta raiz sí tiende a cero
    error2 = abs(x - xant)
    IF (error < error2) THEN
        error = error2 ! Le asigno el mayor de los errores
    END IF
    iter = iter + 1
    WRITE(2, '(I5, 4F15.9)') iter, x, f(x), error, error2 
END DO
WRITE(*,'(A, F10.6)') 'La raiz de la funcion en el intervalo es ', x
WRITE(*,'(A, I4)') 'La cantidad de iteraciones realizadas fue ', iter
CLOSE(2)

END SUBROUTINE PuntoFijoSistematico

SUBROUTINE Newton(x, tol, maxiter)

!Variables
REAL(8), INTENT(IN) :: tol
REAL(8) x, error 
INTEGER iter, maxiter

!Cuerpo
iter = 0
error = 2. * tol
OPEN (UNIT=2, FILE='Newton.txt', STATUS='REPLACE')
WRITE(2,*) 'Iteración   x     f(x)    Error en f(x)' 
DO WHILE(error > tol .AND. iter <= maxiter)
    x = x - f(x) / df(x)
    error = abs(f(x))
    iter = iter + 1
    WRITE(2, '(I5, 3F15.9)') iter, x, f(x), error 
END DO
WRITE(*,'(A, F10.6)') 'La raiz de la funcion en el intervalo es ', x
WRITE(*,'(A, I4)') 'La cantidad de iteraciones realizadas fue ', iter

END SUBROUTINE Newton

END MODULE
