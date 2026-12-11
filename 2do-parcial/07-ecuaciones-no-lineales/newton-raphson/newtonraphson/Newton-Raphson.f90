PROGRAM newton
! Método de Newton-Raphson
INTEGER max_iter, iter
REAL(8) x, error, tol
WRITE (*,'(A15)', advance = 'no') "Valor Inicial: "
READ *, x
WRITE (*,'(A33)', advance = 'no') "Cantidad máxima de iteraciones: "
READ *, max_iter
WRITE (*,'(A12)', advance = 'no') "Tolerancia: "
READ *, tol
error = 2*tol
iter = 0
DO WHILE ((error >= tol) .AND. (iter <= max_iter))
x = x - f(x) / df(x)
WRITE(*, '(I5, 2F15.10)') iter, x, f(x)
error = abs(f(x))
iter = iter + 1
END DO
CONTAINS
! Función Derivada de f(x)
FUNCTION df( x )
REAL(8) df, x
df = (4*(x**3))+(3*(x**2))-(8*x)-(3)
END FUNCTION
! Función no lineal
FUNCTION f( x )
REAL(8) f, x
f = (x**4)+(x**3)-4*(x**2)-3*x+3
end function
end program
