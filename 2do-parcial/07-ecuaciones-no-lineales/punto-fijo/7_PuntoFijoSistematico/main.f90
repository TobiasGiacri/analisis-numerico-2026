PROGRAM prog_punto_fijo_sistematico
INTEGER iter, max_iter
REAL(8), PARAMETER :: paso_grafico = 0.05, paso_max_deriv = 0.0001
REAL(8) tolerancia, x, error, lambda, a, b

! Cantidad maxima de iteraciones.
! Es un poco mas dificil de encontrar que los otros.
a = -5
b = 5
x = 1.88
iter = 0
tolerancia = 0.000001
max_iter = 1000
error = tolerancia
lambda = 1.0 / maxDeriv(a, b, paso_max_deriv)
DO WHILE ((error >= tolerancia) .AND. (iter <= max_iter))
  x = x - lambda * f(x)
  error = DABS(f(x))
  iter = iter + 1
END DO

PRINT *, "La raiz posiblemente esta en: ", x, "(", iter, " iteraciones) (Lambda ", lambda, ")"

! Graficar punto.
OPEN (UNIT=2, FILE ='archB.dat', STATUS='REPLACE')
WRITE (2, '(2F20.8)') x, f(x)
CLOSE(2)

! Graficar funcion.
OPEN (UNIT=2, FILE ='archA.dat', STATUS='REPLACE') !CAMBIAR INTERVALOS SI ES NECESARIO
x = -5
DO WHILE (x <= 5.0)
    WRITE (2, '(2F20.8)') x, f(x)
    x = x + paso_grafico
END DO
CLOSE(2)

! Generar Script GNUPLOT y mostrar archivo.
OPEN(UNIT=2, FILE ='script.p', STATUS='REPLACE')
WRITE(2, '(A)') 'set autoscale'
WRITE(2, '(A)') 'unset log'
WRITE(2, '(A)') 'unset label'
WRITE(2, '(A)') 'set xtic auto'
WRITE(2, '(A)') 'set ytic auto'
WRITE(2, '(A)') 'set grid'
WRITE(2, '(A)') 'set title "Titulo"'
WRITE(2, '(A)') 'set xlabel "x"'
WRITE(2, '(A)') 'set ylabel "y"'
WRITE(2, '(A)') 'plot "archA.dat" using 1:2 title "Archivo A" with lines,\'
WRITE(2, '(A)') '     "archB.dat" using 1:2 title "Raiz" with circles,\'
WRITE(2, '(A)') '     0 title "Cero" with lines'
CLOSE(2)

CALL SYSTEM ("gnuplot -persist 'script.p'")

CONTAINS

! Reemplazar funcion con f(x).
FUNCTION f(x)
  REAL(8) f, x
  f = cosh(x) * cos(x) + 1
END FUNCTION

! Reemplazar con derivada de f(x)
FUNCTION df(x)
  REAL(8) df, x
  df = (exp(x)*(cos(x) - sin(x)) - exp(-x) * (cos(x) + sin(x))) / 2.0
END FUNCTION

FUNCTION maxDeriv(a, b, h)
  REAL(8) x, a, b, maxDeriv, h
  x = a
  maxDeriv = 0.0
  DO WHILE (x <= b)
    maxDeriv = MAX(DABS(df(x)), maxDeriv)
    x = x+ h
  END DO
END FUNCTION


END PROGRAM
