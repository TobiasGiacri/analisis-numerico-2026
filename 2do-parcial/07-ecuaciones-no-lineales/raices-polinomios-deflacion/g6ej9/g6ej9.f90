PROGRAM G6EJ9

IMPLICIT NONE

!Variables
!###########################
INTEGER, PARAMETER :: M = 17   !M es la cantidad de puntos, una constante siempre.
!###########################
REAL(8), ALLOCATABLE :: Mat(:,:), A(:), B(:), x(:), f(:), Vec(:) !El sistema es Mat x A = B
CHARACTER Opcion
INTEGER N, Orden

!Programa Principal
Opcion = 's' 
N = 0
DO WHILE (Opcion == 's')
    N = N + 1
    Orden = 2 * N
    ALLOCATE(Mat(0:N,0:N), A(0:N), B(0:N), x(M), f(M), Vec(0:Orden))
    CALL Puntos(M, x, f)
    CALL GeneraSumatorias(Orden, M, Vec, x) 
    CALL Arma_Matriz(N, Mat, Vec)
    CALL Arma_Terminos_Ind(N, B, x, f)
    WRITE(*,*) 'El Sistema Normal a resolver es el siguiente:'
    CALL MuestraMatrizAmpliada(Mat, B, N)
    CALL Gauss (Mat, B, A)
    WRITE(*,'(A, I1, A)') ' El Polinomio resultado de la aproximación por Mínimos Cuadrados de Grado ', N ,' es:'
    CALL ImprimePolinomio(A, N)
    WRITE(*,*)
    WRITE(*,'(A, F12.6)') ' RMS: ', RMS(M, N, f, A)
    WRITE(*,'(A, F12.6)') ' Varianza: ', Varianza(M, N, f, A)
    WRITE(*,*)
    CALL GraficaPolinomio(A, x, N, M)
    DEALLOCATE(Mat, A, B, x, f, Vec)
    WRITE(*,*) '¿Desea aumentar un grado más al polinomio?'
    READ(*,*) Opcion

END DO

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

FUNCTION Sumatoria(M, x, i)

!Variables
REAL(8) x(M), Sumatoria, Suma
INTEGER M, i, k

!Cuerpo
Suma = 0.
DO k=1, M
    Suma = Suma + x(k)**i
END DO
Sumatoria = Suma
 
END FUNCTION Sumatoria

SUBROUTINE GeneraSumatorias(Orden, M, Vec, x)

!Variables
REAL(8) Vec(0:Orden), x(0:M)
INTEGER Orden, M, i

!Cuerpo
DO i=0, Orden
    Vec(i) = Sumatoria(M, x, i)
END DO

END SUBROUTINE GeneraSumatorias

SUBROUTINE Arma_Matriz(N, Mat, Vec)

!Variables
REAL(8) Mat(0:N,0:N), Vec(0:2*N)
INTEGER N, i, j

!Cuerpo
DO i=0, N
    DO j=0, N
        Mat(i,j) = Vec(i+j)
    END DO
END DO

END SUBROUTINE Arma_Matriz

FUNCTION Sumatoria2(M, x, f, i)

!Variables
REAL(8) x(M), f(M), Sumatoria2, Suma
INTEGER M, i, k

!Cuerpo
Suma = 0.
DO k=1, M
    Suma = Suma + f(k) * x(k)**i
END DO
Sumatoria2 = Suma
 
END FUNCTION Sumatoria2

SUBROUTINE Arma_Terminos_Ind(N, B, x, f)

!Variables
REAL(8) B(0:N), x(0:), f(0:)
INTEGER N, i

!Cuerpo
DO i=0, N
    B(i) = Sumatoria2(M, x, f, i)
END DO

END SUBROUTINE Arma_Terminos_Ind

SUBROUTINE MuestraMatrizAmpliada(Mat, B, N)

!Variables
REAL(8) :: Mat(0:n,0:N), B(0:N)
INTEGER N, i, j

!Cuerpo
DO i=0, N
    DO j=0, N
        WRITE(*, '(F15.5)', ADVANCE='NO') Mat(i,j)
    END DO
    WRITE(*, '(A)', ADVANCE='NO') '     |'
    WRITE(*, '(F15.5)') B(i)
