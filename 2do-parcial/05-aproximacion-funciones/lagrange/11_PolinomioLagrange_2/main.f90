PROGRAM prog_polinomio_lagrange

! Programa
INTEGER, PARAMETER :: n = 5
REAL(8), PARAMETER :: paso_grafico = 0.1

REAL(8) x(n), f(n), pol(n), xg

! Datos
x(1) = 0.
f(1) = 0.9162
x(2) = 0.25
f(2) = 0.8109
x(3) = 0.5
f(3) = 0.6931
x(4) = 0.75
f(4) = 0.5596
x(5) = 1.
f(5) = 0.4055

CALL lagrange(x, f, pol, n)
PRINT *, pol

! Graficar polinomio.
OPEN (UNIT=2, FILE ='archA.dat', STATUS='REPLACE')
xg = x(1) - ((x(n) - x(1)) * 0.2)
DO WHILE (xg <= (x(n) + ((x(n) - x(1)) * 0.2)))
  WRITE (2, '(2F20.8)')xg, P(xg, pol, n)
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

CALL SYSTEM ("C:\gnuplot\bin\gnuplot.exe -persist script.p")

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

SUBROUTINE lagrange(x, f, pol, n)
  INTEGER n, i, g, k
  REAL(8) polAux(n + 1), polLk(n + 1), xValues(n), pol(n), x(n), f(n), denom
  pol(:) = 0
  DO k = 1, n
    xValues(:k-1) = x(:k-1)
    xValues(k:) = x(k+1:)

    polAux(2) = 1.0
    polAux(1) = -xValues(1)
    denom = x(k) -xValues(1)

    DO g = 2, n
      polLk(g + 1) = 1.0
      DO i = g, 1, -1
        polLk(i) = polAux(i-1) - polAux(i) * xValues(g)
      END DO
      
      polLk(1) = -polAux(1) * xValues(g)
      polAux = polLk
      denom = denom*(x(k) - xValues(g))
    ENDDO
    polLk = polLk * f(k) / denom
    pol = pol + polLk
  ENDDO
END SUBROUTINE
  
END PROGRAM
