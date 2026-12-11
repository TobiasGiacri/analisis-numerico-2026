MODULE Mod_Polinomios
    IMPLICIT NONE
CONTAINS
    SUBROUTINE ImprimePolinomio(P, N)
        REAL(8), DIMENSION(0:N), INTENT(INOUT) :: P
        INTEGER, INTENT(IN) :: N
        INTEGER i

        DO i = N, 1, -1
            IF (P(i) /= 0) THEN
				IF (P(i) < 0) THEN
				WRITE(*,'(F14.8, A, I1)', ADVANCE='NO') P(i), ' x^', i
                ELSE
                WRITE(*,'(A,F14.8, A, I1)', ADVANCE='NO') ' + ', P(i), ' x^', i
                end if
            END IF
        END DO
        IF (P(0) < 0) THEN
				WRITE(*,'(F14.8)', ADVANCE='NO') P(0)
        ELSE
                WRITE(*,'(A,F14.8)', ADVANCE='NO') ' + ', P(0)
        end if
        
        WRITE(*,*)
    END SUBROUTINE ImprimePolinomio

    SUBROUTINE Translacion_x(P, N, c)
        REAL(8), DIMENSION(0:N), INTENT(INOUT) :: P
        REAL(8), ALLOCATABLE, DIMENSION(:) :: PAux1
        REAL(8), INTENT(IN) :: c
        INTEGER, INTENT(IN) :: N
        INTEGER i, tope

        ALLOCATE(PAux1(0:N))
        PAux1 = P
        tope = N
        DO i = 0, N
            P(i) = EvaluaPolinomio(PAux1, tope, c) / Factorial(i)
            CALL Derivada(PAux1, tope)
        END DO
        DEALLOCATE(PAux1)
    END SUBROUTINE Translacion_x

    SUBROUTINE Derivada(P, N)
        REAL(8), DIMENSION(0:N), INTENT(INOUT) :: P
        INTEGER, INTENT(INOUT) :: N
        INTEGER i

        DO i = 0, N-1
            P(i) = P(i+1) * (i+1)
        END DO
        N = N - 1
    END SUBROUTINE Derivada

    FUNCTION EvaluaPolinomio(P, N, x)
        REAL(8), DIMENSION(0:N), INTENT(IN) :: P
        REAL(8), INTENT(IN) :: x
        REAL(8) Suma, EvaluaPolinomio
        INTEGER, INTENT(IN) :: N
        INTEGER i

        Suma = 0.0
        DO i = N, 1, -1
            Suma = (Suma + P(i)) * x
        END DO
        EvaluaPolinomio = Suma + P(0)
    END FUNCTION EvaluaPolinomio

    FUNCTION Factorial(x)
        REAL(8) Factorial
        INTEGER, INTENT(IN) :: x
        INTEGER i, aux

        IF (x == 0 .OR. x == 1) THEN
            Factorial = 1.0
        ELSE
            aux = 1
            DO i = 2, x
                aux = aux * i
            END DO
            Factorial = aux
        END IF
    END FUNCTION Factorial

    SUBROUTINE Muestra_Raices(P, Raices, N, tol)
        REAL(8), DIMENSION(0:N), INTENT(INOUT) :: P
        COMPLEX(8), DIMENSION(1:N), INTENT(INOUT) :: Raices
        REAL(8), INTENT(IN) :: tol
        INTEGER, INTENT(INOUT) :: N
        INTEGER i

        WRITE(*,'(A)', ADVANCE='NO') 'Raices del Polinomio P(x) = '
        call ImprimePolinomio(P, N)
        i = 1
        DO WHILE (i <= N)
            IF (IMAG(Raices(i)) == 0.0) THEN
                WRITE(*,'(A, I2, A, F10.5)') 'x', i, ' = ', REAL(Raices(i))
            ELSE IF (ABS(REAL(Raices(i))) <= tol) THEN
                WRITE(*,'(A, I2, A, F10.5, A, F10.5, A)') 'x', i, ' = ', IMAG(Raices(i)), ' i'
                i = i + 1
                WRITE(*,'(A, I2, A, F10.5, A, F10.5, A)') 'x', i, ' = ', IMAG(Raices(i)), ' i'
            ELSE
                WRITE(*,'(A, I2, A, F10.5, A, F10.5, A)') 'x', i, ' = ', REAL(Raices(i)), ' + ', IMAG(Raices(i)), ' i'
                i = i + 1
                WRITE(*,'(A, I2, A, F10.5, A, F10.5, A)') 'x', i, ' = ', REAL(Raices(i)), ' - ', ABS(IMAG(Raices(i))), ' i'
            END IF
            i = i + 1
        END DO
    END SUBROUTINE Muestra_Raices
END MODULE Mod_Polinomios
