PROGRAM prog_edp_eliptica_sor
INTEGER n, m, i, j, nodo, nodos, iter, max_iter
REAL(8), PARAMETER :: PI = 3.1415926535897932
REAL(8) a, b, c, d, h, k, izquierda, derecha, tope, fondo, omega
REAL(8), ALLOCATABLE :: temp_ant(:), temp(:)

! Region R.
a = 0
b = 20
c = 0
d = 10

! Subdivisiones de R.
n = 300
m = 150

! Calculo los pasos.
h = (b - a) / n
k = (d - c) / m

! Condiciones de frontera (fijas)
izquierda = 10
derecha = 0
tope = 0
fondo = 0

if (.NOT.(h .EQ. k)) THEN
  PRINT *, "h y k son distintos! La formula usada asume que son iguales!"
END IF

! Crear vector temperatura.
nodos = (n - 1) * (m - 1)
ALLOCATE(temp(nodos))
ALLOCATE(temp_ant(nodos))
temp(:) = 0.0
omega = (2 + DSQRT(4.0 - (COS(PI/(m-1))+COS(PI/(n-1))) ** 2.0)) / 4.0
PRINT *, omega

! Resolver sistema iterativamente.
max_iter = 100
DO iter = 1, max_iter
  temp_ant = temp
  DO nodo = 1, nodos
    ! Convertir a coordenadas i, j para la condicion
    i = 1 + MOD(nodo - 1, n - 1)
    j = 1 + (nodo - 1) / (n - 1)
    temp(nodo) = temp_ant(nodo) - omega * temp_ant(nodo)

    ! Condicion de frontera.
    IF (i == 1) THEN
      temp(nodo) = temp(nodo) + omega * izquierda
    ELSE
      temp(nodo) = temp(nodo) + omega * temp_ant(nodo - 1)
    END IF
  
    IF (i == n - 1) THEN
      temp(nodo) = temp(nodo) + omega * derecha
    ELSE
      temp(nodo) = temp(nodo) + omega * temp_ant(nodo + 1)
    END IF
    
    IF (j == 1) THEN
      temp(nodo) = temp(nodo) + omega * fondo
    ELSE
      temp(nodo) = temp(nodo) + omega * temp_ant(nodo - (n - 1))
    END IF
    
    IF (j == m - 1) THEN
      temp(nodo) = temp(nodo) + omega * tope
    ELSE
      temp(nodo) = temp(nodo) + omega * temp_ant(nodo + (n - 1))
    END IF
    
    IF (nodo == 1) THEN
      PRINT *, temp(nodo)
    END IF
  END DO
END DO

! Graficar mapa.
OPEN (UNIT=2, FILE ='archA.dat', STATUS='REPLACE')

DO j = 0, m
  WRITE (2, '(3F30.12)'), a, c + j * k, izquierda
  
  IF (j == 0) THEN
    DO i = 1, n - 1
      WRITE (2, '(3F30.12)'), a + h * i, c, fondo
    END DO
  ELSE IF (j == m) THEN
    DO i = 1, n - 1
      WRITE (2, '(3F30.12)'), a + h * i, d, tope
    END DO
  ELSE
    DO nodo = 1 + (j-1) * (n-1), j * (n-1)
      i = 1 + MOD(nodo - 1, n - 1)
      WRITE (2, '(3F30.12)'), a + i * h, c + j * k, temp(nodo)
    END DO
  END IF
  
  WRITE (2, '(3F30.12)'), b, c + j * k, derecha
  WRITE (2, *)
END DO

CLOSE(2)

DEALLOCATE(temp)
DEALLOCATE(temp_ant)

! Generar Script GNUPLOT y mostrar archivo.
OPEN(UNIT=2, FILE ='script.p', STATUS='REPLACE')
WRITE(2, '(A)') 'set autoscale'
WRITE(2, '(A)') 'unset log'
WRITE(2, '(A)') 'unset label'
WRITE(2, '(A)') 'set title "Titulo"'
WRITE(2, '(A)') 'set xlabel "x"'
WRITE(2, '(A)') 'set ylabel "y"'
WRITE(2, '(A)') 'set pm3d map'
WRITE(2, '(A)') 'set nokey'
WRITE(2, '(A)') 'splot "archA.dat"'
CLOSE(2)

CALL SYSTEM ("gnuplot -persist 'script.p'")

CONTAINS

END PROGRAM
