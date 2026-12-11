PROGRAM prog_crout

IMPLICIT NONE

! Constantes
! M Ancho y alto de matriz
INTEGER, PARAMETER :: M = 5
REAL(8) a(M, M), b(M), x(M)

! Programa
! No debe haber ceros en la diagonal.
a(:,:) = 0
a(1, 1) = 2
a(1, 2) = 1

a(2, 1) = 5
a(2, 2) = 3
a(2, 3) = 4

a(3, 2) = 1
a(3, 3) = 2
a(3, 4) = 3

a(4, 3) = 5
a(4, 4) = 1
a(4, 5) = 3

a(5, 4) = 1
a(5, 5) = 2

b(1) = 9
b(2) = 37
b(3) = 23
b(4) = 22
b(5) = 6

CALL reduccion_crout(a, M)
CALL solucion_crout(x, a, b, M)
PRINT *, x

! Subrutinas y funciones
CONTAINS

! Reducción de una matriz por Crout
! Modifica la matriz parametro
SUBROUTINE reduccion_crout(mat, nm)
  REAL(8), DIMENSION(nm, nm) :: mat
  INTEGER :: fila, col, i, k, nm
  mat(1,2:) = mat(1,2:) / mat(1,1)

  DO i=2, nm
    ! Calcula la columna i
    DO fila=i, nm
      DO k=1,i-1
        mat(fila,i) = mat(fila,i) - mat(fila,k) * mat(k,i)
      END DO
    END DO

    ! Calcula fila i
    DO col=i+1, nm
      DO k=1,i-1
        mat(i, col) = mat(i,col) - mat(i,k) * mat(k,col)
      END DO

      mat(i,col) = mat(i,col) / mat(i,i)
    END DO
  END DO
END SUBROUTINE


! Solución para una matriz reducida con Crout
! Devuelve en x
SUBROUTINE solucion_crout(x, mat, b, nm)
  INTEGER i, k, nm
  REAL(8), DIMENSION(nm, nm) :: mat
  REAL(8), DIMENSION(nm) :: x, b, c

  ! Calcula el vector c
  c(1) = b(1) / mat(1,1)
  DO i=2, nm
    c(i) = b(i)
    DO k=1, i-1
      c(i) = c(i) - mat(i,k)*c(k)
    END DO
    c(i) = c(i) / mat(i,i)
  END DO

  ! Calcula la Solución
  x(nm) = c(nm)
  DO i=(nm-1), 1, -1
    x(i) = c(i)
    DO k=i+1, nm
      x(i) = x(i) - mat(i,k) * x(k)
    END DO
  END DO
END SUBROUTINE

END PROGRAM
