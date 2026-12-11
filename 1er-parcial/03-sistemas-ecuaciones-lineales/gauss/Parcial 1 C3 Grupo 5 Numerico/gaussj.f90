MODULE Metodos_DIRECTOS

IMPLICIT NONE

CONTAINS

SUBROUTINE Gauss_Jordan(N, A, X, B)

!Variable
REAL(8), DIMENSION(N,N), INTENT(INOUT) :: A
REAL(8), DIMENSION(N), INTENT(INOUT) :: B
REAL(8), DIMENSION(N), INTENT(OUT):: X
REAL(8) pivote
INTEGER N, i, j, k

    !Triangulación Inferior
    DO k=1, N
        CALL Pivoteo(A, B, k, N, pivote)
        A(k,:)= A(k,:) / pivote
        B(k) = B(k) / pivote
        DO i = k+1, N
            DO j=k+1, N
                A(i,j) = A(i,j) - A(k,j) * A(i,k)
            END DO
            B(i) = B(i) - B(k) * A(i,k)
            A(i,k) = 0.            
        END DO
    END DO
    
    !Triangulación Superior
    pivote = 1.
    A(N,:) = A(N,:) / pivote
    B(N) = B(N) / pivote
    DO k=N, 1, -1
        DO i=k-1, 1, -1
            DO j=i+1, k-1
                A(i,j) = A(i,j) - A(k,j) * A(i,k)
            END DO
            B(i) = B(i) - B(k) * A(i,k)
            A(i,k) = 0.
        END DO
    END DO
    
    !Sustitución Regresiva
    DO i=1, N
        X(i) = B(i)
    END DO
    
END SUBROUTINE Gauss_Jordan

SUBROUTINE Pivoteo(A, B, k, N, pivote)

!Variables
REAL(8), DIMENSION(N,N) :: A
REAL(8), DIMENSION(N) :: B, aux
REAL(8) pivote, auxB
INTEGER N, i, k, filap
    
    pivote = A(k,k)
    filap = k
    DO i=k+1, N
        IF (abs(A(i,k)) > abs(pivote)) THEN
            pivote = A(i,k)
            filap = i
        END IF
    END DO
    aux(:) = A(k,:)
    auxB = B(k)
    A(k,:) = A(filap,:)
    B(k) = B(filap)
    A(filap,:) = aux(:)
    B(filap) = auxB

END SUBROUTINE Pivoteo


FUNCTION Sumatoria(N, A, i, j, tope)

!Variables
REAL(8), DIMENSION(N,N) :: A
REAL(8) Sumatoria, Suma
INTEGER N, i, j, k, tope

    !Cuerpo
    Suma = 0.
    DO k=1, tope
        Suma = Suma + A(i,k) * A(k,j)
    END DO
    Sumatoria = Suma
 
END FUNCTION Sumatoria


SUBROUTINE Inversa(N, A)

!Variables
REAL(8), DIMENSION(N,N) :: A
REAL(8), ALLOCATABLE, DIMENSION(:,:) :: MatID
INTEGER N

    !Creamos la matriz identidad
    ALLOCATE(MatID(N,N))
    CALL CreaMatrizIdentidad(N, MatID)
    
    !Gauss Jordan para hallar la inversa de una matriz
    CALL Gauss_Jordan_Inversa(N, A, MatID)
    
    DEALLOCATE(MatID)
    
END SUBROUTINE Inversa

SUBROUTINE CreaMatrizIdentidad(N, MatID)

REAL(8), DIMENSION(N,N) :: MatID
INTEGER N, i

    MatID = 0.
    DO i=1, N
        MatID(i,i) = 1.
    END DO
    
END SUBROUTINE CreaMatrizIdentidad

SUBROUTINE Gauss_Jordan_Inversa(N, A, MatID)

