PROGRAM puntoFijo
! Método de Punto Fijo
INTEGER max_iter, iter
REAL(8) x, error, tol
WRITE (*,'(A15)', advance = 'no') "Valor Inicial: "
READ *, x
WRITE (*,'(A33)', advance = 'no')"Cantidad máxima de iteraciones: "
READ *, max_iter
WRITE (*,'(A12)', advance = 'no') "Tolerancia: "
READ *, tol
error = 2*tol
iter = 0
DO WHILE ((error >= tol) .AND. (iter <= max_iter))
x = g(x)
WRITE(*, '(I5, 2F15.10)') iter, x, f(x)
error = abs(f(x))
iter = iter + 1
END DO
CONTAINS
FUNCTION g( x )
REAL(8) g, x
g = asin((x+1)/(x-1))/(3)
END FUNCTION
! Función no lineal
FUNCTION f( x )
REAL(8) f, x
f = ((x+1)/(x-1))-sin(3*x)
END FUNCTION
END PROGRAM
