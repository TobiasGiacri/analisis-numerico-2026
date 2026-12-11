PROGRAM prog_polinomio_interpolante

! Programa
INTEGER, PARAMETER :: n = 4
REAL(8), PARAMETER :: paso_grafico = 0.1

INTEGER i, j, pivote(n), info
REAL(8) matriz(n, n), x(n), f(n), xg

! Datos
x(1) = -4
f(1) = -7.38
x(2) = -2
f(2) = 0.52
x(3) = 0
f(3) = 2
x(4) = 2
f(4) = 14.52

! Arma matriz del sistema.
matriz(:, 1) = 1.0
DO i = 1, n
  DO j = 2, n
    matriz(i, j) = x(i) ** (j - 1)
  END DO
END DO


CALL DGESV(n, 1, matriz, n, pivote, f, n, info)
PRINT *, f

! Graficar polinomio.
OPEN (UNIT=2, FILE ='archA.dat', STATUS='REPLACE')
xg = x(1) - ((x(n) - x(1)) * 0.2)
DO WHILE (xg <= (x(n) + ((x(n) - x(1)) * 0.2)))
  WRITE (2, '(2F20.8)'), xg, P(xg, f, n)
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
WRITE(2, '(A)') 'plot "archA.dat" using 1:2 title "Archivo A" with lines'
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
