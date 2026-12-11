PROGRAM prog_edp_eliptica
  INTEGER n, m, i, j, nodo, nodos, max_iter
  REAL(8) a, b, c, d, h, k, tolerancia, izquierda, derecha, tope, fondo
  REAL(8), ALLOCATABLE :: matriz(:, :), temp(:), indep(:)

  ! Region R.
  a = 0
  b = 20
  c = 0
  d = 10

  ! Subdivisiones de R.
  n = 40
  m = 20

  ! Calculo los pasos.
  h = (b - a) / n
  k = (d - c) / m

  ! Condiciones de frontera (fijas)
  izquierda = 0
  derecha = 50
  tope = 0
  fondo = 0

  if (.NOT.(h .EQ. k)) THEN
    PRINT *, "h y k son distintos! La formula usada asume que son iguales!"
  END IF

  ! Crear matriz y vector solucion.
  nodos = (n - 1) * (m - 1)
  ALLOCATE(matriz(nodos, nodos))
  ALLOCATE(temp(nodos))
  ALLOCATE(indep(nodos))
  matriz(:, :) = 0.0
  temp(:) = 1.0
  indep(:) = 0.0

  ! Armar sistema.
  DO nodo = 1, nodos
    matriz(nodo, nodo) = 4.0

    ! Convertir a coordenadas i, j para la condicion
    i = 1 + MOD(nodo - 1, n - 1)
    j = 1 + (nodo - 1) / (n - 1)

    ! Condicion de frontera.
    IF (i == 1) THEN
      ! Condicion de Dirichlet
      indep(nodo) = indep(nodo) + izquierda
      ! Condicion de Neumann.
      ! matriz(nodo, nodo + 1) = matriz(nodo, nodo + 1) - 1.0
    ELSE
      matriz(nodo, nodo - 1) = matriz(nodo, nodo - 1) - 1.0
    END IF
    
    IF (i == n - 1) THEN
      ! Condicion de Dirichlet
      indep(nodo) = indep(nodo) + derecha
      ! Condicion de Neumann.
      ! matriz(nodo, nodo + 1) = matriz(nodo, nodo - 1) - 1.0
    ELSE
      matriz(nodo, nodo + 1) = matriz(nodo, nodo + 1) - 1.0
    END IF
      
    IF (j == 1) THEN
      ! Condicion de Dirichlet
      indep(nodo) = indep(nodo) + fondo
      ! Condicion de Neumann.
      ! matriz(nodo, nodo + (n - 1)) = matriz(nodo, nodo + (n - 1)) - 1.0
    ELSE
      matriz(nodo, nodo - (n - 1)) = matriz(nodo, nodo - (n - 1)) - 1.0
    END IF
    
    IF (j == m - 1) THEN
      ! Condicion de Dirichlet
      indep(nodo) = indep(nodo) + tope
      ! Condicion de Neumann.
      ! matriz(nodo, nodo - (n - 1)) = matriz(nodo, nodo - (n - 1)) - 1.0
    ELSE
      matriz(nodo, nodo + (n - 1)) = matriz(nodo, nodo + (n - 1)) - 1.0
    END IF
  END DO

  ! Resolver sistema.
  tolerancia = 0.00001
  max_iter = 250
  CALL gauss_seidel(matriz, indep, temp, tolerancia, max_iter)

  ! Graficar mapa.
  OPEN (UNIT=2, FILE ='archA.dat', STATUS='REPLACE')

  DO j = 0, m
    WRITE (2, '(3F20.8)'), a, c + j * k, izquierda
    
    IF (j == 0) THEN
      DO i = 1, n - 1
        WRITE (2, '(3F20.8)'), a + h * i, c, fondo
      END DO
    ELSE IF (j == m) THEN
      DO i = 1, n - 1
        WRITE (2, '(3F20.8)'), a + h * i, d, tope
      END DO
    ELSE
      DO nodo = 1 + (j-1) * (n-1), j * (n-1)
        i = 1 + MOD(nodo - 1, n - 1)
        WRITE (2, '(3F20.8)'), a + i * h, c + j * k, temp(nodo)
      END DO
    END IF
    
    WRITE (2, '(3F20.8)'), b, c + j * k, derecha
    WRITE (2, *)
  END DO

  CLOSE(2)

  DEALLOCATE(matriz)
  DEALLOCATE(temp)
  DEALLOCATE(indep)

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

  ! Resuelve el sistema de ecuaciones mediante Gauss-Seidel.
  ! La matriz debe ser estricta diagonalmente dominante!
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
