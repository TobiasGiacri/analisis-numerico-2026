PROGRAM prog_sistemas_ecuaciones_intersecciones

INTEGER, PARAMETER :: ecuaciones = 2
INTEGER max_iter
REAL(8) tolerancia, v(ecuaciones)
v(1) = -2.0
v(2) = 1.0
tolerancia = 0.00001
max_iter = 1000

CALL p_fijo_sist(v, ecuaciones, tolerancia, max_iter)
CALL newton_sist(v, ecuaciones, tolerancia, max_iter)
!CALL newton_mod_sist(v, ecuaciones, tolerancia, max_iter)
PRINT *, "La raiz esta posiblemente en ", v, "(Iteraciones ", max_iter, ")"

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

! Vector de funciones del sistema.
FUNCTION v_func(v, cant_ec)
  INTEGER cant_ec
  REAL(8) v(cant_ec), v_func(cant_ec)
  v_func(1) = 4 - v(1)*v(1) - v(2)*v(2)
  v_func(2) = 1 - exp(v(1)) - v(2)
END FUNCTION

! Vector de derivadas parciales del sistema. (SOLO USADO EN NEWTON MODIFICADO)
! Solo es necesario copiar la diagonal del Jacobbiano.
FUNCTION v_deriv(v, cant_ec)
  INTEGER cant_ec
  REAL(8) v(cant_ec), v_deriv(cant_ec)
  v_deriv(1) = -2 * v(1)
  v_deriv(2) = -1
END FUNCTION

! Jacobbiano del sistema. (Funcion por fila, derivadas parciales en cada variable por columna)
FUNCTION m_jacob(V, cant_ec)
  INTEGER cant_ec
  REAL(8) V(cant_ec), m_jacob(cant_ec, cant_ec)
  m_jacob(1,1) = -2 * V(1)
  m_jacob(1,2) = -2 * V(2)
  m_jacob(2,1) = -exp(V(1))
  m_jacob(2,2) = -1
END FUNCTION

SUBROUTINE p_fijo_sist(V, cant_ec, tol, max_iter)
  INTEGER cant_ec, iter, max_iter, pivote(cant_ec), info
  REAL(8) V(cant_ec), DV(cant_ec), J(cant_ec, cant_ec), tol, error

  ! Calcula la matriz Jacobiana
  J = m_jacob(V, cant_ec)
  
  ! Transforma la matriz Jacobiana en una matriz LU
  CALL DGETRF(cant_ec, cant_ec, J, cant_ec, pivote, info )
  
  ! Calcula la inversa de la matriz Jacobiana
  CALL DGETRI(cant_ec, J, cant_ec, pivote, DV, cant_ec, info )
  
  iter = 0
  error = 2 * tol
  DO WHILE ((error > tol) .AND. (iter < max_iter))
    ! Evalúa las funciones en el punto actual
    DV = v_func(V, cant_ec)
    
    ! Calcula los nuevos valores
    V = V - MATMUL(J, DV)
    
    ! Calcula el error
    error = norma_vec_m(DV, cant_ec)
    iter = iter + 1
  END DO
  
  max_iter = iter
END SUBROUTINE

SUBROUTINE newton_sist(V, cant_ec, tol, max_iter)
  INTEGER iter, max_iter, cant_ec, pivote(cant_ec), info
  REAL(8) V(cant_ec), DV(cant_ec), J(cant_ec, cant_ec)
  REAL(8) tol, error
  iter = 0
  error = 2 * tol
  DO WHILE ((error > tol) .AND. (iter < max_iter))
    ! Calcula la matriz Jacobiana
    J = m_jacob(V, cant_ec) 
    
    ! Evalúa las funciones en el punto actual
    DV = v_func(V, cant_ec) 
    
    ! Calcula el nuevo incremento DV
    CALL DGESV(cant_ec, 1, J, cant_ec, pivote, DV, cant_ec, info)
    
    ! Calcula los nuevos valores
    V = V - DV 
    
    !  Calcula el error
    error = norma_vec_m(DV, cant_ec)
    iter = iter + 1
  END DO
  
  max_iter = iter
END SUBROUTINE

SUBROUTINE newton_mod_sist(V, cant_ec, tol, max_iter)
  INTEGER iter, max_iter, cant_ec
  REAL(8) V(cant_ec), DV(cant_ec), tol, error
  iter = 0
  error = 2 * tol
  DO WHILE ((error > tol) .AND. (iter < max_iter))
    ! Evalúa las funciones en el punto actual y calcula los incrementos.
    DV = v_func(V, cant_ec) / v_deriv(V, cant_ec)
    
    ! Calcula los nuevos valores
    V = V - DV
    
    ! Calcula el error
    error = norma_vec_m(DV, cant_ec)
    iter = iter + 1
  END DO
  
  max_iter = iter
END SUBROUTINE

END PROGRAM
