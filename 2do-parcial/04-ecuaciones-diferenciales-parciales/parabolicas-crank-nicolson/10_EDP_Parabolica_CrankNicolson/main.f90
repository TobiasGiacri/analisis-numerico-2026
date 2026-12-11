PROGRAM prog_edp_parabolica_crank_nicolson
INTEGER n, nodo, nodos, info
REAL(8) a, b, h, izquierda, derecha, paso_t, D, t, t_objetivo
REAL(8), ALLOCATABLE :: conc(:), lD(:), dD(:), uD(:), C(:)

! Region L.
a = 0
b = 20

! Subdivisiones de L.
n = 5

! Calculo los pasos.
h = (b - a) / n

! Condiciones de frontera (fijas)
izquierda = 0
derecha = 10

D = 0.119
paso_t = 134.4
t_objetivo = 537.6

! Crear vector solucion.
nodos = n - 1
ALLOCATE(conc(nodos))
DO nodo = 1, nodos
  conc(nodo) = f(a + nodo * h)
END DO

! Guardar archivo con valores iniciales.
OPEN (UNIT=2, FILE ='archA.dat', STATUS='REPLACE')
WRITE (2, '(2F20.8)') a, izquierda
DO nodo = 1, nodos
  WRITE (2, '(2F20.8)') a + nodo * h, conc(nodo)
END DO
WRITE (2, '(2F20.8)') b, derecha
CLOSE(2)

! Calcular periodos.
PRINT *, nodos
ALLOCATE(lD(nodos - 1))
ALLOCATE(dD(nodos))
ALLOCATE(uD(nodos - 1))
ALLOCATE(C(nodos))
t = 0.0
DO WHILE ((t + paso_t) <= t_objetivo)
  t = t + paso_t
  C(:) = 0.0
  lD(:) = -1.0
  dD(:) = 4.0
  uD(:) = -1.0
  
  DO nodo = 1, nodos
    IF (nodo == 1) THEN
      C(nodo) = C(nodo) + izquierda
    ELSE
      C(nodo) = C(nodo) + conc(nodo - 1)
    END IF
  
    IF (nodo == nodos) THEN
      C(nodo) = C(nodo) + derecha
    ELSE
      C(nodo) = C(nodo) + conc(nodo + 1)
    END IF
  END DO
  
  !CALL DGTSV(nodos, 1, lD, dD, uD, C, nodos, info)
!  conc = C
  
  WRITE (*, '(F14.4)') t, conc
END DO
DEALLOCATE(lD)
DEALLOCATE(dD)
DEALLOCATE(uD)
DEALLOCATE(C)


! Guardar archivo con valores calculados.
OPEN (UNIT=2, FILE ='archB.dat', STATUS='REPLACE')
WRITE (2, '(2F20.8)') a, izquierda
DO nodo = 1, nodos
  WRITE (2, '(2F20.8)') a + nodo * h, conc(nodo)
END DO
WRITE (2, '(2F20.8)') b, derecha
CLOSE(2)

DEALLOCATE(conc)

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
WRITE(2, '(A)') 'plot "archA.dat" using 1:2 title "Inicial" with lines,\'
WRITE(2, '(A)') '     "archB.dat" using 1:2 title "T Posterior" with lines'
CLOSE(2)

CALL SYSTEM ("gnuplot -persist 'script.p'")

CONTAINS

! Funcion Condicion Inicial
FUNCTION f(x)
  REAL(8) f, x
  f = x * 0.5
END FUNCTION

END PROGRAM
