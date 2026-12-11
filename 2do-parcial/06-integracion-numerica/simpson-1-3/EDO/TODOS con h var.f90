!Modificaciones del programa
!	-Modificar cant_ec (contando desde cero)
!	-Definir errortolerado y errortoleradof
!	-Definir condiciones iniciales (v)
!	-Cambiar xfinal
!	-Definir v_prima

PROGRAM edopvi_hvar
    IMPLICIT NONE

    INTEGER, PARAMETER :: cant_ec = 3
    REAL(8), DIMENSION (0:cant_ec) :: v, aux, vant, e
    REAL(8) h, xfinal, errortolerado, errortoleradof, hoptimo
    INTEGER iteraciones,metodo
    CHARACTER(13) formato
    LOGICAL grabar

    !Definifición de variables
    grabar = .TRUE.
    iteraciones = 0 
    hoptimo = 100.
    errortolerado = 0.0001
    !errortoleradof = 0.000001 !Si usamos RKF 

    !No se modifica
    WRITE(formato,'(A1,I1,A11)') '(', cant_ec+1,'(F12.6,2X))'
    OPEN(2,FILE = 'datoshvariable.dat',STATUS = 'REPLACE')

    !V inicial
    v(0) = 0.  !arranca en 1
    v(1) = 0.0
    v(2) = 0.0

    !H fijo
    h = 1.

    !Valor final 
    xfinal = 3.

    WRITE(*,'(A/)')'Programa para resolver EDO con un paso variable.'
    WRITE(*,'(A/)')'Que metodo desea utilizar: '
    WRITE(*,*)'1) Euler Simple.'
    WRITE(*,*)'2) Euler Modificado.'
    WRITE(*,*)'3) Runge Kutta Merson (4to orden).'
    WRITE(*,*)'4) Runge Kutta Fehlberg (6to orden).'
    READ(*,*)metodo

    DO WHILE (v(0) <= xfinal)
        
        !Escribe el archivo con los datos
        IF (grabar .EQV. .TRUE.) THEN
            CALL grabaDato (v, formato)
        END IF
        grabar = .TRUE.
        vant = v
        aux = v

        SELECT CASE (metodo)
            CASE(1)
                CALL EulerSimple(v,h)
                CALL EulerSimple(aux,h/2.)
                CALL EulerSimple(aux,h/2.)
                CALL cambiah(h,aux,v,vant,grabar,errortolerado,hoptimo)
            CASE(2)
                CALL EulerModificado(v,h)
                CALL EulerModificado(aux,h/2.)
                CALL EulerModificado(aux,h/2.)
                CALL cambiah(h,aux,v,vant,grabar,errortolerado,hoptimo)
            CASE(3)
                CALL RungeKuttaMerson(v,h)
                CALL RungeKuttaMerson(aux,h/2.)
                CALL RungeKuttaMerson(aux,h/2.)
                CALL cambiah(h,aux,v,vant,grabar,errortolerado,hoptimo)
            CASE(4)
                CALL RungeKuttaFehlberg(v,h,e)
                CALL RungeKuttaFehlberg(aux,h/2.,e)
                CALL RungeKuttaFehlberg(aux,h/2.,e)
                CALL RungeKuttaFehlberg (v,h,e)
                CALL cambiahfehlberg(h,e,errortoleradof,hoptimo)
        END SELECT
        iteraciones = iteraciones+1
    END DO

    !Escribe el resultado
    WRITE(*,*)'Se realizaron ',iteraciones,' iteraciones.'
    WRITE(*,*)'H optimo:', hoptimo
    CLOSE(2,STATUS = 'KEEP')

    CALL graficar

    CONTAINS

    FUNCTION v_prima( v )
        REAL(8), DIMENSION(0:cant_ec) :: v, v_prima    
        
        !Variables segun el problema
        REAL(8) :: M = 296.35, K = 28000.,  c = 750.        

        v_prima(0) = 1                                  !El valor de x, siempre es 1
        v_prima(1)= v(2)                                !Aca van las ecuaciones de las derivadas que tenemos
        v_prima(2)= (2963.5 + 121.7 * cos(5* v(0)) - c * v(2) - K * v(1)) / M   

    END FUNCTION

    SUBROUTINE EulerSimple(v, h)
        REAL(8), DIMENSION (0:cant_ec) :: v
        REAL(8) h
            v = v+h*v_prima(v)
    END SUBROUTINE EulerSimple
   
    SUBROUTINE EulerModificado(v, h)
        REAL(8), DIMENSION (0:cant_ec) :: v, vp
        REAL(8) h
            vp = h*v_prima(v)
            v = v+h*(v_prima(v)+v_prima(v+vp))/2.0
    END SUBROUTINE
   
    SUBROUTINE RungeKuttaMerson(v, h)
    REAL(8), DIMENSION (0:cant_ec) :: v, k1, k2, k3, k4
    REAL(8) h
        k1 = h*v_prima(v)
        k2 = h*v_prima(v+k1/2.0)
        k3 = h*v_prima(v+k2/2.0)
        k4 = h*v_prima(v+k3)
        v = v+(k1+2.0*k2+2.0*k3+k4)/6.0
    END SUBROUTINE RungeKuttaMerson
    
    SUBROUTINE RungeKuttaFehlberg(v, h, e)
    REAL(8), DIMENSION (0:cant_ec) :: v, k1, k2, k3, k4, k5, k6, e,aux = 0
    REAL(8) h
        k1 = h*v_prima(v)
        k2 = h*v_prima(v+k1/4.0)
        k3 = h*v_prima(v+(3*k1/32.0)+(9*k2/32.0))
        k4 = h*v_prima(v+(1932*k1/2197.0)-(7200*k2/2197.0)+(7296*k3/2197.0))
        k5 = h*v_prima(v+(439*k1/216.0)-(8.0*k2)+(3680*k3/513.0)-(845*k4/4104.0))
        k6 = h*v_prima(v-(8*k1/27.0)+(2.0*k2)-(3544*k3/2565.0)+(1859*k4/4104.0)-(11*k5/40.0))
        v = v+((25*k1/216.0)+(1408*k3/2565.0)+(2197*k4/4104.0)-(k5/5))
        e = k1/360.0-128*k3/4275.0-2197*k4/75240.0+0.02*k5+2*k6/55.0
        aux = aux + abs(e)
        WRITE(*,'(4F12.6,2X)') aux
    END SUBROUTINE RungeKuttaFehlberg
 
    SUBROUTINE grabaDato(v, formato)
        REAL(8), DIMENSION(0:cant_ec) :: v
        CHARACTER(13) formato
        WRITE(2,formato)v
    END SUBROUTINE grabaDato

    SUBROUTINE cambiah(h,aux,v,vant,grabar,errortolerado,hoptimo)
        REAL(8), DIMENSION (0:cant_ec) :: v,aux,vant
        REAL(8) h,hoptimo,errortolerado
        LOGICAL grabar

        IF ((MAXVAL(ABS(aux-v))) > errortolerado) THEN
            h = h / 2.0
            grabar = .FALSE.
            v = vant
        END IF

        IF ((MAXVAL(ABS(aux-v))) < errortolerado/5.0) THEN
            h = h * 2.0
            grabar = .FALSE.
            v = vant
        END IF

        IF (h < hoptimo) THEN
            hoptimo = h
        END IF
    END SUBROUTINE cambiah
   
    SUBROUTINE cambiahfehlberg(h,e,errortoleradof,hoptimo)
        REAL(8), DIMENSION (0:cant_ec) :: e
        REAL(8) h,hoptimo,errortoleradof
        
        IF ((MAXVAL(ABS(e))) <=  errortoleradof) THEN
            h = h * (errortolerado / MAXVAL(ABS(e))) ** 0.2
        ELSE
            h = h * (errortolerado / MAXVAL(ABS(e))) ** 0.22
        END IF
        IF (h < hoptimo) THEN
            hoptimo = h
        END IF
    END SUBROUTINE cambiahfehlberg
   
    SUBROUTINE graficar
        OPEN(UNIT = 3,FILE = 'script.p',STATUS = 'REPLACE')

        WRITE(3,*)'set autoscale'
        WRITE(3,*)'unset log                              # quita la escala logaritmica (si la hubiera)'
        WRITE(3,*)'unset label                            # quita los titulos anteriores'
        WRITE(3,*)'set xtic auto                          # establece automaticamente las divisiones del eje x'
        WRITE(3,*)'set ytic auto                          # establece automaticamente las divisiones del eje y'
        WRITE(3,*)'set grid'
        WRITE(3,*)'set title " EDO PVI "'
        WRITE(3,*)'set xlabel "x"'
        WRITE(3,*)'set ylabel "y"'
        WRITE(3,*)'plot "datoshvariable.dat" using 1:2 title "x(t)" with lines,\'
        WRITE(3,*)'"datoshvariable.dat" using 1:3 title "x(t)" with lines,\'
        WRITE(3,*)'"datoshvariable.dat" using 1:4 title "x(t)" with lines'
        ! WRITE(3,*)'"datoshvariable.dat" using 1:5 title "x(t)" with lines'

        CLOSE(UNIT = 3,STATUS = 'KEEP')

        CALL SYSTEM("gnuplot -persist 'script.p'")
    END SUBROUTINE graficar
   
END PROGRAM edopvi_hvar
