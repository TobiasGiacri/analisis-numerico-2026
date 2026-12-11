program ej15
implicit none
	real(8), dimension(0:1)::v
	v(0)=0.
	v(1)=0.
	call RungeKutta(v,0.5)
contains
FUNCTION v_prima(v)
	REAL(8), DIMENSION(0:1) :: v, v_prima
	v_prima(0) = 1.0
	v_prima(1) = (1-v(1)*50.-v(1)*v(0)/0.001)/200.
END FUNCTION v_prima
SUBROUTINE RungeKutta(vi, h)
	REAL(8), INTENT(IN), DIMENSION(0:1) :: vi
	REAL :: h
	REAL(8), DIMENSION(0:1) :: v, k1, k2, k3, k4
	WRITE (*, '(2F10.6)') vi
	v = vi
	DO while (v(0)<5)
		k1 = h*v_prima(v)
		k2 = h*v_prima(v+k1/2.0)
		k3 = h*v_prima(v+k2/2.0)
		k4 = h*v_prima(v+k3)
		v = v + (k1 + 2.0*k2 + 2.0*k3 +k4)/6.0
		WRITE (*, '(2F12.6)') v
	END DO
END SUBROUTINE RungeKutta
end program
