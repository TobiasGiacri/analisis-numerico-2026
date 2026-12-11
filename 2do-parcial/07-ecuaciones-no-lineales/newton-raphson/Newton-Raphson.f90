PROGRAM newton
! Método de Newton-Raphson
INTEGER max_iter, iter
REAL(8) x, error, tol
WRITE (*,'(A15)', advance = 'no'), "Valor Inicial: "
READ *, x
WRITE (*,'(A33)', advance = 'no'),"Cantidad máxima de iteraciones: "
READ *, max_iter
WRITE (*,'(A12)', advance = 'no'), "Tolerancia: "
READ *, tol
error = 2*tol
iter = 0
DO WHILE ((error >= tol) .AND. (iter <= max_iter))
x = x - f(x) / df(x)
WRITE(*, '(I5, 2F15.10)'), iter, x, f(x)
error = abs(f(x))
iter = iter + 1
END DO
CONTAINS
! Función Derivada de f(x)
FUNCTION df( x )
REAL(8) df, x
df = (exp(x)*(cos(x)-sin(x)) - exp(-x)*(cos(x)+sin(x)))/2.0
END FUNCTION
! Función no lineal
FUNCTION f( x )
REAL(8) f, x
f = cosh(x)*cos(x) + 1
END FUNCTION
END PROGRAM
