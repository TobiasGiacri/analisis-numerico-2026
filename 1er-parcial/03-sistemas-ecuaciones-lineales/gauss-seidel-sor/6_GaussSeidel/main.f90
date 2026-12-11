PROGRAM prog_gauss_seidel

IMPLICIT NONE

! Constantes
INTEGER max_iteraciones
REAL(8) a(3, 3), b(3), x(3), tolerancia

! Programa
! LA MATRIZ DEBE SER ESTRICTA DIAGONALMENTE DOMINANTE PARA CONVERGER.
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

x(:) = 1

max_iteraciones = 100
tolerancia = 0.0001
CALL gauss_seidel(a, b, x, tolerancia, max_iteraciones)
PRINT *, x, " en ", max_iteraciones, " iteraciones."

! Subrutinas y funciones
CONTAINS

! Calcula la norma vectorial maxima
FUNCTION norma_vec_m(v)
  INTEGER i
  REAL(8) :: norma_vec_m
  REAL(8), DIMENSION(:) :: v
  norma_vec_m = ABS(v(1))
  DO i = 2, SIZE(v)
    norma_vec_m = MAX(norma_vec_m, ABS(v(i)))
  END DO
END FUNCTION

SUBROUTINE gauss_seidel(a, b, x, tol, max_iter)
  REAL(8), INTENT(IN), DIMENSION(:,:) :: a
  REAL(8), INTENT(IN), DIMENSION(:) :: b
  REAL(8), INTENT(INOUT), DIMENSION(:) :: x
  REAL(8), INTENT(INOUT) :: tol
  INTEGER, INTENT(INOUT) :: max_iter
  REAL(8) error
  INTEGER iter, n, i, j
  iter = 0
  error = tol
  n = SIZE(a, DIM=1)
  DO WHILE ((iter < max_iter) .AND. (tol <= error))
    DO i=1, n
      x(i) = b(i)
      DO j=1, i-1
        x(i) = x(i) - a(i,j) * x(j)
      END DO

      DO j=i+1, n
        x(i) = x(i) - a(i,j) * x(j)
      END DO

      x(i) = x(i) / a(i,i)
    END DO
    
    iter = iter + 1
    error = norma_vec_m(MATMUL(a,x) - b)
  ENDDO
  max_iter = iter
END SUBROUTINE gauss_seidel

END PROGRAM
