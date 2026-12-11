MODULE Mod_QD
    USE Mod_Polinomios
    IMPLICIT NONE
CONTAINS
    SUBROUTINE QD(P, Raices, N, tol, max_iter)
        REAL(8), DIMENSION(0:N), INTENT(INOUT) :: P
        REAL(8), DIMENSION(0:N) :: e
        REAL(8), DIMENSION(1:N) :: q, q_ant
        REAL(8), INTENT(IN) :: tol
        REAL(8) u, v, Error
        COMPLEX(8), DIMENSION(1:N), INTENT(INOUT) :: Raices
        COMPLEX(8) c1, c2
        INTEGER, INTENT(IN) :: N, max_iter
        INTEGER i, iter

        q = 0.0
        q(1) = -P(N-1) / P(N)
        e(0) = 0.0
        e(N) = 0.0
        DO i = 1, N-1
            e(i) = P(N-i-1) / P(N-i)
        END DO

        iter = 0
        Error = 2.0 * tol
        OPEN(2, FILE='Tabla.txt')
        WRITE(*,'(A)', ADVANCE='NO') 'Iteracion e0 '
        DO i = 1, N
            WRITE(*,'(A, I1, A, I1, A)', ADVANCE='NO') 'q', i, ' e', i, ' '
        END DO
        WRITE(*,*)
        WRITE(2,'(A)', ADVANCE='NO') 'Iteracion e0 '
        DO i = 1, N
            WRITE(2,'(A, I1, A, I1, A)', ADVANCE='NO') 'q', i, ' e', i, ' '
        END DO
        WRITE(2,*)

        DO WHILE (Error >= tol .AND. iter <= max_iter)
            WRITE(*,'(I5, A)', ADVANCE='NO') iter, ' '
            DO i = 1, N
                WRITE(*,'(F22.6)', ADVANCE='NO') q(i)
            END DO
            WRITE(*,*)
            DO i = 0, N
                WRITE(*,'(F22.6)', ADVANCE='NO') e(i)
            END DO
            WRITE(*,*)
            WRITE(2,'(I5, A)', ADVANCE='NO') iter, ' '
            DO i = 1, N
                WRITE(2,'(F22.6)', ADVANCE='NO') q(i)
            END DO
            WRITE(2,*)
            DO i = 0, N
                WRITE(2,'(F22.6)', ADVANCE='NO') e(i)
            END DO
            WRITE(2,*)
            q_ant = q
            DO i = 1, N
                q(i) = e(i) - e(i-1) + q(i)
            END DO
            DO i = 1, N-1
                e(i) = (q(i+1) / q(i)) * e(i)
            END DO
            Error = MAXVAL(ABS(e))

            iter = iter + 1
        END DO

        WRITE(*,*)
        DO i = 0, N-1
                    
            IF (ABS(e(i)) > tol) THEN
                u = q(i) + q(i+1)
                v = q_ant(i) * q(i+1)
                v = -v
                CALL Bairstow(P, N, u, v, tol)
                CALL Resolvente(-u, -v, c1, c2)
                Raices(i) = c1
                Raices(i+1) = c2
            ELSE
                Raices(i+1) = DCMPLX(q(i+1), 0.0)
            END IF
        END DO
        CLOSE(2)
    END SUBROUTINE QD

    SUBROUTINE Bairstow(A, N, u, v, tol)
        REAL(8), DIMENSION(0:N), INTENT(INOUT) :: A
        REAL(8), INTENT(INOUT) :: u, v
        REAL(8), INTENT(IN) :: tol
        REAL(8) q, q_ant1, q_ant2, p, p_ant1, p_ant2, p_ant3, h, k, Error
        INTEGER, INTENT(IN) :: N
        INTEGER i

        Error = 2.0 * tol
        DO WHILE (Error >= tol)
            q_ant1 = 0.0
            q_ant2 = 0.0
            p_ant1 = 0.0
            p_ant2 = 0.0
            DO i = N, 1, -1
                q = A(i) + u * q_ant1 + v * q_ant2
                q_ant2 = q_ant1
                q_ant1 = q
                p = q + u * p_ant1 + v * p_ant2
                p_ant3 = p_ant2
                p_ant2 = p_ant1
                p_ant1 = p
            END DO
            q = A(0) + u * q_ant1 + v * q_ant2
            h = (q * p_ant3 - q_ant1 * p_ant2) / (p_ant2**2 - p_ant1 * p_ant3)
            k = (q_ant1 * p_ant1 - q * p_ant2) / (p_ant2**2 - p_ant1 * p_ant3)
            u = u + h
            v = v + k
            IF (ABS(q) > ABS(q_ant1)) THEN
                Error = ABS(q)
            ELSE
                Error = ABS(q_ant1)
            END IF
        END DO
    END SUBROUTINE Bairstow

    SUBROUTINE Resolvente(b, c, c1, c2)
        REAL(8) a
        REAL(8), INTENT(IN) :: b, c
        COMPLEX(8) disc
        COMPLEX(8), INTENT(OUT) :: c1, c2

        a = 1.0
        disc = b**2 - 4.0 * a * c
        c1 = (-b + SQRT(disc)) / (2.0 * a)
        c2 = (-b - SQRT(disc)) / (2.0 * a)
        WRITE(*,*) 'Raices calculadas por el metodo de Bairstow'
        WRITE(*,*) c1, c2
        WRITE(*,*)
    END SUBROUTINE Resolvente
END MODULE Mod_QD
