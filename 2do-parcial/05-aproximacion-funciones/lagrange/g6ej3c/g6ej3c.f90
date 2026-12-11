PROGRAM G6EJ3C

IMPLICIT NONE

!Variables
!##############################################
INTEGER, PARAMETER :: N = 5  !Cantidad de Puntos, cambio n respecto al ej a
!##############################################
REAL(8), DIMENSION(0:N-1) :: x, f, P
REAL(8) :: Punto_a_est, Derivada

    !Programa Principal

    !Ingresamos los puntos, previamente habiendo definido el N correctamente
    CALL Puntos(N, x, f)
    
    CALL Poli_Lagrange(N, x, f, P)
    WRITE(*,*) 'El Polinomio de Lagrange luego de aplicar interpolación es:'
    CALL ImprimePolinomio(P, N)
    
    !En el caso que querramos calcular el error estimado en un punto determinado y teniendo como dato el valor de la derivada
    Punto_a_est = 0.6
    Derivada = -0.26
    WRITE(*,*)
    WRITE(*,'(A, F7.4, A)', ADVANCE='NO') 'El error estimado en la interpolacion de Lagrange en el punto x = ', Punto_a_est, ' es '
    WRITE(*,'(F13.8)') Error_estimado(x, N-1, Punto_a_est, Derivada)
    
    !En el caso que querramos aproximar algún punto en el polinomio
    Punto_a_est = 0.6
    WRITE(*,'(A, F7.4, A, F13.8)') 'P(', Punto_a_est, ') = ', EvaluaPolinomio(P, N-1, Punto_a_est)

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

SUBROUTINE Poli_Lagrange(N, x, f, P)

!Variables
REAL(8), DIMENSION(0:N-1) :: x, f, P, L
REAL(8) denom
INTEGER N, i, j, k

!Cuerpo
P = 0.
DO k=0, N-1
    L = 0.
    L(0) = 1.
    j = 1 ! Tamaño real del polinomio hasta el momento
    denom = 1.
    DO i=0, N-1
        IF (k /= i) THEN
            CALL Mult_Vec_Bin(N, j-1, L, -x(i)) !Llamo con j-1 que será el indice de la última componente a mover (todas las anteriores se moverán también)
            denom = denom * (x(k) - x(i)) 
            j = j + 1
        END IF
    END DO
    L = L * f(k) / denom
    P = P + L
END DO

END SUBROUTINE Poli_Lagrange

SUBROUTINE Mult_Vec_Bin(N, j, L, a)

!Variables
REAL(8), DIMENSION(0:N-1) :: L, VAux
REAL(8) a
INTEGER N, i, j

!Cuerpo
VAux = L
VAux = VAux * a
DO i=j, 0, -1 !Hacemos un corrimiento del vector, yendo de atrás hacia adelante para no pisar ningún dato.
    L(i+1) = L(i)
END DO
L(0) = 0.
L = L + VAux

END SUBROUTINE Mult_Vec_Bin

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

FUNCTION Error_estimado(x, N, Punto_a_est, Derivada)

!Variables
REAL(8), DIMENSION(0:N) :: x
REAL(8) :: Punto_a_est, Derivada, Producto, Error_estimado
INTEGER :: N, i

    Producto = 1.
    DO i=0, N
        Producto = Producto * (Punto_a_est - x(i))
    END DO
    Error_estimado = Producto * Derivada / Factorial(N+1)

END FUNCTION Error_estimado

FUNCTION Factorial(x)

REAL(8) Factorial
INTEGER, INTENT(IN) :: x
INTEGER :: i, aux

    IF (x == 0 .OR. x==1) THEN
        Factorial = 1.
    ELSE 
        aux = 1
        DO i=2, x
           aux = aux * i
        END DO
    Factorial = aux
    END IF

END FUNCTION Factorial

FUNCTION EvaluaPolinomio(P, N, x)

REAL(8), DIMENSION(0:N), INTENT(IN) :: P
REAL(8), INTENT(IN) :: x 
REAL(8) Suma, EvaluaPolinomio
INTEGER, INTENT(IN) :: N
INTEGER :: i

    Suma = 0.
    DO i=N, 1, -1
        Suma = (Suma + P(i)) * x
    END DO
    EvaluaPolinomio = Suma + P(0)

END FUNCTION EvaluaPolinomio

END PROGRAM