END DO
WRITE(*,*)

END SUBROUTINE MuestraMatrizAmpliada

SUBROUTINE Gauss(A, B, X)

!Variables
REAL(8), INTENT(INOUT) :: A(:,:)
REAL(8), INTENT(INOUT) :: B(:)
REAL(8), INTENT(OUT):: X (:)
REAL(8) Suma
INTEGER i, j, k, N

N = SIZE(B)

!PASO DE ELIMINACIÓN:

DO k=1, N-1
    DO i=k+1, N
        DO j=k+1, N
            A(i,j) = A(i,j) - (A(i,k) / A(k,k)) * A(k,j)
        END DO
        B(i)=B(i) - (A(i,k) / A(k,k)) *(B(k))
    END DO
END DO

!PASO DE SUSTITUCIÓN

X(N) = B(N) / A(N,N)

DO i=N-1, 1, -1
    Suma = 0.
    DO j=i+1, N
        Suma = Suma + A(i,j) * X(j)
    END DO
    X(i)= (B(i) - Suma) / A(i,i)
END DO
    
END SUBROUTINE Gauss

SUBROUTINE ImprimePolinomio(P, N)

!Variables
REAL(8), DIMENSION(0:N) :: P
integer N, i

!Cuerpo
DO i=N, 1, -1
    IF (P(i) /= 0 ) THEN
        WRITE(*,'(F40.9, A, I1, A)', ADVANCE='NO') P(i), 'x**', i, ' + ' !Escribimos todos los términos acompañados de x
    END IF
END DO
WRITE(*,'(F40.8, A, I1, A)', ADVANCE='NO') P(i) !Escribimos el término independiente
WRITE(*,*)

END SUBROUTINE ImprimePolinomio

FUNCTION EvaluaPolinomio(A, N, x)

!Variables
REAL(8) A(0:N), x, Suma, EvaluaPolinomio
INTEGER N, i

!Cuerpo
Suma = 0.
DO i=N, 1, -1
    Suma = (Suma + A(i)) * x
END DO
EvaluaPolinomio = Suma + A(0)

END FUNCTION EvaluaPolinomio

FUNCTION Sumatoria3(M, N, f, A)

!Variables
REAL(8) A(0:N), f(M), Sumatoria3, Suma
INTEGER M, N, k

!Cuerpo
Suma = 0.
DO k=1, M
    Suma = Suma + (f(k) - EvaluaPolinomio(A, N, x(k)))**2.
END DO
Sumatoria3 = Suma
 
END FUNCTION Sumatoria3

FUNCTION Varianza(M, N, f, A)

!Variables
REAL(8) f(M), A(0:2*N), Varianza
INTEGER M, N

!Cuerpo
Varianza =  Sumatoria3(M, N, f, A) / (M - N - 1.)

END FUNCTION Varianza

FUNCTION RMS(M, N, f, A)

!Variables
REAL(8) f(M), A(0:2*N), RMS
INTEGER M, N

!Cuerpo
RMS = sqrt(Sumatoria3(M, N, f, A) / M)

END FUNCTION RMS

SUBROUTINE GraficaPolinomio (A, x, N, M)

!Variables
REAL(8) A(0:N,0:N), x(M)
REAL(8) x_max, x_min, x_act, deltaX
INTEGER N, M

!Cuerpo
OPEN(UNIT=2, FILE='MinimosCuadrados.txt')
WRITE(2,'(A)') '              Xi                 f(Xi)'
x_max = maxval(x)
x_min = minval(x)
deltaX = (abs(x_max) + abs(x_min)) / 1000.
x_act = x_min    
DO WHILE (x_act < x_max)
    WRITE(2, '(2F20.8)') x_act, EvaluaPolinomio(A, N, x_act)
    x_act = x_act + deltaX
END DO
CLOSE(2)
CALL SYSTEM ("C:\gnuplot\bin\gnuplot.exe -persist script.p ")

END SUBROUTINE GraficaPolinomio

END PROGRAM


