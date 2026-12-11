!#######################################################################
!#                     Método de Splines Cúbicos                      #
!# Este programa resuelve la interpolación utilizando splines cúbicos. #
!# Los puntos dados son:                                               #
!# x: [8, 11, 15, 18, 22]                                              #
!# y: [5, 9, 10, 8, 7]                                                 #
!#######################################################################

PROGRAM Spline
  IMPLICIT NONE

  INTEGER, PARAMETER :: n = 5  ! Cantidad de puntos (modificado)
  REAL(8), ALLOCATABLE :: a(:), b(:), c(:), d(:), x(:), h(:)

  ! Asignar espacio a los arreglos
  ALLOCATE(a(0:n-1), b(0:n-1), c(0:n-1), d(0:n-1), x(0:n-1), h(0:n-1))

  ! Datos proporcionados
  x = [8.0, 11.0, 15.0, 18.0, 22.0]   ! Valores de x
  a = [5.0, 9.0, 10.0, 8.0, 7.0]     ! Valores de y

  ! Calcular las diferencias divididas h[i] = x[i+1] - x[i]
  CALL Formar_h(n, h, x)

  ! Resolver el sistema tridiagonal usando el método de Thomas
  CALL Thomas(n, c, h, a)

  ! Calcular los coeficientes b, d
  CALL Formar_b(n, a, c, h, b)
  CALL Formar_d(n, c, h, d)

  ! Imprimir los resultados
  CALL ImprimirCoeficientes(n, a, b, c, d, x)

CONTAINS

  ! Subrutina para calcular las diferencias h
  SUBROUTINE Formar_h(n, h, x)
    INTEGER n
    REAL(8) :: h(n-1), x(n)
    INTEGER i
    DO i = 0, n-2
      h(i) = x(i+1) - x(i)
    END DO
  END SUBROUTINE

  ! Subrutina de Thomas para resolver el sistema tridiagonal
  SUBROUTINE Thomas(n, c, h, a)
    INTEGER n
    REAL(8) :: c(n), h(n-1), a(n)
    INTEGER i
    c(0) = 0.0
    DO i = 1, n-2
      c(i) = (3.0 * (a(i+1) - a(i))) / h(i) - (a(i) - a(i-1)) / h(i-1)
    END DO
  END SUBROUTINE

  ! Subrutina para calcular los coeficientes b
  SUBROUTINE Formar_b(n, a, c, h, b)
    INTEGER n
    REAL(8) :: a(n), b(n), c(n), h(n-1)
    INTEGER i
    DO i = 0, n-2
      b(i) = (a(i+1) - a(i)) / h(i) - h(i) * (2.0 * c(i) + c(i+1)) / 3.0
    END DO
  END SUBROUTINE

  ! Subrutina para calcular los coeficientes d
  SUBROUTINE Formar_d(n, c, h, d)
    INTEGER n
    REAL(8) :: c(n), d(n), h(n-1)
    INTEGER i
    DO i = 0, n-2
      d(i) = (c(i+1) - c(i)) / (3.0 * h(i))
    END DO
  END SUBROUTINE

  ! Subrutina para imprimir los coeficientes
  SUBROUTINE ImprimirCoeficientes(n, a, b, c, d, x)
    INTEGER n
    REAL(8) :: a(n), b(n), c(n), d(n), x(n)
    INTEGER i
    PRINT *, 'Coeficientes de los Splines Cúbicos:'
    PRINT *, 'Intervalo    a     b     c     d'
    DO i = 0, n-2
      PRINT *, '[', x(i), ',', x(i+1), ']   ', a(i), ' ', b(i), ' ', c(i), ' ', d(i)
    END DO
  END SUBROUTINE

END PROGRAM Spline
