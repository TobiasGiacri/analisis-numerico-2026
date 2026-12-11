PROGRAM biseccion
! Metodo de Biseccion
INTEGER n, i
REAL(8) a, b, m, error
WRITE (*,'(A20)', advance = 'no') "Extremo Izquierdo: "
READ *, a
WRITE (*,'(A18)', advance = 'no')"Extremo Derecho: "
READ *, b
WRITE (*,'(A8)', advance = 'no') "Error: "
READ *, error
! Calcula la cantidad máxima de iteraciones
n = FLOOR((log(abs(b-a)/ error))/log( 2.0 ) + 0.5)
! Inicializa el contador de iteraciones
i=0
DO i = 1, n
WRITE(*, '(I5, 3F15.10)') i, a, b, b-a
! Calcula el punto medio del sub-intervalo
m = (a+b)/2.0
! Determina el sub-intervalo que contiene a la raíz
IF (f(a)*f(m) < 0 ) THEN
b = m
ELSE
a = m
ENDIF
END DO
CONTAINS
! Función no lineal
FUNCTION f( x )
REAL(8) f, x
f = exp(x)-3*x
END FUNCTION
END PROGRAM
