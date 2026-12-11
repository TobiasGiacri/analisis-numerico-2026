PROGRAM SplineCubico

IMPLICIT NONE

!Variables
!################################################
INTEGER, PARAMETER :: T = 3  !Número de trazadores
!################################################
INTEGER, DIMENSION(1:T) :: N !N es un vector que almacena la cantidad de puntos para cada trazador
REAL(8), ALLOCATABLE :: a(:), b(:), c(:), d(:), h(:), x(:), S(:,:)
CHARACTER*15, DIMENSION(1:T) :: filename_points, filename_graphic
INTEGER i, j, k_ant, k_act

    !Programa Principal

    !Inicializamos el vector de puntos
    N = 0

    !Damos nombre a nuestros archivos
    filename_points(1) = "Puntos1.txt"
    filename_graphic(1) = "Trazador_1.txt"
    filename_points(2) = "Puntos2.txt"
    filename_graphic(2) = "Trazador_2.txt"
    filename_points(3) = "Puntos3.txt"
    filename_graphic(3) = "Trazador_3.txt"

    !Ingresamos la cantidad de puntos por cada trazador
    N(1) = 9 
    N(2) = 19
    N(3) = 7

    ALLOCATE(S(sum(N)- SIZE(N),0:3))
    k_ant = 0 !k será el índice de filas de la matriz de polinomios
    k_act = 0

    DO i=1, T
        ALLOCATE(a(N(i)), h(N(i)-1), x(N(i)))
        !Ingresamos los puntos
        CALL Puntos(N(i), x, a, filename_points(i)) !En el vector "x" estarán las abscisas de los puntos y en el vector "a" sus imágenes
        CALL Prepara_h(N(i), x, h)
        CALL Spline_Cubico(a, b, c, d, h)
        CALL LlenaS(N(i), a, b, c, d, S, k_act)
        CALL EscribeArchivo(N(i), S, k_ant, filename_graphic(i), x, h) !Llamamos antes de borrar x y h
        k_ant = k_act
        DEALLOCATE(a, b, c, d, h, x)
    END DO

    WRITE(*,*) 'La Matriz de Polinomios S generada es:'
    DO i=1, k_act
        DO j=0, 3
            WRITE(*,'(F12.6)', ADVANCE='NO') S(i,j)
        END DO
        WRITE(*,*)
    END DO

	!En el caso que querramos aproximar algún punto en el polinomio buscar en el archivo Trazador.txt correspondiente

    CALL SYSTEM ("gnuplot -persist 'Script.p'")
    DEALLOCATE(S)

CONTAINS

SUBROUTINE Puntos(N, x, a, filename)

!Variables
REAL(8), DIMENSION(0:N-1) :: x, a
CHARACTER*15 filename
INTEGER N, i

!Cuerpo
OPEN(UNIT=2, FILE=filename, STATUS='OLD')
DO i=0, N-1
    READ(2,'(F12.5)', ADVANCE='NO') x(i)
    READ(2,'(F12.5)') a(i)
END DO
CLOSE(2)

END SUBROUTINE Puntos

SUBROUTINE Prepara_h(N, x, h)

!Variables
REAL(8), DIMENSION(0:N-1) :: x
REAL(8), DIMENSION(0:N-2) :: h
INTEGER N, i

!Cuerpo
DO i=0, N-2
    h(i) = x(i+1) - x(i)
END DO

END SUBROUTINE Prepara_h

SUBROUTINE Spline_Cubico(a, b, c, d, h)

!Variables
REAL(8) a(0:), h(0:)
REAL(8), ALLOCATABLE :: b(:), c(:), d(:), uD(:), dD(:), lD(:)
INTEGER N, i, INFO

!Cuerpo
N = SIZE(a)-1
!PRINT *, N
ALLOCATE(b(0:N), c(0:N), d(0:N))
ALLOCATE(uD(0:N-1), dD(0:N), lD(0:N-1))

uD(0) = 0.
dD(0) = 1.
lD(0) = h(0)
c(0) = 0.

DO i=1, N-1
    uD(i) = h(i)
    dD(i) = 2. * (h(i-1) + h(i))
    lD(i) = h(i)
    c(i) = 3. * ((a(i+1) - a(i)) / h(i) - (a(i) - a(i-1)) / h(i-1))
END DO

dD(N) = 1.
lD(N-1) = 0.
c(N) = 0.

CALL DGTSV(N, 1, lD, dD, uD, c, N, INFO)

DO i=0, N-1
    b(i) = (a(i+1) - a(i)) / h(i) - h(i) * (2. * c(i) + c(i+1)) / 3.
    d(i) = (c(i+1) - c(i)) / (3. * h(i))
END DO

DEALLOCATE(uD, dD, lD)

END SUBROUTINE Spline_Cubico

SUBROUTINE LlenaS(N, a, b, c, d, S, k)

!Variables
REAL(8), DIMENSION(1:N) :: a, b, c, d
REAL(8) S(1:,0:) !La fila arrancaŕa en uno y las columnas en cero
INTEGER N, i, k

!Cuerpo
DO i=1, N-1
    k = k+1
    S(k,0) = a(i)
    S(k,1) = b(i)
    S(k,2) = c(i)
    S(k,3) = d(i)
END DO

END SUBROUTINE LlenaS

SUBROUTINE EscribeArchivo(N, S, k_ant, filename, x, h)

!Variables
CHARACTER*15 filename
REAL(8) S(1:,0:), x(1:), h(1:), deltaX, x_act
INTEGER N, i, k_ant

!Cuerpo
OPEN(UNIT=2, FILE=filename, STATUS='REPLACE')
WRITE(2,'(A)') '              Xi                 f(Xi)'
DO i=1, N-1
    x_act = x(i)
    deltaX = h(i) / 20.
    DO WHILE (x_act <= x(i+1))
        WRITE(2, '(2F20.8)') x_act, EvaluaPolinomio(S, k_ant+i, x_act, x(i))
        x_act = x_act + deltaX
    END DO
END DO
CLOSE(2)

END SUBROUTINE EscribeArchivo

FUNCTION EvaluaPolinomio(S, i, x, Xj)

!Variables
REAL(8) S(1:,0:), x, Xj, EvaluaPolinomio
INTEGER i

!Cuerpo
EvaluaPolinomio = S(i,0) + S(i,1) * (x - Xj) + S(i,2) * (x - Xj)**2 + S(i,3) * (x - Xj)**3

END FUNCTION EvaluaPolinomio

END PROGRAM

