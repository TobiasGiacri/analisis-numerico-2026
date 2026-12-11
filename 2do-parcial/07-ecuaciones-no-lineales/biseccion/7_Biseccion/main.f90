PROGRAM prog_biseccion
INTEGER n, i
REAL(8), PARAMETER :: paso_grafico = 0.05
REAL(8) a, b, m, tolerancia, x

write(*,*)'Acordate de la linea 29 first'

! Intervalo inicial breo
a = 0
b = 1
tolerancia = 0.0001
n = FLOOR((LOG(ABS(b-a) / tolerancia))/ LOG(2.0) + 0.5)
DO i = 1, n
  m = (a + b) / 2.0
  IF (f(a)*f(m) < 0 ) THEN
    b = m
  ELSE
    a = m
  ENDIF
END DO

PRINT *, "La raiz posiblemente esta en: ", m

! Graficar punto.
OPEN (UNIT=2, FILE ='archB.dat', STATUS='REPLACE')
WRITE (2, '(2F20.8)') m, f(m)
CLOSE(2)

! Graficar funcion.
OPEN (UNIT=2, FILE ='archA.dat', STATUS='REPLACE') !ACA CAMBIA PARA VER LA FUNCION PRIMERO
x = -1.0
DO WHILE (x <= 2.0)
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
WRITE(2, '(A)') 'plot "archA.dat" using 1:2 title "Funcion" with lines,\'
WRITE(2, '(A)') '     "archB.dat" using 1:2 title "Raiz" with circles,\'
WRITE(2, '(A)') '     0 title "Cero" with lines'
CLOSE(2)

CALL SYSTEM ("gnuplot -persist 'script.p'")

CONTAINS

! Reemplazar funcion.
FUNCTION f(x)
  REAL(8) f, x
  f = SQRT(1.0D0 - x**2) - ATAN(EXP(x) - x)
  ! f=x**2-1
  !f = cosh(x) * cos(x) + 1
  
END FUNCTION

END PROGRAM
