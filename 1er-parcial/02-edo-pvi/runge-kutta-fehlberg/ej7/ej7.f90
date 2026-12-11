program ej7
implicit none
real(8), dimension (0:1)::v
v(0)=1.
v(1)=-2.
write(*,*)"funcion 1, h=0.5, [1,3]"
call RungeKuttaFehlberg(v,0.5)
write(*,*)"funcion 2, h=0.25, [0,1]"
v(0)=0.
v(1)=1.
call RungeKuttaFehlberg1(v,0.25)
contains
FUNCTION v_prima(v)
	REAL(8), DIMENSION(0:1) :: v, v_prima
	v_prima(0) = 1.0
	v_prima(1) = 1./v(0)*(v(1)**2.+v(1))
END FUNCTION v_prima

FUNCTION v_prima1(v)
	REAL(8), DIMENSION(0:1) :: v, v_prima1
	v_prima1(0) = 1.0
	v_prima1(1) = -v(0)*v(1)+4.*v(0)/v(1)
END FUNCTION v_prima1

SUBROUTINE RungeKuttaFehlberg(vi,  h)
!Metodo de Runge-Kutta-Fehlberg (de 6to. orden)
	REAL(8), INTENT(IN), DIMENSION(0:1) :: vi
	REAL:: h
	REAL(8), DIMENSION(0:1) :: v, k1, k2, k3, k4, k5, k6, e
	WRITE (*, *)"x0 y0 error:",vi,0
	v = vi
	e=0.
	DO while (abs(maxval(e))<=0.005 .and. v(0)<=2.9)
		k1 = h*v_prima(v)
		k2 = h*v_prima(v + k1/4.0)
		k3 = h*v_prima(v + (3.0*k1 + 9.0*k2)/32.0)
		k4 = h*v_prima(v + (1932.0*k1 - 7200.0*k2 + 7296.0*k3)/2197.0)
		k5 = h*v_prima(v + 439.0*k1/216.0 - 8.0*k2 + 3680.0*k3/513.0 - 845.0*k4/4104.0)
		k6 = h*v_prima(v - 8.0*k1/27.0 + 2.0*k2 - 3544.0*k3/2565.0 + 1859.0*k4/4104.0 - 11.0*k5/40.0)
		v = v + (25.0*k1/216.0 + 1408.0*k3/2565.0 + 2197.0*k4/4104.0 - k5/5.0)
		e = k1/360.0 - 128.0*k3/4275.0 - 2197.0*k4/75240.0 + k5/50.0 + 2.0*k6/55.0
		WRITE (*, *)"x y error:",v, abs(maxval(e))
	END DO
END SUBROUTINE RungeKuttaFehlberg

SUBROUTINE RungeKuttaFehlberg1(vi,  h)
	REAL(8), INTENT(IN), DIMENSION(0:1) :: vi
	REAL:: h
	REAL(8), DIMENSION(0:1) :: v, k1, k2, k3, k4, k5, k6, e
	WRITE (*, *)"x0 y0 error:",vi,0
	v = vi
	e=0.0
	DO while (abs(maxval(e))<=0.005 .and. v(0)<=0.9)
		k1 = h*v_prima1(v)
		k2 = h*v_prima1(v + k1/4.0)
		k3 = h*v_prima1(v + (3.0*k1 + 9.0*k2)/32.0)
		k4 = h*v_prima1(v + (1932.0*k1 - 7200.0*k2 + 7296.0*k3)/2197.0)
		k5 = h*v_prima1(v + 439.0*k1/216.0 - 8.0*k2 + 3680.0*k3/513.0 - 845.0*k4/4104.0)
		k6 = h*v_prima1(v - 8.0*k1/27.0 + 2.0*k2 - 3544.0*k3/2565.0 + 1859.0*k4/4104.0 - 11.0*k5/40.0)
		v = v + (25.0*k1/216.0 + 1408.0*k3/2565.0 + 2197.0*k4/4104.0 - k5/5.0)
		e = k1/360.0 - 128.0*k3/4275.0 - 2197.0*k4/75240.0 + k5/50.0 + 2.0*k6/55.0
		WRITE (*, *)"x y error:",v, maxval(e)
	END DO
END SUBROUTINE RungeKuttaFehlberg1

end program 
