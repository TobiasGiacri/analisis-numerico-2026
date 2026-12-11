PROGRAM Polinomio_Aproximante_por_Sistema

IMPLICIT NONE

!Variables
!##############################################
INTEGER, PARAMETER :: N = 5 !Cantidad de Puntos
!##############################################
REAL(8) A(0:N-1, 0:N)
REAL(8), DIMENSION(0:N-1) :: x, f, P

!Programa Principal

!Ingresamos los puntos
CALL Puntos(N, x, f)
CALL ArmaSistema(N, x, f, A)
CALL Gauss_Jordan(N, A, P)

WRITE(*,*) 'El Polinomio luego de resolver el sistema de ecuaciones lineales es:'
CALL ImprimePolinomio(P, N)

CONTAINS

SUBROUTINE Puntos(N, x, f)

!Variables
REAL(8), DIMENSION(0:N-1) :: x, f
INTEGER N, i

!Cuerpo
OPEN(UNIT=2, FILE='Puntos.txt', STATUS='OLD')
DO i=0, N-1
    READ(2,'(F12.5)', ADVANCE='NO') x(i)
    READ(2,'(F12.5)') f(i)
END DO
CLOSE(2)

END SUBROUTINE Puntos

SUBROUTINE ArmaSistema(N, x, f, A)

!Variables
REAL(8) A(0:N-1, 0:N)
REAL(8), DIMENSION(0:N-1) :: x, f
INTEGER N, i, j

!Cuerpo
WRITE(*,*) 'Sistema de Ecuaciones Lineales a resolver:'
DO i=0, N-1
    DO j=0, N-1
        A(i,j) = x(i)**j
        WRITE(*, '(F15.5)', ADVANCE='NO') A(i,j)
    END DO
    A(i,N) = f(i)
    WRITE(*, '(A)', ADVANCE='NO') '     |'
    WRITE(*, '(F15.5)') A(i,N)
END DO

END SUBROUTINE ArmaSistema

SUBROUTINE Gauss_Jordan(N, AA, X)

!Variable
REAL(8), INTENT(INOUT) :: AA(1:N,1:N+1)
REAL(8), INTENT(OUT) :: x(1:N)
INTEGER N, i, k
REAL(8) pivote

    DO k=1, N-1
        CALL Pivoteo(AA, k, N, pivote)
        AA(k,:)= AA(k,:) / pivote
        DO i = k+1, N
            AA(i,:) = AA(i,:) - (AA(k,:) * AA(i,k))
        END DO
    END DO
    
    CALL Pivoteo(AA, n, n, pivote)
    AA(N,:) = AA(N,:) / pivote
    DO k=1, N-1
        DO i=N-k, 1, -1
            AA(i,:) = AA(i,:) - (AA(n-k+1,:) * AA(i,n-k+1))
        END DO
    END DO
    DO i=1, N
        X(i) = AA(i,n+1)
    END DO
    
END SUBROUTINE Gauss_Jordan

SUBROUTINE Pivoteo(AA, k, N, pivote)

!Variables
REAL(8), DIMENSION(1:N, 1:N+1) :: AA
REAL(8), DIMENSION(N+1) :: aux
REAL(8) pivote
INTEGER N, i, k, filap
    
    pivote = AA(k,k)
    filap = k
    DO i=k+1, N
        IF (abs(AA(i,k)) > abs(pivote)) THEN
            pivote = AA(i,k)
            filap = i
        END IF
    END DO
    aux(:) = AA(k,:)
    AA(k,:) = AA(filap,:)
    AA(filap,:) = aux(:)

END SUBROUTINE Pivoteo

SUBROUTINE ImprimePolinomio(P, N)

!Variables
REAL(8), DIMENSION(0:N-1) :: P
integer N, i

!Cuerpo
DO i=N-1, 1, -1
    IF (P(i) /= 0 ) THEN
        WRITE(*,'(F13.9, A, I1, A)', ADVANCE='NO') P(i), 'x**', i, ' + ' !Escribimos todos los términos acompañados de x
    END IF
END DO
WRITE(*,'(F13.8, A, I1, A)', ADVANCE='NO') P(i) !Escribimos el término independiente

END SUBROUTINE ImprimePolinomio

END PROGRAM
