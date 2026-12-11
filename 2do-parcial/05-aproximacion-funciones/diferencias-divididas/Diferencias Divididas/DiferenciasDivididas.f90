PROGRAM Newton_Diferencias_Divididas

IMPLICIT NONE

!Variables
!##############################################
INTEGER, PARAMETER :: N = 12 !Cantidad de Puntos
!##############################################
REAL(8), DIMENSION(0:N-1, 1:N) :: A !La fila 0 es la diferencia cero.
REAL(8), DIMENSION(0:N-1) :: V_DifDiv, P
REAL(8), DIMENSION(1:N) :: x, f
REAL(8) :: Punto_a_est

    !Programa Principal

    !Ingresamos los puntos
    CALL Puntos(N, x, f)

    CALL Arma_Matriz_DifDiv(A, N, x, f, V_DifDiv)
    CALL Dif_Divididas(P, V_DifDiv, N, x)
    WRITE(*,*) 'El Polinomio de Interpolación de Newton con Diferencias Divididas es:'
    CALL ImprimePolinomio(P, N)
    WRITE(*,*)
    
    !En el caso que querramos aproximar algún punto en el polinomio
    Punto_a_est = 50.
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

SUBROUTINE Arma_Matriz_DifDiv(A, N, x, f, V_DifDiv)

!Variables
REAL(8), DIMENSION(0:N-1, 1:N) :: A
REAL(8), DIMENSION(1:N) :: x, f
REAL(8), DIMENSION(0:N-1) :: V_DifDiv
INTEGER N, i, j

!Cuerpo
A = 0. !Inicializamos la matriz
V_DifDiv(0) = f(1)
DO i=1, N
    A(0,i) = f(i) !Cargamos la diferencia cero en la primer fila de la matriz.
END DO
WRITE(*,*) '                               Diferencias Divididas'
WRITE(*,*)
WRITE(*,'(A)', ADVANCE='NO') '    f(Xi)  '
DO i=1, N
    WRITE(*,'(F12.5)', ADVANCE='NO') f(i)
END DO
WRITE(*,*)
DO i=1, N-1  !Calculamos las N-1 diferencias (si hay N puntos entonces habrá N-1 diferencias)
    WRITE(*,'(A, I2, A)', ADVANCE='NO') '     D', i, '   '
    DO j=1, i
        WRITE(*,'(A)', ADVANCE='NO') '      '
    END DO
    DO j=1, N-i
        A(i,j) = (A(i-1,j+1) - A(i-1, j)) / (x(i+1) - x(1))
        WRITE(*,'(F12.5)', ADVANCE='NO') A(i,j)
    END DO
    WRITE(*,*)
    V_DifDiv(i) = A(i,1)  !Almacenamos las diferencias divididas en el vector.
END DO
WRITE(*,*)

WRITE(*,*) 'Diferencias         Divididas'
WRITE(*,*)
WRITE(*,'(A)', ADVANCE='NO') '    f(Xi)  '
WRITE(*,'(2F19.7)') V_DifDiv(0)
DO i=1, N-1
    WRITE(*,'(A, I2, A)', ADVANCE='NO') '     D', i, '   '
    WRITE(*,'(2F19.7)') V_DifDiv(i)
END DO
WRITE(*,*)

END SUBROUTINE Arma_Matriz_DifDiv

SUBROUTINE Dif_Divididas(P, V_DifDiv, N, x)

!Variables
REAL(8), DIMENSION(0:N-1) :: P, V_DifDiv, x, r !r será el vector que irá conteniendo los binomios multilpicados.
INTEGER N, i

!Cuerpo
P = 0.
P(0) = (-V_DifDiv(1) * x(0)) + V_DifDiv(0) !Preparamos el polinomio cargando los dos primeros términos de la fórmula
P(1) = V_DifDiv(1)
r = 0.
r(0) = -x(0)
r(1) = 1. 
DO i=2, N-1 !Vamos hasta N-1 que es la cantidad de términos del polinomio
    CALL Mult_Vec_Bin(N, i-1, r, -x(i-1)) !Vamos multiplicando r !La función llama con el opuesto, es decir, si tenemos X-1 debemos llamar con -1
    P = P +  r * V_DifDiv(i)
END DO

END SUBROUTINE Dif_Divididas

SUBROUTINE Mult_Vec_Bin(N, j, r, a)

!Variables
INTEGER N, i, j
REAL(8), DIMENSION(0:N-1) :: r, VAux
REAL(8) a

!Cuerpo
VAux = r
VAux = VAux * a
DO i=j, 0, -1 !Hacemos un corrimiento del vector, yendo de atrás hacia adelante para no pisar ningún dato.
    r(i+1) = r(i)
END DO
r(0) = 0.
r = r + VAux

END SUBROUTINE Mult_Vec_Bin

SUBROUTINE ImprimePolinomio(P, N)

!Variables
REAL(8), DIMENSION(0:N-1) :: P
integer N, i

!Cuerpo
DO i=N-1, 1, -1
    IF (P(i) /= 0 ) THEN
        WRITE(*,'(F15.9, A, I1, A)', ADVANCE='NO') P(i), 'x**', i, ' + ' !Escribimos todos los términos acompañados de x
    END IF
END DO
WRITE(*,'(F15.8, A, I1, A)', ADVANCE='NO') P(i) !Escribimos el término independiente

END SUBROUTINE ImprimePolinomio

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
