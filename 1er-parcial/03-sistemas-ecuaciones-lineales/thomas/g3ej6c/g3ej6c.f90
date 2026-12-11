PROGRAM G3EJ8C

USE Metodos_DIRECTOS

IMPLICIT NONE

!Variables
REAL(8), ALLOCATABLE, DIMENSION(:,:) :: A, Inv_A, MatID
REAL(8), ALLOCATABLE, DIMENSION(:) :: X, B
REAL(8) Error_Rel, NumCond
INTEGER N, i, opcion
LOGICAL loop

    !Programa Principal
    
    !OPEN(UNIT=2, FILE='Sistema_de_Ecuaciones.txt', STATUS='OLD')
    !READ(2,*) N
    !ALLOCATE (A(N,N), Inv_A(N,N), MatID(N,N), X(N), B(N)) 
    !DO i=1, N
    !    DO j=1, N
    !        READ(2,'(F10.5)', ADVANCE='NO') A(i,j)
    !    END DO
    !    READ(2,'(F10.5)') B(i) !En el archivo estará la matriz ampliada, por lo tanto a lo último leemos la componente del vector B(i)
    !END DO
    !CLOSE(2) !Cierro el archivo, ya no lo utilizaré más.
    
    !En el caso de tener una matriz de Hilbert
    N = 5
    ALLOCATE (A(N,N), Inv_A(N,N), MatID(N,N), X(N), B(N))
    CALL Hilbert(A)
    B = 0.

    WRITE(*,*) 'El sistema de ecuaciones lineales a resolver es el siguiente:'
    CALL MuestraMatrizAmpliada(N, A, B)
    loop = .TRUE.
    !CALL SYSTEM("clear") !Limpiamos el buffer de cualquier caracter o número que haya quedado
    DO WHILE (loop)
        WRITE(*,*) 'Ingrese el método por el cual desea encontrar la solución del sistema de ecuaciones.'
        WRITE(*,*) '1. Gauss.'
        WRITE(*,*) '2. Gauss-Jordan.'
        WRITE(*,*) '3. Factorización de Crout.'
        WRITE(*,*) '4. Thomas.'
        WRITE(*,*) '5. Inversa de la Matriz.'
        WRITE(*,*) '6. Número de Condición de la Matriz.'
        WRITE(*,*) '7. Error Relativo.'
        WRITE(*,*) '8. Cota teórica del error relativo con perturbación sólo en b.'
        WRITE(*,*) '9. Cota teórica del error relativo con perturbación sólo en A.'
        WRITE(*,*) '10. Cota teórica del error relativo con perturbación en A y b.'
        WRITE(*,*) '0. Finalizar.'
        WRITE(*,*)
        WRITE(*,'(A)', advance='NO') 'Opcion: '
        READ(*,*) opcion

        
        SELECT CASE (opcion)
        CASE(0)
            loop = .false.
        CASE(1)
            CALL Gauss(N, A, X, B)
            loop = .false.
        CASE(2)
            CALL Gauss_Jordan(N, A, X, B)
            loop = .false.
        CASE(3)
            CALL Crout(N, A, X, B)
            loop = .false.
        CASE(4)
            CALL Thomas(N, A, X, B)
            loop = .false.
        CASE(5)
            Inv_A = A
            CALL Inversa(N, Inv_A)
            loop = .false.
        CASE(6)
            Inv_A = A
            CALL Inversa(N, Inv_A)
            WRITE(*,'(A,F15.5)') '||A|| = ', NormaM_Mat(A)
            WRITE(*,'(A,F15.5)') '||A⁻¹|| = ', NormaM_Mat(Inv_A)
            WRITE(*,'(A,F15.5)') 'El número de condición de la matriz es ', Num_Cond(N, A)
            loop = .false.
        CASE(7)
            CALL Error_Relativo(Error_Rel)
            WRITE(*,'(A,F10.5)') 'El error relativo es ', Error_Rel
            loop = .false.
        CASE(8)
            NumCond = Num_Cond(N, A)
            WRITE(*,'(A,F10.5)') 'La cota teórica de error relativo estando solo b perturbado es ', Cota_B_pert(NumCond)
            loop = .false.
        CASE(9)
            NumCond = Num_Cond(N, A)
            WRITE(*,'(A,F10.5)') 'La cota teórica de error relativo estando solo A perturbado es ', Cota_A_pert(N, A, NumCond)
            loop = .false.
        CASE(10)
            NumCond = Num_Cond(N, A)
            WRITE(*,'(A,F10.5)') 'La cota teórica de error relativo estando A y b perturbados es ', Cota_AyB_pert(N, A, NumCond)
            loop = .false.
        CASE DEFAULT
            WRITE(*,*) 'Opcion incorrecta.'
        END SELECT
    END DO
    IF (Opcion == 1 .OR. Opcion == 2 .OR. Opcion == 3 .OR. Opcion == 4) THEN
        WRITE(*,'(A)') 'La solucion del sistema de ecuaciones es:'
        DO i=1, N
            WRITE(*,'(A, I1, A, F15.8)') 'X', i, '=', X(i)
        END DO
    ELSE IF (Opcion == 5) THEN
        WRITE(*,*) 'La matriz inversa es la siguiente:'
        CALL MuestraMatriz(N, Inv_A)
        WRITE(*,*) 'La matriz residuo es:'
        CALL CreaMatrizIdentidad(N, MatID)
        A = MATMUL(A, Inv_A) - MatID
        CALL MuestraMatriz(N, A)
    END IF
    
    DEALLOCATE (A, Inv_A, MatID, X, B)

CONTAINS

SUBROUTINE Hilbert(A)

!Variables
REAL(8), DIMENSION(:,:) :: A
INTEGER :: N, i, j

    N = SIZE(A, 1)
    DO i=1, N
        DO j=1, N
            A(i,j) = 1./(i+j-1.)
        END DO
    END DO

END SUBROUTINE Hilbert

END PROGRAM

