PROGRAM G3EJ13A

USE Metodos_INDIRECTOS

IMPLICIT NONE

!Declaración de Varibles
REAL(8), ALLOCATABLE :: A(:,:), X(:), B(:)
REAL(8) tol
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
CALL SYSTEM("clear") !Limpiamos el buffer de cualquier caracter o número que haya quedado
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
    CALL SYSTEM("clear")
    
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
    WRITE(*,'(A, I1, A, F8.5)') 'X', i, '=', X(i)
END DO
DEALLOCATE (A, X, B)
WRITE(*,'(A, I3)') 'El máximo número de iteraciones que se realizaron fue: ', max_iter

CONTAINS

END PROGRAM

