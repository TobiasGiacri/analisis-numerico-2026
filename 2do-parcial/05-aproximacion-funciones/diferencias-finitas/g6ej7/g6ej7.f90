PROGRAM G6EJ7

IMPLICIT NONE

!Variables
!##############################################
INTEGER, PARAMETER :: N = 6 !Cantidad de Puntos
!##############################################
REAL(8), DIMENSION(0:N-1, 1:N) :: A !La fila 0 es la diferencia cero.
REAL(8), DIMENSION(0:N-1) :: V_Asc, V_Desc, P 
REAL(8), DIMENSION(1:N) :: x, f
REAL(8) x0, h, Punto_a_est, Punto_a_est2

	!Programa Principal

    !Ingresamos los puntos
    CALL Puntos(N, x, f)

    !Ingresamos el punto inicial y el espaciamiento entre los puntos
    x0 = 0.5
    h = 0.5

    CALL Arma_Matriz_Vectores(A, N, f, V_Asc, V_Desc)
    CALL Dif_Ascendentes(P, V_Asc, N, x0, h)
    WRITE(*,*) 'El Polinomio de Interpolación de Newton con Diferencias Ascendentes es:'
    CALL ImprimePolinomio(P, N)
    WRITE(*,*)
    
    !En el caso que querramos aproximar algún punto en el polinomio
    Punto_a_est = 1.28
    Punto_a_est2 = 2.3
    WRITE(*,'(A, F7.4, A, F13.8)') 'P(', Punto_a_est, ') = ', EvaluaPolinomio(P, N-1, Punto_a_est)
    WRITE(*,'(A, F7.4, A, F13.8)') 'P(', Punto_a_est2, ') = ', EvaluaPolinomio(P, N-1, Punto_a_est2)    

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

SUBROUTINE Arma_Matriz_Vectores(A, N, f, V_Asc, V_Desc)

!Variables
REAL(8), DIMENSION(0:N-1, 1:N) :: A
REAL(8), DIMENSION(1:N) :: f
REAL(8), DIMENSION(0:N-1) :: V_Asc, V_Desc
INTEGER N, i, j

!Cuerpo
A = 0. !Inicializamos la matriz
V_Asc(0) = f(1)
V_Desc(0) = f(N)
DO i=1, N
    A(0,i) = f(i) !Cargamos la diferencia cero en el vector
END DO
WRITE(*,*) 'Diferencias  Ascendentes                                     Descendentes'
WRITE(*,*)
WRITE(*,'(A)', ADVANCE='NO') '    f(Xi)  '
DO i=1, N
    WRITE(*,'(F12.5)', ADVANCE='NO') f(i)
END DO
WRITE(*,*)
DO i=1, N-1  !Calculamos las N-1 diferencias (si hay N puntos entonces habrá N-1 diferencias)
    WRITE(*,'(A, I2, A)', ADVANCE='NO') '    ', i, 'º    '
    DO j=1, i
        WRITE(*,'(A)', ADVANCE='NO') '      '
    END DO
    DO j=1, N-i
        A(i,j) = A(i-1,j+1) - A(i-1, j)
        WRITE(*,'(F12.5)', ADVANCE='NO') A(i,j)
    END DO
    WRITE(*,*)
    V_Asc(i) = A(i,1) !Almacenamos las diferencias ascendentes y descendentes en los vectores.
    V_Desc(i) = A(i, N-i)
END DO

WRITE(*,*) 'Diferencias        Ascendentes       Descendentes'
WRITE(*,*)
WRITE(*,'(A)', ADVANCE='NO') '    f(Xi)  '
WRITE(*,'(2F19.7)') V_Asc(0), V_Desc(0)
DO i=1, N-1
    WRITE(*,'(A, I2, A)', ADVANCE='NO') '    ', i, 'º    '
    WRITE(*,'(2F19.7)') V_Asc(i), V_Desc(i)
END DO
WRITE(*,*)

END SUBROUTINE Arma_Matriz_Vectores

SUBROUTINE Dif_Ascendentes(P, V_Asc, N, x0, h_orig)

!Variables
REAL(8), DIMENSION(0:N-1) :: V_Asc ,P, s
REAL(8) x0, h_orig, h_act
INTEGER N, i

!Cuerpo
P = 0.
P(0) = (-x0 * V_Asc(1) / h_orig) + V_Asc(0) !Preparamos el polinomio cargando los dos primeros términos de la fórmula
P(1) = V_Asc(1) / h_orig
h_act = h_orig * h_orig
s = 0.      !Cargamos el s inicial
s(0) = -x0
s(1) = 1.
DO i=2, N-1 !Vamos hasta N-1 que es la cantidad de términos del polinomio
    CALL Mult_Vec_Bin(N, i-1, s, -(x0 + (i-1) * h_orig)) !Vamos multiplicando s !La función llama con el opuesto, es decir, si tenemos X-1 debemos llamar con -1
    P = P + s * V_Asc(i) / (Factorial(i) * h_act)
    h_act = h_act * h_orig 
END DO

END SUBROUTINE Dif_Ascendentes

FUNCTION Factorial (x)

!Variables
REAL(8) Factorial
INTEGER x, i, aux

!Cuerpo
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

SUBROUTINE Mult_Vec_Bin(N, j, s, a)

!Variables
REAL(8), DIMENSION(0:N-1) :: s, VAux
REAL(8) a
INTEGER N, i, j

!Cuerpo
VAux = s
VAux = VAux * a
DO i=j, 0, -1 !Hacemos un corrimiento del vector, yendo de atrás hacia adelante para no pisar ningún dato.
    s(i+1) = s(i)
END DO
s(0) = 0.
s = s + VAux

END SUBROUTINE Mult_Vec_Bin

SUBROUTINE ImprimePolinomio(P, N)

!Variables
REAL(8), DIMENSION(0:N-1) :: P
integer N, i

!Cuerpo
DO i=N-1, 1, -1
    IF (P(i) /= 0 ) THEN
        WRITE(*,'(F20.9, A, I1, A)', ADVANCE='NO') P(i), 'x**', i, ' + ' !Escribimos todos los términos acompañados de x
    END IF
END DO
WRITE(*,'(F20.9, A, I1, A)', ADVANCE='NO') P(i) !Escribimos el término independiente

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
