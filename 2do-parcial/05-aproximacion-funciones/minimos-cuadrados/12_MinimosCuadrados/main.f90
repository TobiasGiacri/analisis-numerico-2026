PROGRAM prog_polinomio_interpolante

! Programa
INTEGER, PARAMETER :: n = 8, grado = 5, indep = grado + 1
REAL(8), PARAMETER :: paso_grafico = 0.1

INTEGER i, j, k, pivote(indep), info
REAL(8) matriz(indep, indep), x(n), f(n), a(indep), xg, suma_error, rms, var_cuad

! Datos
x(1) = 0.0
f(1) = 1.0
x(2) = 1.0
f(2) = 0.5
x(3) = 2.0
f(3) = 0.75
x(4) = 3.0
f(4) = 3.25
x(5) = 4.0
f(5) = 2.5
x(6) = 5.0
f(6) = 4.0
x(7) = 6.0
f(7) = 6.2
x(8) = 7.0
f(8) = 5.5

! Guardar datos.
OPEN (UNIT=2, FILE ='archB.dat', STATUS='REPLACE')
DO i = 1, n
  WRITE (2, '(2F20.8)'), x(i), f(i)
END DO
CLOSE(2)

! Armar matriz del sistema de ecuaciones.
DO i = 0, grado
  DO j = 0, grado
    matriz(i + 1, j + 1) = 0
    DO k = 1, n
      matriz(i + 1, j + 1) = matriz(i + 1, j + 1) + x(k) ** (i + j)
    END DO
  END DO
  
  a(i + 1) = 0
  DO k = 1, n
    a(i + 1) = a(i + 1) + f(k) * (x(k) ** i)
  END DO
END DO
matriz(1, 1) = n

CALL DGESV(indep, 1, matriz, indep, pivote, a, indep, info)
PRINT *, a

! Calcular RMS y varianza al cuadrado.
suma_error = 0.0
DO k = 1, n
  suma_error = suma_error + (P(x(k), a, indep) - f(k)) ** 2.0
END DO

rms = DSQRT(suma_error / n)
var_cuad = suma_error / (n + grado - 1)

WRITE (*, *)
WRITE (*, '("Error Total / RMS / Var Cuadrada: "3F14.8)'), suma_error, rms, var_cuad

! Guardar polinomio.
OPEN (UNIT=2, FILE ='archA.dat', STATUS='REPLACE')
xg = x(1) - ((x(n) - x(1)) * 0.2)
DO WHILE (xg <= (x(n) + ((x(n) - x(1)) * 0.2)))
  WRITE (2, '(2F20.8)'), xg, P(xg, a, indep)
  xg = xg + paso_grafico
END DO
CLOSE(2)

! Generar Script GNUPLOT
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
WRITE(2, '(A)') 'plot "archA.dat" using 1:2 title "Aproximacion" with lines,\'
WRITE(2, '(A)') '     "archB.dat" using 1:2 title "Datos" with circles'
CLOSE(2)

CALL SYSTEM ("gnuplot -persist 'script.p'")

! Subrutinas y funciones
CONTAINS

FUNCTION P(x, a, n)
  INTEGER n, i
  REAL(8) x, P, a(n)
  P = a(1)
  DO i = 2, n
    P = P + x ** (i - 1) * a(i) 
  END DO
END FUNCTION

END PROGRAM
