program ej11
implicit none
	real(8), dimension(1:3)::v
	v=0.0
	write(*,*)"RK, h=0.2, [0;2]"
	call RungeKutta(v,0.2)
contains
FUNCTION v_prima(v)
	REAL(8), DIMENSION(1:3) :: v, v_prima
	v_prima(1) = 1.0
	v_prima(2) = v(3)
 	v_prima(3) = 2.*(24.*sin(10.*v(1))-50.*v(2)-6.*v(3))
END FUNCTION v_prima
SUBROUTINE RungeKutta(vi, h)
	REAL(8), INTENT(IN), DIMENSION(1:3) :: vi
	REAL :: h
	REAL(8), DIMENSION(1:3) :: v, k1, k2, k3, k4
	WRITE (*, *)"x0 y0 y'0:",vi
	v = vi
	DO while (v(1)<2)
		k1 = h*v_prima(v)
		k2 = h*v_prima(v+k1/2.0)
		k3 = h*v_prima(v+k2/2.0)
		k4 = h*v_prima(v+k3)
		v = v + (k1 + 2.0*k2 + 2.0*k3 +k4)/6.0
		WRITE (*, *)"x y y':",v
	END DO
END SUBROUTINE RungeKutta
end program
