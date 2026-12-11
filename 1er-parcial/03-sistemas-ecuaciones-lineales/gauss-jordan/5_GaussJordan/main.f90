PROGRAM prog_gauss_jordan

IMPLICIT NONE

! Constantes
REAL(8) a(3, 3), b(3), amp(3, 4)

! Programa
! No debe haber 0s en la diagonal!
a(1, 1) = 2
a(1, 2) = 1
a(1, 3) = 0
b(1) = 8

a(2, 1) = 0
a(2, 2) = 2
a(2, 3) = 1
b(2) = 5

a(3, 1) = 1
a(3, 2) = 1
a(3, 3) = 2
b(3) = 7

amp = matriz_ampliada(a, b, 3, 1)
CALL solucion_gauss_jordan(amp)

PRINT *, "Las soluciones estan en las columnas de terminos independientes."
CALL escribir_matriz(amp)

! Subrutinas y funciones
CONTAINS

! Amplia una matriz nmxnm con otra de terminos independientes nmxm
! Dimensiones de retorno debe ser nm, nm+m
FUNCTION matriz_ampliada(mat, indep, nm, m)
  INTEGER, INTENT(IN) :: nm, m
  REAL(8), INTENT(IN) :: mat(nm, nm)
  REAL(8), INTENT(IN) :: indep(nm, m)
  REAL(8) :: matriz_ampliada(nm, nm + m)
  matriz_ampliada(1:nm, 1:nm) = mat(1:nm, 1:nm)
  matriz_ampliada(1:nm, nm+1:nm+m) = indep(1:nm, 1:m)
END FUNCTION

! Escribir Matriz a Pantalla
SUBROUTINE escribir_matriz(mat)
  INTEGER :: filas, columnas, i, j
  REAL(8), DIMENSION (:, :):: mat
  filas = SIZE(mat, DIM=1)
  columnas = SIZE(mat, DIM=2)

  DO i=1, filas
    DO j=1, columnas
      WRITE (*, '(1F8.4)', ADVANCE='NO') mat(i, j)
    END DO

    WRITE (*,*)
  END DO
END SUBROUTINE

! Resuelve el sistema de ecuaciones por Gauss-Jordan
! Modifica la matriz parametro
SUBROUTINE solucion_gauss_jordan(amp)
  INTEGER :: orden, t, fila
  REAL(8), DIMENSION (:, :):: amp
  orden = SIZE(amp, DIM=1)
  DO t=1, orden
    amp(t,t+1:) = amp(t,t+1:) / amp(t,t)
    amp(t,t) = 1.0
    DO fila=1, t -1
      amp(fila,t+1:) = amp(fila,t+1:) - amp(t,t+1:)*amp(fila,t)
      amp(fila,t) = 0.0
    ENDDO
    DO fila=t+1, orden
      amp(fila,t+1:) = amp(fila,t+1:) - amp(t,t+1:)*amp(fila,t)
      amp(fila,t) = 0.0
    ENDDO
  ENDDO
END SUBROUTINE

END PROGRAM
