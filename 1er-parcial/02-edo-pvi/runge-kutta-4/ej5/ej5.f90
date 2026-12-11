program ej5
implicit none
real(8), dimension(0:1)::v
v=[0.,1.]
write(*,*)"euler modificado h=0.5"
call EulerMOD(v,0.5)
write(*,*)"euler modificado h=0.1"
call EulerMOD(v,0.1)
write (*,*)"runge-kutta h=0.5"
call RungeKutta(v,0.5)
write (*,*)"runge-kutta h=0.1"
call RungeKutta(v,0.1)
write (*,*)"x RK(y) EM(y) diferencia |(RK(y) EM(y))| h=0.5"
call RKyEM(v,0.5)
write (*,*)"x RK(y) EM(y) diferencia |(RK(y) EM(y))| h=0.1"
call RKyEM(v,0.1)
contains 
FUNCTION v_prima(v)
	REAL(8), DIMENSION(0:1) :: v, v_prima
	v_prima(0) = 1.0
	v_prima(1) = -1./(1+v(1)*2.)
END FUNCTION v_prima

SUBROUTINE EulerMOD(vi, h)
	REAL(8), INTENT(IN), DIMENSION(0:1) :: vi
	REAL :: h
	REAL(8), DIMENSION(0:1) :: v,vp
	WRITE (*, '(2F10.6)') vi
	v = vi
	do While (v(0)<3)
		vp=v_prima(v)
		v = v + h*(vp + v_prima(v + h*vp))/2.0 
		WRITE (*, '(2F10.6)') v
	END DO
END SUBROUTINE EulerMOD

SUBROUTINE RungeKutta(vi, h)
	REAL(8), INTENT(IN), DIMENSION(0:1) :: vi
	REAL :: h
	REAL(8), DIMENSION(0:1) :: v, k1, k2, k3, k4
	WRITE (*, '(2F10.6)') vi
	v = vi
	DO while (v(0)<3)
		k1 = h*v_prima(v)
		k2 = h*v_prima(v+k1/2.0)
		k3 = h*v_prima(v+k2/2.0)
		k4 = h*v_prima(v+k3)
		v = v + (k1 + 2.0*k2 + 2.0*k3 +k4)/6.0
		WRITE (*, '(2F10.6)') v
	END DO
END SUBROUTINE RungeKutta

SUBROUTINE RKyEM(vi,h)
	REAL(8), INTENT(IN), DIMENSION(0:1) :: vi
	REAL :: h
	REAL(8), DIMENSION(0:1) :: v, k1, k2, k3, k4, vp, v2
	WRITE (*, '(4F10.6)') vi,vi(1),0.
	v = vi
	v2= vi
	DO while (v(0)<3)
		k1 = h*v_prima(v)
		k2 = h*v_prima(v+k1/2.0)
		k3 = h*v_prima(v+k2/2.0)
		k4 = h*v_prima(v+k3)
		v = v + (k1 + 2.0*k2 + 2.0*k3 +k4)/6.0
		vp=v_prima(v)
		v2 = v2 + h*(vp + v_prima(v2 + h*vp))/2.0 
		WRITE (*, '(4F10.6)') v,v2(1),abs(abs(v(1))-abs(v2(1)))
	END DO
end subroutine RKyEM

end program
