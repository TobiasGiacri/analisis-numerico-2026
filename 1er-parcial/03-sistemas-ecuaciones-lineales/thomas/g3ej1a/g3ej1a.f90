PROGRAM G3EJ1A

USE Metodos_DIRECTOS

IMPLICIT NONE

!Variables
REAL(8), ALLOCATABLE, DIMENSION(:,:) :: A, Inv_A, MatID
REAL(8), ALLOCATABLE, DIMENSION(:) :: X, B
INTEGER N, i, j, opcion
LOGICAL loop

    !Programa Principal
    OPEN(UNIT=2, FILE='Sistema_de_Ecuaciones.txt', STATUS='OLD')
    READ(2,*) N
    ALLOCATE (A(N,N), Inv_A(N,N), MatID(N,N), X(N), B(N)) 
    DO i=1, N
        DO j=1, N
            READ(2,'(F9.4)', ADVANCE='NO') A(i,j)
        END DO
        READ(2,'(F9.4)') B(i) !En el archivo estará la matriz ampliada, por lo tanto a lo último leemos la componente del vector B(i)
    END DO
    CLOSE(2) !Cierro el archivo, ya no lo utilizaré más.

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
        CASE DEFAULT
            WRITE(*,*) 'Opcion incorrecta.'
        END SELECT
    END DO
    IF (Opcion == 1 .OR. Opcion == 2 .OR. Opcion == 3 .OR. Opcion == 4) THEN
        WRITE(*,'(A)') 'La solucion del sistema de ecuaciones es:'
        DO i=1, N
            WRITE(*,'(A, I1, A, F10.5)') 'X', i, '=', X(i)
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

END PROGRAM
