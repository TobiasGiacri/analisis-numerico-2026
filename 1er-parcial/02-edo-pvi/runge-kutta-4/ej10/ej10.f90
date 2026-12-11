program ej10
implicit none
REAL(8), dimension(1:3) :: v
real(8):: h
h=0.001
v=[0.,4.,6.]
write(*,*)"RK, h=0.001, [0;2]"
call RungeKutta(v,h)
contains
FUNCTION v_prima(v)
	REAL(8), DIMENSION(1:3) :: v, v_prima
	v_prima(1) = 1.0
	v_prima(2) = -0.5*v(2)
	v_prima(3) = 4.-0.1*v(1)-0.3*v(2)
END FUNCTION v_prima

SUBROUTINE RungeKutta(vi, h)
	REAL(8), INTENT(IN), DIMENSION(0:2) :: vi
	REAL(8),intent(inout) :: h
	REAL(8), DIMENSION(1:3) :: v, k1, k2, k3, k4,vant
	integer :: iter
	real(8) :: tol,error
	WRITE (*, *)"x0 y1(0) y2(0):", vi
	v = vi
	tol=0.005
	iter=1
	error=0.
	DO while (error<=tol .and. v(1)<=2)
		vant=v
		k1 = h*v_prima(v)
		k2 = h*v_prima(v+k1/2.0)
		k3 = h*v_prima(v+k2/2.0)
		k4 = h*v_prima(v+k3)
		v = v + (k1 + 2.0*k2 + 2.0*k3 +k4)/6.0
		error=maxval(abs(v(2:3))-abs(vant(2:3)))
		error=abs(error)
		WRITE (*, *)"x y1(x) y2(x) error h:",v,error,h
		iter=iter+1
	END DO
END SUBROUTINE RungeKutta
end program
