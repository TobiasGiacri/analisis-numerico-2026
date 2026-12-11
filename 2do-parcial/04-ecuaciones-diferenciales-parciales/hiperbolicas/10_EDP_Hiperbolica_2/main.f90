PROGRAM prog_edp_hiperbolica
INTEGER n, nodo, nodos, paso, pasos, pasos_periodo
REAL(8), PARAMETER :: eps = 0.00001
REAL(8) a, b, h, paso_t, t, tension, gravedad, peso
REAL(8), ALLOCATABLE :: sep(:), sep_inicio(:), sep_actual(:), sep_anterior(:), v(:)

! Region L.
a = 0
b = 80

! Subdivisiones de L.
n = 8

! Calculo los pasos.
h = (b - a) / n

tension = 80.0 * 40000.0 ! Longitud * Fuerza (80cm * 40 kg)
gravedad = 980.0 ! Gravedad en cm
peso = 1 ! 1 gr
paso_t = h * DSQRT(peso / (tension * gravedad))

! Crear vector solucion.
nodos = n - 1
ALLOCATE(sep(nodos))
ALLOCATE(sep_inicio(nodos))
ALLOCATE(sep_actual(nodos))
ALLOCATE(sep_anterior(nodos))
DO nodo = 1, nodos
  sep(nodo) = f(a + nodo * h)
END DO

! Guardar archivo con valores iniciales.
OPEN (UNIT=2, FILE ='archA.dat', STATUS='REPLACE')
WRITE (2, '(2F20.8)'), a, 0.0
DO nodo = 1, nodos
  WRITE (2, '(2F20.8)'), a + nodo * h, sep(nodo)
END DO
WRITE (2, '(2F20.8)'), b, 0.0
CLOSE(2)

! Calcular pasos. (Inicializar velocidades si hace falta para paso inicial)
ALLOCATE(v(nodos))
v(:) = 0.0

! Calcular pasos.
sep_inicio = sep
sep_actual = sep
t = 0.0
pasos_periodo = 0
pasos = 20
DO paso = 1, pasos
  sep_anterior = sep_actual
  sep_actual = sep
  
  IF (paso == 1) THEN
    DO nodo = 1, nodos
      sep(nodo) = v(nodo) * paso_t
      IF (nodo == 1) THEN
        ! Separacion en frontera es 0.
      ELSE
        sep(nodo) = sep(nodo) + sep_actual(nodo - 1) * 0.5
      END IF
  
      IF (nodo == nodos) THEN
        ! Separacion en frontera es 0.
      ELSE
        sep(nodo) = sep(nodo) + sep_actual(nodo + 1) * 0.5
      END IF
    END DO
  ELSE
    DO nodo = 1, nodos
      sep(nodo) = -sep_anterior(nodo)
    
      IF (nodo == 1) THEN
        ! Separacion en frontera es 0.
      ELSE
        sep(nodo) = sep(nodo) + sep_actual(nodo - 1)
      END IF
  
      IF (nodo == nodos) THEN
        ! Separacion en frontera es 0.
      ELSE
        sep(nodo) = sep(nodo) + sep_actual(nodo + 1)
      END IF
    END DO
  END IF
  
  t = t + paso_t
  WRITE (*, '(I0)'), paso
  WRITE (*, '(F10.4)'), sep
  WRITE (*, *)
  
  IF (norma_vec_m(sep - sep_inicio, nodos) < eps) THEN
    pasos_periodo = paso
    PRINT *, "--------------------------------"
    PRINT *, "Posible paso de periodo: ", paso
    PRINT *, "--------------------------------"
  END IF
END DO

IF (pasos_periodo > 0) THEN
  WRITE (*, '("Frecuencia (Hz): "1F14.4)'), (1.0 / (pasos_periodo * paso_t))
END IF

! Guardar archivo con valores calculados.
OPEN (UNIT=2, FILE ='archB.dat', STATUS='REPLACE')
WRITE (2, '(2F20.8)'), a, 0.0
DO nodo = 1, nodos
  WRITE (2, '(2F20.8)'), a + nodo * h, sep(nodo)
END DO
WRITE (2, '(2F20.8)'), b, 0.0
CLOSE(2)

DEALLOCATE(v)
DEALLOCATE(sep)
DEALLOCATE(sep_inicio)
DEALLOCATE(sep_actual)
DEALLOCATE(sep_anterior)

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

! Calcula la norma vectorial maxima
FUNCTION norma_vec_m(v, n)
    INTEGER n, i
    REAL(8) :: norma_vec_m
    REAL(8), DIMENSION(n) :: v
    norma_vec_m = ABS(v(1))
    DO i = 2, n
        norma_vec_m = MAX(norma_vec_m, ABS(v(i)))
    END DO
END FUNCTION

! Funcion Condicion Inicial
FUNCTION f(x)
  REAL(8) f, x
  IF (x <= 20.0) THEN
    f = (3.0 * x) / 100.0
  ELSE
    f = (80.0 - x) / 100.0
  END IF
END FUNCTION

END PROGRAM