!Variable
REAL(8), DIMENSION(N,N), INTENT(INOUT) :: A, MatID
REAL(8) pivote
INTEGER N, i, j, k

    !Triangulación Inferior
    DO k=1, N
        CALL Pivoteo_Inversa(A, MatID, k, N, pivote)
        A(k,:)= A(k,:) / pivote
        MatID(k,:) = MatID(k,:) / pivote
        DO i = k+1, N
            DO j=k+1, N
                A(i,j) = A(i,j) - A(k,j) * A(i,k)
            END DO
            MatID(i,:) = MatID(i,:) - MatID(k,:) * A(i,k)
            A(i,k) = 0.
        END DO
    END DO
        
    !Triangulación Superior
    pivote = 1.
    A(N,:) = A(N,:) / pivote
    MatID(N,:) = MatID(N,:) / pivote
    DO k=N, 1, -1
        DO i=k-1, 1, -1
            DO j=i+1, k-1
                A(i,j) = A(i,j) - A(k,j) * A(i,k)
            END DO
            MatID(i,:) = MatID(i,:) - MatID(k,:) * A(i,k)
            A(i,k) = 0.
        END DO
    END DO
        
    A = MatID !A la matriz A le asignamos su inversa
    
END SUBROUTINE Gauss_Jordan_Inversa

SUBROUTINE Pivoteo_Inversa(A, MatID, k, N, pivote)

!Variables
REAL(8), DIMENSION(N,N) :: A, MatID
REAL(8), DIMENSION(N) :: aux, aux2
REAL(8) pivote
INTEGER N, i, k, filap
    
    pivote = A(k,k)
    filap = k
    DO i=k+1, N
        IF (abs(A(i,k)) > abs(pivote)) THEN
            pivote = A(i,k)
            filap = i
        END IF
    END DO
    aux(:) = A(k,:)
    aux2(:) = MatID(k,:)
    A(k,:) = A(filap,:)
    MatID(k,:) = MatID(filap,:)
    A(filap,:) = aux(:)
    MatID(filap,:) = aux2(:)

END SUBROUTINE Pivoteo_Inversa

FUNCTION Num_Cond(N, A)

!Variables
REAL(8), DIMENSION(N,N) :: A, Inv_A
REAL(8) :: Num_Cond
INTEGER :: N
    
    Inv_A = A
    CALL Inversa(N, Inv_A)
    Num_Cond = NormaM_Mat(A) * NormaM_Mat(Inv_A)

END FUNCTION Num_Cond

FUNCTION NormaM_Mat (Mat)

!Varibles
REAL(8), DIMENSION(:,:) :: Mat
REAL(8) NormaM_Mat, Max_fil, suma
INTEGER N, i, j

    !Cuerpo
    N = SIZE(Mat, DIM=1)
    Max_fil = -9999
    suma = 0
    DO i= 1, N
        DO j=1, N
            suma = suma + abs(Mat(i,j))
        END DO
        IF (suma > Max_fil) THEN
            Max_fil = suma
        END IF
        suma = 0
    END DO
    NormaM_Mat = Max_fil

END FUNCTION NormaM_Mat

SUBROUTINE MuestraMatrizAmpliada(N, A, B)

!Variables
REAL(8), DIMENSION(N,N) :: A
REAL(8), DIMENSION(N) :: B
INTEGER N, i, j

    DO i=1, N
        DO j=1, N
            WRITE(*, '(F10.5)', ADVANCE='NO') A(i,j)
        END DO
        WRITE(*, '(A)', ADVANCE='NO') '     |'
        WRITE(*, '(F15.5)') B(i)
    END DO
    WRITE(*,*)

END SUBROUTINE MuestraMatrizAmpliada

SUBROUTINE MuestraMatriz(N, A)

!Variables
REAL(8), DIMENSION(N,N) :: A
INTEGER N, i, j

    DO i=1, N
        DO j=1, N
            WRITE(*, '(F25.20)', ADVANCE='NO') A(i,j)
        END DO
        WRITE(*,*)
    END DO

END SUBROUTINE MuestraMatriz

END MODULE

