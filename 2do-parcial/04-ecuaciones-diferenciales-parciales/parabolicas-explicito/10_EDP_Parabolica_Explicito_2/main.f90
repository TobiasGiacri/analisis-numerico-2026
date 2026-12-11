PROGRAM prog_edp_parabolica_explicito
INTEGER n, nodo, nodos
REAL(8) a, b, h, izquierda, derecha, paso_t, capacidad, densidad, conductividad, r, t, t_objetivo
REAL(8), ALLOCATABLE :: temp(:), temp_ant(:)

! Region L.
a = 0
b = 2

! Subdivisiones de L.
n = 32

! Calculo los pasos.
h = (b - a) / n

! Condiciones de frontera (fijas)
izquierda = 0
derecha = 0

r = 0.4
capacidad = 0.11
densidad = 7.8
conductividad = 0.13
paso_t = r * (capacidad * densidad * (h ** 2.0)) / (conductividad)
t_objetivo = 1.0

! Crear vector solucion.
nodos = n - 1
ALLOCATE(temp(nodos))
ALLOCATE(temp_ant(nodos))
DO nodo = 1, nodos
  temp(nodo) = f(a + nodo * h)
END DO

! Guardar archivo con valores iniciales.
OPEN (UNIT=2, FILE ='archA.dat', STATUS='REPLACE')
WRITE (2, '(2F20.8)') a, izquierda
DO nodo = 1, nodos
  WRITE (2, '(2F20.8)') a + nodo * h, temp(nodo)
END DO
WRITE (2, '(2F20.8)') b, derecha
CLOSE(2)

! Calcular periodos.
t = 0.0
DO WHILE ((t + paso_t) <= t_objetivo)
  temp_ant = temp
  DO nodo = 1, nodos
    temp(nodo) = (1 - 2 * r) * temp_ant(nodo)
    IF (nodo == 1) THEN
      temp(nodo) = temp(nodo) + r * izquierda
    ELSE
      temp(nodo) = temp(nodo) + r * temp_ant(nodo - 1)
    END IF
    
    IF (nodo == nodos) THEN
      temp(nodo) = temp(nodo) + r * derecha
    ELSE
      temp(nodo) = temp(nodo) + r * temp_ant(nodo + 1)
    END IF
  END DO
  
  t = t + paso_t
END DO


! Guardar archivo con valores calculados.
OPEN (UNIT=2, FILE ='archB.dat', STATUS='REPLACE')
WRITE (2, '(2F20.8)') a, izquierda
DO nodo = 1, nodos
  WRITE (2, '(2F20.8)') a + nodo * h, temp(nodo)
END DO
WRITE (2, '(2F20.8)') b, derecha
CLOSE(2)

DEALLOCATE(temp)
DEALLOCATE(temp_ant)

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

CALL SYSTEM ("C:\gnuplot\bin\gnuplot.exe -persist script.p")

CONTAINS

! Funcion Condicion Inicial
FUNCTION f(x)
  REAL(8) f, x
  IF (x > 1) THEN
    f = 100 * (2 - x)
  ELSE
    f = 100 * x
  END IF
END FUNCTION

END PROGRAM
