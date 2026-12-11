PROGRAM puntoFijoSistematico
! Método de Punto Fijo Sistematico
INTEGER max_iter, iter
REAL(8) x, error, tol, lambda, maxDeriv !borrar una vez que lo tenga en funcion
WRITE (*,'(A15)', advance = 'no') "Valor Inicial: "
READ *, x
WRITE (*,'(A33)', advance = 'no') "Cantidad máxima de iteraciones: "
READ *, max_iter
WRITE (*,'(A12)', advance = 'no') "Tolerancia: "
READ *, tol
error = 2*tol
Iter = 0
maxDeriv = -3.6592673267358 !Por ahora es manual, graficar la funcion y
!la derivada y sacar el valor de la derivada en ese punto
lambda = 1/maxDeriv!(a,b)
DO WHILE ((error >= tol) .AND. (iter <= max_iter))
x = x - lambda*f(x)
WRITE(*, '(I5, 2F15.10)') iter, x, f(x)
error = abs(f(x))
iter = iter + 1
END DO
CONTAINS
! Función Derivada de f(x)
FUNCTION df( x )
REAL(8) df, x
df = (x+1+(-x+1)*sin(3*x))/(x-1)
END FUNCTION
! Función no lineal
FUNCTION f( x )
REAL(8) f, x
f = ((x+1)/(x-1))-sin(3*x)
END FUNCTION

! Tarea para el hogar (implementar función maxDeriv)
!function maxDeriv(a,b)
!real(8) a,b
    
END PROGRAM
