PROGRAM G3EJ7

USE Metodos_DIRECTOS

IMPLICIT NONE

!Variables
REAL(8), ALLOCATABLE, DIMENSION(:,:) :: A, Inv_A, MatID
REAL(8), ALLOCATABLE, DIMENSION(:) :: X, B
INTEGER N, i, j

    !Programa Principal
    OPEN(UNIT=2, FILE='Sistema_de_Ecuaciones.txt', STATUS='OLD')
    READ(2,*) N
    ALLOCATE (A(N,N), Inv_A(N,N), MatID(N,N), X(N), B(N)) 
    DO i=1, N
        DO j=1, N
            READ(2,'(F10.5)', ADVANCE='NO') A(i,j)
        END DO
        READ(2,'(F10.5)') B(i) !En el archivo estará la matriz ampliada, por lo tanto a lo último leemos la componente del vector B(i)
    END DO
    CLOSE(2) 

    WRITE(*,*) 'El sistema de ecuaciones lineales a resolver es el siguiente:'
    CALL MuestraMatrizAmpliada(N, A, B)
    CALL Gauss_Jordan(N, A, X, B)
    Inv_A = A
    CALL Inversa(N, Inv_A)
    WRITE(*,'(A,F15.5)') '||A|| = ', NormaM_Mat(A)
    WRITE(*,'(A,F15.5)') '||A^(-1)|| = ', NormaM_Mat(Inv_A)
    WRITE(*,'(A,F15.5)') 'El numero de condicion de la matriz es ', Num_Cond(N, A)
    WRITE(*,'(A)') 'La solucion del sistema de ecuaciones es:'
      DO i=1, N
          WRITE(*,'(A, I1, A, F15.8)') 'X', i, '=', X(i)
      END DO
    DEALLOCATE (A, Inv_A, MatID, X, B)
CONTAINS

END PROGRAM
