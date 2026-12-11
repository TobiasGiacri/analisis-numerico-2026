MODULE Metodos_INDIRECTOS

IMPLICIT NONE

CONTAINS

SUBROUTINE Jacobi (A, X, B, tol, max_iter)

!Variables
REAL(8), DIMENSION(:,:) :: A
REAL(8), DIMENSION(:) :: B, X ! ¿Puede haber un ALLOCATABLE?
REAL(8), ALLOCATABLE :: XAnt(:)
REAL(8), INTENT(IN) :: tol
REAL(8) Error
INTEGER, INTENT(INOUT) :: max_iter
INTEGER N, iter, i, j
LOGICAL Bandera

!Cuerpo
Bandera = .true.
N = SIZE(A, DIM=1) !Tomamos la dimensión de la matriz
ALLOCATE (XAnt(N))
!ALLOCATE(A(N,N), X(N,N), B(N,N)) No se puede hacer esto, me borra toda la matriz
Error = 2 * tol
iter = 0
DO WHILE ((Error .GE. tol) .AND. (iter < max_iter))
    XAnt = X
    DO i=1, N
        X(i) = B(i)
        DO j=1, i-1
            X(i) = X(i) - A(i,j) * XAnt(j)
        END DO
        DO j=i+1, N
            X(i) = X(i) - A(i,j) * XAnt(j)
        END DO
        X(i) = X(i) / A(i,i)
    END DO
    iter = iter + 1
    Error = maxval(abs(matmul(A,X)-B))
    !AGREGADO
    IF ((Error < 0.0000001) .AND. Bandera) THEN
        WRITE(*,'(A, I3)') 'La primera iteracion que verifica que la norma del error ||r||M es menor que 10^-7 es la número ', iter
        Bandera = .false.
    END IF
    !AGREGADO
END DO
max_iter = iter ! En caso de que querramos saber el número de iteraciones que hubo (con esto podríamos saber por qué razón salió del ciclo)

END SUBROUTINE Jacobi

SUBROUTINE Gauss_Seidel (A, X, B, tol, max_iter)

!Variables
REAL(8), DIMENSION(:,:) :: A
REAL(8), DIMENSION(:) :: B, X
REAL(8), INTENT(IN) :: tol
REAL(8) Error
INTEGER, INTENT(INOUT) :: max_iter
INTEGER N, iter, i, j
LOGICAL Bandera

!Cuerpo
Bandera = .true.
N = SIZE(A, DIM=1) !Tomamos la dimensión de la matriz
Error = 2 * tol
iter = 0
DO WHILE ((Error .GE. tol) .AND. (iter < max_iter))
    DO i=1, N
        X(i) = B(i)
        DO j=1, i-1
            X(i) = X(i) - A(i,j) * X(j) !Cambias XAnt(j) por X(j), con esto se acelera la convergencia del método
        END DO
        DO j=i+1, N
            X(i) = X(i) - A(i,j) * X(j)
        END DO
        X(i) = X(i) / A(i,i)
        Write(*,'(2X,F9.4)') X(i)
    END DO
    iter = iter + 1
    !Ya no se podrá calcular el error a través del primer método
    Error = maxval(abs(matmul(A,X)-B))
    !AGREGADO
    IF ((Error < 0.0000001) .AND. Bandera) THEN
        WRITE(*,'(A, I3)') 'La primera iteracion que verifica que la norma del error ||r||M es menor que 10^-7 es la número ', iter
        Bandera = .false.
    END IF
    !AGREGADO
END DO
max_iter = iter ! En caso de que querramos saber el número de iteraciones que hubo (con esto podríamos saber por qué razón salió del ciclo)

END SUBROUTINE Gauss_Seidel

END MODULE
            

