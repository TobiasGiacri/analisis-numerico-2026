PROGRAM rungeKuttaFehlberg_hvariable

INTEGER, PARAMETER :: cant_ec = 3
REAL(8), DIMENSION(0:cant_ec) :: vi, v, aux, e = 0
REAL(8) h, hoptimo, valor_final, errortolerado
!INTEGER iter, max_iter

!Valores iniciales
h = 0.1
max_iter = 15
valor_final = 40.
errortolerado = 0.0001
hoptimo = 1000.

vi(0) = 0
vi(1) = 1.5
vi(2) = 2.8
vi(3) = 3.3

!Abro el archivo para guardar los resultados
OPEN(2, FILE='rungeKutta6.txt')
OPEN(3, FILE='erroresRK6.txt')

v = vi

WRITE (2,'(2F10.6)') v
WRITE (3,'(5F10.6)') v(0), e

DO WHILE (v(0)<=valor_final)
!DO iter = 1, max_iter

aux = v
	
CALL RungeKuttaFehlberg(aux, h, e)
CALL cambiahfehlberg(h,e,errortolerado,hoptimo)
CALL RungeKuttaFehlberg(v, h, e)

WRITE (2,'(4F10.6)') v
WRITE (3,'(5F10.6)') v(0), e

END DO

!Cierro el archivo
CLOSE(2)
CLOSE(3)

!Grafico los resultados -para errores: script_error
!                       -para resultados: script_RKF
CALL SYSTEM("gnuplot -persist script_error") 
	
CONTAINS

SUBROUTINE RungeKuttaFehlberg(v, h, e)
REAL(8), DIMENSION (0:cant_ec) :: v, k1, k2, k3, k4, k5, k6, e
REAL(8) h

    k1 = h*v_prima(v)
    k2 = h*v_prima(v + k1/4.0)
    k3 = h*v_prima(v + (3.0*k1 + 9.0*k2)/32.0)
    k4 = h*v_prima(v + (1932.0*k1 - 7200.0*k2 + 7296.0*k3)/2197.0)
    k5=  h*v_prima(v + (439*k1/216.0) - (8.0*k2) + (3680*k3/513.0) - (845*k4/4104.0))
    k6=  h*v_prima(v - (8*k1/27.0) + (2.0*k2) - (3544*k3/2565.0) + (1859*k4/4104.0) - (11*k5/40.0))
    v = v + (25.0*k1/216.0 + 1408.0*k3/2565.0 + 2197.0*k4/4104.0 - k5/5.0)
    e = k1/360.0 - 128.0*k3/4275.0 - 2197.0*k4/75240.0 + k5/50.0 + 2.0*k6/55.0
    
END SUBROUTINE RungeKuttaFehlberg

SUBROUTINE cambiahfehlberg(h,e,errortolerado,hoptimo)
REAL(8), DIMENSION (0:cant_ec) :: e
REAL(8) h,hoptimo,errortolerado

    IF ((MAXVAL(ABS(e)))<=errortolerado) THEN
        h=h*(errortolerado/MAXVAL(ABS(e)))**0.2
    ELSE
        h=h*(errortolerado/MAXVAL(ABS(e)))**0.22
    END IF
    WRITE(*,'(2F12.6)') MAXVAL(ABS(e)), h
    
    IF (h<hoptimo) THEN
        hoptimo=h
    END IF
    
END SUBROUTINE cambiahfehlberg
	
FUNCTION v_prima( v )

REAL(8), DIMENSION(0:cant_ec) :: v, v_prima
!Otras variables segun el problema
REAL(8) :: b = 8.0/3.0, s = 10., r = 28.

v_prima(0) = 1                                  !El valor de x, siempre es 1
v_prima(1) = -s*v(1) + s*v(2)                   !Aca van las ecuaciones de las derivadas que tenemos
v_prima(2) = -v(1)*v(3) + r*v(1) - v(2)
v_prima(3) = v(1)*v(2) - b*v(3)                 

END FUNCTION

END PROGRAM
