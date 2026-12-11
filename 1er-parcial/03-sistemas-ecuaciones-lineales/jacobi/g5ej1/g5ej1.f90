PROGRAM PUNTO1
IMPLICIT NONE
INTEGER,PARAMETER::n=4
REAL(8) B(n), X(n),TOL
INTEGER MAX_ITER,A(n,n)

MAX_ITER=100
tol=0.0000001
!VALOR SEMILLA
X=0

!LEE ARCHIVOS
OPEN (UNIT=2, FILE='MAT.TXT')
CALL LeeMatriz(A,n)
CLOSE (2, STATUS='KEEP')
OPEN (UNIT=3, FILE='VEC.TXT')
CALL LeeVec(B,n)
CLOSE (3, STATUS='KEEP')

!RESUELVE SISTEMA
CALL JACOBI(A, B, X, tol, max_iter,n)

WRITE(*,*)X

CONTAINS

!LEE MATRIZ
SUBROUTINE LeeMatriz(A,n)
 INTEGER n,i,j,A(n,n)
 do i=1,n
  do j=1,n 
   READ(2,'(I4)',advance='NO')A(i,j) !VER FORMATO AL CAMBIAR ARCHIVO
  end do
  READ(2,'(X)')
 end do
END SUBROUTINE

!LEE VEC
SUBROUTINE LeeVec(B,n)
 REAL(8) B(n)
 INTEGER n,i
 do i=1,n
  READ(3,'(F6.1)',advance='NO')B(i)
 end do
END SUBROUTINE

!METODO JACOBI
SUBROUTINE jacobi(A, B, X, tol, max_iter,n)
 INTEGER iter, n, i, j, MAX_ITER,A(:,:)
 REAL(8) X(:), TOL, error, x_ant(n), B(:)
 iter = 0
 error = tol
 DO WHILE ((iter < max_iter) .AND. (tol <= error))
  x_ant = x
  DO i=1, n
   x(i) = b(i)
   DO j=1, i-1
    x(i) = X(i) -A(i,j) * x_ant(j)
   END DO
   DO j=i+1, n
    x(i) = X(i) - A(i,j) * x_ant(j)
   ENDDO
   X(i) = X(i) / A(i,i)
  END DO
  iter = iter + 1
  ! Calcula el error como la norma de la diferencia
  ! de dos iterados sucesivos
  error = MAXVAL(ABS(x_ant - X)) !O error = MAXVAL(ABS(MATMUL(a,x) - b)) O otra forma explicada en el apunte...
 END DO
 max_iter = iter
END SUBROUTINE

END PROGRAM
