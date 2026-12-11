!###########################MODIFICACIONES#############################
! 1)Cambio el numero de trapecios (subintervalo)
! 2)Cambio el paso h=(x1-x0)/intervalos
! 3)Agrego los puntos del intervalo

PROGRAM TRAPECIOCOMPUESTO
    IMPLICIT NONE
    INTEGER, PARAMETER :: nt = 16  ! Número de trapecios
    INTEGER :: n
    REAL(8) :: h
    REAL(8), ALLOCATABLE :: V(:)

    PRINT *, 'El número de trapecios es ', nt
    n = nt + 1                        ! nº puntos = nº trap + 1
    h = 0.125                         ! Paso

    ALLOCATE(V(n))

    V(1) = -54.4021                   ! Puntos
    V(2) = 40.3442
    V(3) = 63.3189
    V(4) = 44.2063
    V(5) = 16.6289
    V(6) = -4.8844
    V(7) = -17.5904
    V(8) = -23.1347
    V(9) = -23.9731
    V(10) = -22.1449
    V(11) = -19.0482
    V(12) = -15.5424
    V(13) = -12.1088
    V(14) = -8.9885
    V(15) = -6.2787
    V(16) = -3.9966
    V(17) = -2.1174

    PRINT *, 'El valor aproximado de la integral es:'
    PRINT *, trapecios(n, h, V)

    DEALLOCATE(V)

CONTAINS

    FUNCTION trapecios(n, h, V)
        IMPLICIT NONE
        INTEGER, INTENT(IN) :: n
        REAL(8), INTENT(IN) :: h
        REAL(8), DIMENSION(n), INTENT(IN) :: V
        REAL(8) :: trapecios
        INTEGER :: i

        trapecios = h * (V(1) + 2 * SUM(V(2:(n-1))) + V(n)) / 2.

    END FUNCTION trapecios

END PROGRAM TRAPECIOCOMPUESTO
