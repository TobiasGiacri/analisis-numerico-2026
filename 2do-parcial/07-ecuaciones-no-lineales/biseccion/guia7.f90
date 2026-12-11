PROGRAM guia7
IMPLICIT NONE
call newton()

contains
SUBROUTINE biseccion()
	! Metodo de Biseccion
	INTEGER n, i
	REAL(8) a, b, m, error
	WRITE (*,'(A20)', advance = 'no'), "Extremo Izquierdo: "
	READ *, a
	WRITE (*,'(A18)', advance = 'no'),"Extremo Derecho: "
	READ *, b
	WRITE (*,'(A8)', advance = 'no'), "Error: "
	READ *, error
	! Calcula la cantidad máxima de iteraciones
	n = FLOOR((log(abs(b-a)/ error))/log( 2.0 ) + 0.5)
	! Inicializa el contador de iteraciones
	i=0
	DO i = 1, n
		WRITE(*, '(I5, 3F15.10)'), i, a, b, b-a
		! Calcula el punto medio del sub-intervalo
		m = (a+b)/2.0
		! Determina el sub-intervalo que contiene a la raíz
		IF (f(a)*f(m) < 0 ) THEN
			b = m
		ELSE
			a = m
		ENDIF
	END DO
END SUBROUTINE biseccion
SUBROUTINE puntofijo()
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
		x = g(x)
		WRITE(*, '(I5, 2F15.10)'), iter, x, f(x)
		error = abs(f(x))
		iter = iter + 1
	END DO
END SUBROUTINE puntofijo
SUBROUTINE newton()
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
END SUBROUTINE
! Función no lineal
FUNCTION f( x )
	REAL(8) f, x
	f = cosh(x)*cos(x) + 1
END FUNCTION

FUNCTION g( x )
REAL(8) g, x
 g = acos(-1.0 / cosh(x))
END FUNCTION

FUNCTION df( x )
	REAL(8) df, x
	df = (exp(x)*(cos(x)-sin(x)) - exp(-x)*(cos(x)+sin(x)))/2.0
END FUNCTION

END PROGRAM guia7
