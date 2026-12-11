MODULE Mod_Grafico
    IMPLICIT NONE
CONTAINS

FUNCTION f(x, P, N)
    REAL(8), INTENT(IN) :: x
    INTEGER, INTENT(IN) :: N
    REAL(8), DIMENSION(N), INTENT(IN) :: P
    REAL(8) :: f
    INTEGER :: i
    f = 0.0
    DO i = 1, N+1
        f = f + P(i) * x**(i-1)
    END DO
END FUNCTION f

    SUBROUTINE GraficaPolinomio (P,N,raices,li,ls)
        REAL(8) :: x, y,li, ls
        INTEGER :: i
        INTEGER, INTENT(IN) :: N
        integer, parameter :: dp = kind(1.0d0)
        REAL(8), DIMENSION(N) :: P
        REAL(8), PARAMETER :: paso_grafico = 0.05
        COMPLEX(8), ALLOCATABLE, DIMENSION(:) :: raices

        ! Graficar raices
        OPEN (UNIT=2, FILE='archB.dat', STATUS='REPLACE')
        do i = 1, size(raices)  
            IF (imag(raices(i)) == 0.0_dp) THEN
                x = raices(i)
                y = f(x,P,N)
            WRITE (2, '(2F20.8)') x, y
             end if
        end do
        CLOSE(2)

       ! Graficar función
        OPEN(UNIT=2, FILE='archA.dat', STATUS='REPLACE') ! LIMITES DE LA FUNCION
        x = li
        DO WHILE (x <= ls)
            y = f(x, P, N)
            WRITE(2, '(2F20.8)') x, y
            x = x + paso_grafico
        END DO
        CLOSE(2)

        ! Script de Gnuplot
        OPEN(UNIT=2, FILE='script.p', STATUS='REPLACE')
        WRITE(2, '(A)') 'set autoscale'
        WRITE(2, '(A)') 'unset log'
        WRITE(2, '(A)') 'unset label'
        WRITE(2, '(A)') 'set xtics auto'
        WRITE(2, '(A)') 'set ytics auto'
        WRITE(2, '(A)') 'set grid'
        WRITE(2, '(A)') 'set title "Grafica del Polinomio"'
        WRITE(2, '(A)') 'set xlabel "x"'
        WRITE(2, '(A)') 'set ylabel "y"'
        WRITE(2, '(A)') 'plot "archA.dat" using 1:2 title "Funcion" with lines, \'
        WRITE(2, '(A)') ' "archB.dat" using 1:2 title "Raiz" with circles, \'
        WRITE(2, '(A)') ' 0 title "Cero" with lines'
        CLOSE(2)

        ! Llamar a Gnuplot
        CALL SYSTEM('gnuplot -persist script.p')
    END SUBROUTINE GraficaPolinomio
END MODULE Mod_Grafico
