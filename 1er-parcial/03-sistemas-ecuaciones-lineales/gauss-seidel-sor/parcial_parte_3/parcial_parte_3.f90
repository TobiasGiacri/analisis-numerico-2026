PROGRAM EJ

USE Metodos_INDIRECTOS

IMPLICIT NONE

!Declaración de Varibles
REAL(8), ALLOCATABLE :: A(:,:), X(:), B(:)
REAL(8) tol
REAL(8) r(4)
INTEGER N, i, j, max_iter, opcion
LOGICAL loop

!Programa Principal
OPEN(UNIT=2, FILE='Sistema_de_Ecuaciones.txt', STATUS='OLD')
READ(2,*) N
ALLOCATE (A(N,N), X(N), B(N)) 
DO i=1, N
    DO j=1, N
        READ(2,'(F9.4)', ADVANCE='NO') A(i,j)
    END DO
    READ(2,'(F9.4)') B(i) !En el archivo estará la matriz ampliada, por lo tanto a lo último leemos la componente del vector B(i)
END DO
CLOSE(2) !Cierro el archivo, ya no lo utilizaré más.
WRITE(*,'(A, I2, A)') 'Ingrese las ', N ,' componentes iniciales del vector X.'
READ(*,'(F6.3)') X
WRITE(*,*) 'Ingrese la tolerancia máxima.'
READ(*,*) tol
WRITE(*,*) 'Ingrese el número máximo de iteraciones.'
READ(*,*) max_iter
loop = .true.

DO WHILE (loop)
    WRITE(*,*) 'Ingrese el método por el cual desea encontrar la solución del sistema de ecuaciones.'
    WRITE(*,*) '1. Gauss.'
    WRITE(*,*) '2. Gauss-Jordan.'
    WRITE(*,*) '3. Thomas.'
    WRITE(*,*) '4. Jacobi.'
    WRITE(*,*) '5. Gauss-Seidel.'
    WRITE(*,*) '0. Finalizar.'
    WRITE(*,*)
    WRITE(*,'(A)', advance='no') 'Opcion: '
    READ(*,*) opcion

    
    SELECT CASE (opcion)
    CASE(0)
        loop = .false.
    CASE(1)
        !CALL Gauss (Vec_i, CantEc, Ls, h, tol)
        loop = .false.
    CASE(2)
        !CALL Gauss-Jordan (Vec_i, CantEc, Ls, h, tol)
        loop = .false.
    CASE(3)
        !CALL Thomas (Vec_i, CantEc, Ls, h, tol)
        loop = .false.
    CASE(4)
        CALL Jacobi (A, X, B, tol, max_iter)
        loop = .false.
    CASE(5)
        CALL Gauss_Seidel (A, X, B, tol, max_iter)
        loop = .false.
    CASE DEFAULT
        WRITE(*,*) 'Opcion incorrecta.'
    END SELECT
END DO
CLOSE(2)
WRITE(*,'(A)') 'La solucion del sistema de ecuaciones es:'
DO i=1, N
    WRITE(*,'(A, I1, A, F9.4)') 'X', i, '=', X(i)
END DO
 Call residuo(A,X,B)

DEALLOCATE (A, X, B)
WRITE(*,'(A, I3)') 'El máximo número de iteraciones que se realizaron fue: ', max_iter

CONTAINS
 subroutine residuo (A,X,B)
REAL(8), DIMENSION(:,:) :: A
REAL(8), DIMENSION(:) :: B, X
r(1)=ABS(A(1,1)*X(1)+A(1,2)*X(2)+A(1,3)*X(3)+A(1,4)*X(4)-B(1))
r(2)=ABS(A(2,1)*X(1)+A(2,2)*X(2)+A(2,3)*X(3)+A(2,4)*X(4)-B(2))
r(3)=ABS(A(3,1)*X(1)+A(3,2)*X(2)+A(3,3)*X(3)+A(3,4)*X(4)-B(3))
r(4)=ABS(A(4,1)*X(1)+A(4,2)*X(2)+A(4,3)*X(3)+A(4,4)*X(4)-B(4))
     WRITE(*,*)'r1=',r(1)
     Write(*,*)'r2=',r(2)
     Write(*,*)'r3=',r(3)
     Write(*,*)'r4=',r(4)
 end subroutine    
     
END PROGRAM



