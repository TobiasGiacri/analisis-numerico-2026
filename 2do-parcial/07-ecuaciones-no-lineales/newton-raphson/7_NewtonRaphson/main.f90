PROGRAM prog_newton_raphson
INTEGER iter, max_iter
REAL(8), PARAMETER :: paso_grafico = 0.05
REAL(8) tolerancia, x, error

! Cantidad maxima de iteraciones.
! Debe ser concava en el intervalo.
x = 3
iter = 0
tolerancia = 0.000001
max_iter = 1000
error = tolerancia
DO WHILE ((error >= tolerancia) .AND. (iter <= max_iter))
  x = x - f(x) / df(x)
  error = DABS(f(x))
  iter = iter + 1
END DO

PRINT *, "La raiz posiblemente esta en: ", x, "(", iter, " iteraciones)"

! Graficar punto.
OPEN (UNIT=2, FILE ='archB.dat', STATUS='REPLACE')
WRITE (2, '(2F20.8)') x, f(x)
CLOSE(2)

! Graficar funcion.
OPEN (UNIT=2, FILE ='archA.dat', STATUS='REPLACE') !LIMITES DE LA FUNCION
x = -2.0
DO WHILE (x <= 6.0)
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
  f=x**2-1
  !f = cosh(x) * cos(x) + 1
END FUNCTION

! Reemplazar con derivada de f(x)
FUNCTION df(x)
  REAL(8) df, x
  df=2*x
  !df = (exp(x)*(cos(x) - sin(x)) - exp(-x) * (cos(x) + sin(x))) / 2.0
END FUNCTION

END PROGRAM
