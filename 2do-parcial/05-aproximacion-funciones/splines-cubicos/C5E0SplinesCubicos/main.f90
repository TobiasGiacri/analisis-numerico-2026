PROGRAM prog_spline_cubico

! Programa
INTEGER polinomio
INTEGER, PARAMETER :: n = 9
REAL(8), PARAMETER :: paso_grafico = 0.1
REAL(8) a(0:n-1), h(0:n-1), x, xi, sxj, sa, sb, sc, sd
REAL(8), ALLOCATABLE, DIMENSION(:) :: b, c, d

! Datos. xi equivale al x del primer dato. Los h equivalen a los anchos
! entre cada punto. El ultimo ancho no es necesario.
xi = 1.0
a(0) = 3
h(0) = 1
a(1) = 3.7
h(1) = 3
a(2) = 3.9
h(2) = 1
a(3) = 4.2
h(3) = 1
a(4) = 5.7
h(4) = 1
a(5) = 6.6
h(5) = 2
a(6) = 7.1
h(6) = 3
a(7) = 6.7
h(7) = 4
a(8) = 4.5
h(8) = 0

! Calcular spline
CALL splineCubico(a, b, c, d, h)

! Graficar spline
OPEN (UNIT=2, FILE ='archA.dat', STATUS='REPLACE')
polinomio = 0
sa = a(polinomio)
sb = b(polinomio)
sc = c(polinomio)
sd = d(polinomio)
x = xi
sxj = xi
DO WHILE (x <= (xi + SUM(h)))
    WRITE (2, '(2F20.8)'), x, S(x, sxj, sa, sb, sc, sd)
    x = x + paso_grafico
    
    IF ((x - sxj) > h(polinomio)) THEN
      sxj = sxj + h(polinomio)
      polinomio = polinomio + 1
      sa = a(polinomio)
      sb = b(polinomio)
      sc = c(polinomio)
      sd = d(polinomio)
    END IF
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

SUBROUTINE splineCubico(a, b, c, d, h)
    REAL(8) a(0:), h(0:)
    REAL(8), ALLOCATABLE :: b(:), c(:), d(:), uD(:), dD(:), lD(:)
    INTEGER n, i
    n = SIZE(a)-1
    ALLOCATE(b(0:n), c(0:n), d(0:n))
    ALLOCATE(uD(0:n-1), dD(0:n), lD(0:n-1))
    uD(0) = 0
    dD(0) = 1
    lD(0) = h(0)
    c(0) = 0
    DO i=1, n-1
        uD(i) = h(i)
        dD(i) = 2*(h(i-1)+h(i))
        lD(i) = h(i)
        c(i) = 3*((a(i+1)-a(i))/h(i) - (a(i)-a(i-1))/h(i-1))
    END DO
    dD(n) = 1
    lD(n-1) = 0
    c(n) = 0

    CALL DGTSV( n, 1, lD, dD, uD, c, n, INFO )

    DO i=0, n-1
        b(i) = (a(i+1)-a(i))/h(i) - h(i)*(2*c(i)+c(i+1))/3
        d(i) = (c(i+1)-c(i))/(3*h(i))
    ENDDO

    DEALLOCATE(uD, dD, lD)
END SUBROUTINE

FUNCTION S(x, xj, a, b, c, d)
    REAL(8) x, xj, a, b, c, d, S
    S = a + b * (x - xj) + c * ((x - xj) ** 2) + d * ((x - xj) ** 3)
END FUNCTION

END PROGRAM
