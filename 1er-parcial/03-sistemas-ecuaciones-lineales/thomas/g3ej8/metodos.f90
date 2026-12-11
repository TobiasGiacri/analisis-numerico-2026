MODULE Metodos_DIRECTOS

IMPLICIT NONE

CONTAINS

SUBROUTINE Gauss(N, A, X, B)

!Variables
REAL(8), DIMENSION(N,N), INTENT(INOUT) :: A
REAL(8), DIMENSION(N), INTENT(INOUT) :: B
REAL(8), DIMENSION(N), INTENT(OUT):: X
REAL(8) Suma, pivote
INTEGER N, i, j, k

    !PASO DE ELIMINACIÓN:

    !DO k=1, N-1
    !    DO i=k+1, N
    !        DO j=k+1, N
    !            A(i,j) = A(i,j) - (A(i,k) / A(k,k)) * A(k,j)
    !        END DO
    !        B(i)= B(i) - (A(i,k) / A(k,k)) * B(k)
    !    END DO
    !END DO

    DO k=1, N
        pivote = A(k,k)
        A(k,:) = A(k,:) / pivote
        B(k) = B(k) / pivote
        DO i=k+1, N
            DO j=k+1, N
                A(i,j) = A(i,j) - A(k,j) * A(i,k)
            END DO
            B(i) = B(i) - B(k) * A(i,k)
            A(i,k) = 0.
        END DO
    END DO

    !Sustitución Regresiva
    X(N) = B(N) / A(N,N)
    DO i=N-1, 1, -1
        Suma = 0.
        DO j=i+1, N
            Suma = Suma + A(i,j) * X(j)
        END DO
        X(i)= (B(i) - Suma) / A(i,i)
    END DO
        
END SUBROUTINE Gauss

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

SUBROUTINE Crout(N, A, X, B)

!Variable
REAL(8), DIMENSION(N,N), INTENT(INOUT) :: A
REAL(8), DIMENSION(N), INTENT(INOUT) :: B
REAL(8), DIMENSION(N) :: c
REAL(8), DIMENSION(N), INTENT(OUT):: X
REAL(8) Suma
INTEGER N, i, j, k
    
    k = 1
    DO WHILE(k<=N)
        DO i=k, N
            A(i,k) = A(i,k) - Sumatoria(N, A, i, k, k-1)
        END DO
        DO j=k+1, N
            A(k,j) = (A(k,j) - Sumatoria(N, A, k, j, k-1)) / A(k,k)
        END DO
        k = k+1
    END DO
        
    DO i=1, N
        Suma = 0.
        DO k=1, i-1
            Suma = Suma + A(i,k) * c(k)
        END DO
        c(i) = (B(i) - Suma) / A(i,i)
    END DO
    
    DO j=N, 1, -1
        Suma = 0.
        DO k=j+1, N
            Suma = Suma + A(j,k) * X(k)
        END DO
        X(j) = c(j) - Suma
    END DO  

END SUBROUTINE Crout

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

SUBROUTINE Thomas(N, A, X, B)

!Variables
REAL(8), DIMENSION(N,N) :: A
REAL(8), DIMENSION(N) :: d, u, l, X, B
INTEGER N, i

    l = 0.
    u = 0.
    !l(1) = 0.
    DO i=1, N-1
        l(i) = A(i+1,i)
        d(i) = A(i,i)
        u(i) = A(i,i+1)
    END DO
    d(N) = A(N,N)
    !u(N) = 0.
        
    !Etapa de Triangulación
    DO i=1, N-1
        u(i) = u(i) / d(i)
        B(i) = B(i) / d(i)
        d(i) = 1.
        d(i+1) = d(i+1) - l(i) * u(i)
        B(i+1) = B(i+1) - l(i) * B(i)
    END DO
    
    !Sustitución Regresiva
    X(N) = B(N) / d(N)
    DO i=N-1, 1, -1
        X(i) = B(i) - u(i) * X(i+1)
    END DO

END SUBROUTINE Thomas 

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

SUBROUTINE Error_Relativo(Error_Rel)

