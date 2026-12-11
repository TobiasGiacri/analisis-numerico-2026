PROGRAM RungeKutta4
IMPLICIT NONE
INTEGER, PARAMETER :: cant_ec=2
REAL(8), DIMENSION (0:cant_ec) :: v, aux, vant
REAL(8) h,xfinal,errortolerado,hoptimo
INTEGER iteraciones

iteraciones=0 
hoptimo=100.
errortolerado=0.000001

OPEN(2, FILE='rungeKutta4.txt')

!Valores iniciales
v(0)= 0.
v(1) = -5.
v(2) = 0.
h=0.1

!Valor final
xfinal=10.

!Main
WRITE (2,'(2F10.6)') v
DO WHILE (v(0)<=xfinal)
    vant=v
    aux=v
    CALL RungeKutta(v,h)
    CALL RungeKutta(aux,h/2.)
    CALL RungeKutta(aux,h/2.)
    CALL cambiah(h,aux,v,vant,errortolerado,hoptimo)
    iteraciones=iteraciones+1
    WRITE (*,'(2F10.6)') v
    WRITE (2,'(2F10.6)') v
END DO

!WRITE(*,*)'Se realizaron ',iteraciones,' iteraciones.'
!WRITE(*,*)hoptimo

!Cierro el archivo
CLOSE(2)

!Grafico los resultados
CALL SYSTEM("gnuplot -persist script_RKF") 

CONTAINS

SUBROUTINE RungeKutta(v, h)
REAL(8), DIMENSION (0:cant_ec) :: v, k1, k2, k3, k4
REAL(8) h
    k1=h*v_prima(v)
    k2=h*v_prima(v+k1/2.0)
    k3=h*v_prima(v+k2/2.0)
    k4=h*v_prima(v+k3)
    v=v+(k1+2.0*k2+2.0*k3+k4)/6.0
END SUBROUTINE RungeKutta

SUBROUTINE cambiah(h,aux,v,vant,errortolerado,hoptimo)
REAL(8), DIMENSION (0:cant_ec) :: v,aux,vant
REAL(8) h,hoptimo,errortolerado

    IF ((MAXVAL(ABS(aux-v)))>errortolerado) THEN
        h=h/2.0
    ELSE IF ((MAXVAL(ABS(aux-v)))<errortolerado/5.0) THEN
        h=h*2.0
    END IF
    IF (h<hoptimo) THEN
        hoptimo=h
    END IF
    v=vant
END SUBROUTINE cambiah

!modificar los valores para el modelo correspondiente
FUNCTION v_prima(v)
REAL(8), DIMENSION (0:cant_ec) :: v_prima, v
REAL(8) :: g = 0.15, w = 2.
    v_prima(0)=1.0
    v_prima(1) = v(2)
    v_prima(2) = -(w**2)*v(1)-g*v(2)
 
 END FUNCTION

END PROGRAM RungeKutta4
