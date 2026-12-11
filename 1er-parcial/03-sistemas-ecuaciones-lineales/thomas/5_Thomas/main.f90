PROGRAM prog_gauss_jordan

IMPLICIT NONE

! Constantes
! M Ancho y alto de matriz
! I Cantidad de sistemas a resolver
INTEGER, PARAMETER :: M = 5, I = 1
REAL(8) a(M, M), b(M, I), x(M, I), u(M), d(M), l(M)

! Programa
! Solo para matrices tri-diagonales.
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

b(1, 1) = 9
b(2, 1) = 37
b(3, 1) = 23
b(4, 1) = 22
b(5, 1) = 6

CALL vectores_tri_diagonales(a, u, d, l, M)
CALL solucion_thomas(x, u, d, l, b, M, I)
PRINT *, x

! Subrutinas y funciones
CONTAINS


! Devuelve los vectors u, d, y l para metodos que utilizan matrices
! tri-diagonales. Modifica los 3 parametros pasados.
SUBROUTINE vectores_tri_diagonales(mat, u_out, d_out, l_out, nm)
  INTEGER :: i, nm
  REAL(8), DIMENSION(nm, nm) :: mat
  REAL(8), DIMENSION(nm) :: u_out, d_out, l_out
  d_out(1) = mat(1, 1)
  d_out(nm) = mat(nm, nm)
  l_out(1) = 0.0
  l_out(nm) = mat(nm, nm-1)
  u_out(1) = mat(1, 2)
  u_out(nm) = 0.0
  DO i=2, nm-1
    d_out(i) = mat(i, i)
    l_out(i) = mat(i, i-1)
    u_out(i) = mat(i, i+1)
  END DO
END SUBROUTINE

! Metodo de Thomas para matrices Tri-Diagonales
! Devuelve matriz en b, dimensiones de term indep
SUBROUTINE solucion_thomas(b, u_orig, d_orig, l_orig, term_indep, nm, m)
  INTEGER  nm, m, i
  REAL(8), DIMENSION(:,:), INTENT(IN) :: term_indep
  REAL(8), DIMENSION(:), INTENT(IN) :: u_orig, d_orig, l_orig
  REAL(8), DIMENSION(nm, m) :: b
  REAL(8), DIMENSION(nm) :: u, d, l

  u = u_orig
  d = d_orig
  l = l_orig
  b = term_indep

  DO i=1, nm-1
    u(i) = u(i) / d(i)
    b(i,:) = b(i,:) / d(i)
    d(i) = 1.0
    d(i+1) = d(i+1) - l(i+1)*u(i)
    b(i+1,:) = b(i+1,:) - l(i+1)*b(i,:)
    l(i+1) = 0.0
  ENDDO

  ! Obtencion de la Solución
  b(nm,:) = b(nm,:)/d(nm)
  DO i=nm-1, 1, -1
    b(i,:) = b(i,:) - u(i)*b(i+1,:) / d(i)
  END DO
END SUBROUTINE

END PROGRAM