!Variables
REAL(8), ALLOCATABLE, DIMENSION(:) :: x, x_pert
REAL(8) :: Error_Rel
INTEGER :: N, i

    OPEN(UNIT=2, FILE='Error_Relativo.txt', STATUS='OLD')
    READ(2,*) N
    ALLOCATE (x(N), x_pert(N)) 
    DO i=1, N
        READ(2,'(F10.5)', ADVANCE='NO') x(i)
    END DO
    READ(2,*)
    DO i=1, N
        READ(2,'(F10.5)', ADVANCE='NO') x_pert(i)
    END DO
    CLOSE(2) !Cierro el archivo, ya no lo utilizaré más.
    
    Error_Rel = maxval(abs(x - x_pert)) / maxval(abs(x))
    
    DEALLOCATE(x, x_pert)

END SUBROUTINE Error_Relativo

FUNCTION Cota_B_pert(NumCond)

!Variables
REAL(8), ALLOCATABLE, DIMENSION(:) :: b, b_pert
REAL(8) :: NumCond, Cota_B_pert
INTEGER :: N, i

    OPEN(UNIT=2, FILE='Cota_b_pert.txt', STATUS='OLD')
    READ(2,*) N
    ALLOCATE (b(N), b_pert(N)) 
    DO i=1, N
        READ(2,'(F10.5)', ADVANCE='NO') b(i)
    END DO
    READ(2,*)
    DO i=1, N
        READ(2,'(F10.5)', ADVANCE='NO') b_pert(i)
    END DO
    CLOSE(2) !Cierro el archivo, ya no lo utilizaré más.
    
    Cota_B_pert = NumCond * (maxval(abs(b - b_pert)) / maxval(abs(b)))
    
    DEALLOCATE(b, b_pert)

END FUNCTION Cota_B_pert

FUNCTION Cota_A_pert(N, A, NumCond)

!Variables
REAL(8), DIMENSION(N,N) :: A
REAL(8), ALLOCATABLE, DIMENSION(:,:) :: A_pert
REAL(8) :: NumCond, Cota_A_pert
INTEGER :: N, i, j

    OPEN(UNIT=2, FILE='Cota_A_pert.txt', STATUS='OLD')
    READ(2,*) N
    ALLOCATE (A_pert(N, N)) 
    DO i=1, N
        DO j=1, N
            READ(2,'(F10.5)', ADVANCE='NO') A_pert(i,j)
        END DO
        READ(2,*)        
    END DO
    CLOSE(2) !Cierro el archivo, ya no lo utilizaré más.
    
    Cota_A_pert = NumCond * (NormaM_Mat(A - A_pert) / NormaM_Mat(A))
    
    DEALLOCATE(A_pert)    

END FUNCTION Cota_A_pert

FUNCTION Cota_AyB_pert(N, A, NumCond)

!Variables
REAL(8), DIMENSION(N,N) :: A
REAL(8), ALLOCATABLE, DIMENSION(:,:) :: A_pert
REAL(8), ALLOCATABLE, DIMENSION(:) :: b, b_pert
REAL(8) :: NumCond, Cota_AyB_pert, aux
INTEGER :: N, i, j

    !Leemos los b
    OPEN(UNIT=2, FILE='Cota_b_pert.txt', STATUS='OLD')
    READ(2,*) N
    ALLOCATE (b(N), b_pert(N)) 
    DO i=1, N
        READ(2,'(F10.5)', ADVANCE='NO') b(i)
    END DO
    READ(2,*)
    DO i=1, N
        READ(2,'(F10.5)', ADVANCE='NO') b_pert(i)
    END DO
    CLOSE(2) !Cierro el archivo, ya no lo utilizaré más.
    
    !Leemos la matriz perturbada, la original ya fue leída en el P.P.
    OPEN(UNIT=2, FILE='Cota_A_pert.txt', STATUS='OLD')
    READ(2,*) N
    ALLOCATE (A_pert(N, N)) 
    DO i=1, N
        DO j=1, N
            READ(2,'(F10.5)', ADVANCE='NO') A_pert(i,j)
        END DO
        READ(2,*)        
    END DO
    CLOSE(2) !Cierro el archivo, ya no lo utilizaré más.
    
    aux = NormaM_Mat(A - A_pert) / NormaM_Mat(A) !Este auxiliar contiene el cociente ||ΔA|| / ||A||
    
    Cota_AyB_pert = NumCond / (1. - NumCond * aux) * (maxval(abs(b - b_pert)) / maxval(abs(b)) + aux)
    
    DEALLOCATE(b, b_pert, A_pert)
    
END FUNCTION Cota_AyB_pert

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

