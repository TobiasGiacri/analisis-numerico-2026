program ej13
implicit none
	REAL(8), DIMENSION(1:5) :: v
	v=[0.0,-5.,0.,7.,0.]
	write(*,*)"RKF, h=0.0015, [0;30]"
	CALL RungeKuttaFehlberg(v,0.0015)
contains
FUNCTION v_prima(v)
	REAL(8), DIMENSION(1:5) :: v, v_prima
	v_prima(1) = 1.0
	v_prima(2) = v(3)
 	v_prima(3) = (-41.*v(3)+8.8*(v(4)-v(2))-6.10*v(2))/174.
 	v_prima(4) = v(4)
 	v_prima(5) = (-21.*v(5)-8.8*(v(4)-v(2))-5.8*v(4))/132.
END FUNCTION v_prima
SUBROUTINE RungeKuttaFehlberg(vi,  h)
	REAL(8), INTENT(IN), DIMENSION(0:4) :: vi
	REAL:: h
	REAL(8), DIMENSION(1:5) :: v, k1, k2, k3, k4, k5, k6, e
	OPEN (2, FILE = 'datos.dat')
	WRITE (*, *)"t x1(0) x1'(0) x2(0) x2'(0):",vi
	WRITE (2, *)vi
	v = vi
	e=0.0
	DO while (v(1)<30)
		k1 = h*v_prima(v)
		k2 = h*v_prima(v + k1/4.0)
		k3 = h*v_prima(v + (3.0*k1 + 9.0*k2)/32.0)
		k4 = h*v_prima(v + (1932.0*k1 - 7200.0*k2 + 7296.0*k3)/2197.0)
		k5 = h*v_prima(v + 439.0*k1/216.0 - 8.0*k2 + 3680.0*k3/513.0 - 845.0*k4/4104.0)
		k6 = h*v_prima(v - 8.0*k1/27.0 + 2.0*k2 - 3544.0*k3/2565.0 + 1859.0*k4/4104.0 - 11.0*k5/40.0)
		v = v + (25.0*k1/216.0 + 1408.0*k3/2565.0 + 2197.0*k4/4104.0 - k5/5.0)
		e = k1/360.0 - 128.0*k3/4275.0 - 2197.0*k4/75240.0 + k5/50.0 + 2.0*k6/55.0
		WRITE (*, *)"t x1 x1' x2 x2' error1:",v,abs(maxval(e))
		WRITE (2, *)v
	END DO
END SUBROUTINE RungeKuttaFehlberg
end program
