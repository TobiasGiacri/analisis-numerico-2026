program ej8
implicit none
real(8), dimension(0:1) ::v
real(8) :: h
v(0)=0.
v(1)=1.
h=0.005
write(*,*)"funcion 1, h0=0.005, estrategia 1, RK"
call RungeKutta(v,h)
write(*,*)"funcion 1, h0=0.001, estrategia 2, RKF"
h=0.001
call RungeKuttaFehlberg(v,h)
contains
FUNCTION v_prima(v)
	REAL(8), DIMENSION(0:1) :: v, v_prima
	v_prima(0) = 1.0
	v_prima(1) = -v(1)/(1+v(0)**2)
END FUNCTION v_prima

FUNCTION v_prima1(v)
	REAL(8), DIMENSION(0:1) :: v, v_prima1
	v_prima1(0) = 1.0
	v_prima1(1) = 3.*v(1)+exp(1.-v(0))
END FUNCTION v_prima1

SUBROUTINE RungeKutta(vi, h)
	REAL(8), INTENT(IN), DIMENSION(0:1) :: vi
	REAL(8), intent(inout) :: h
	REAL(8), DIMENSION(0:1) :: v, k1, k2, k3, k4, v2
	real(8) :: e,tol
	integer ::i,iter
	tol=0.005
	WRITE (*, *)"x0 y0:",vi
	v = vi
	v2= vi
	e=0.
	iter=1
	DO while (e<tol .and. iter<10)
		k1 = h*v_prima(v)
		k2 = h*v_prima(v+k1/2.0)
		k3 = h*v_prima(v+k2/2.0)
		k4 = h*v_prima(v+k3)
		v = v + (k1 + 2.0*k2 + 2.0*k3 +k4)/6.0
		do i=1,2
			k1 = h/2.*v_prima(v)
			k2 = h/2.*v_prima(v+k1/2.0)
			k3 = h/2.*v_prima(v+k2/2.0)
			k4 = h/2.*v_prima(v+k3)
			v2 = v2 + (k1 + 2.0*k2 + 2.0*k3 +k4)/6.0
		end do
		e=abs(v(1)-v2(1))
		WRITE (*, *)"x y error h:",v,e,h
		if (e>tol) then
			h=h/2.
		else
			if (e<tol/5.) then
				h=h*2.
			end if
		end if
		iter=iter+1
	END DO
END SUBROUTINE RungeKutta

SUBROUTINE RungeKuttaFehlberg(vi, h)
	REAL(8), INTENT(IN), DIMENSION(0:1) :: vi
	REAL(8), INTENT(inout) :: h
	INTEGER iter
	REAL(8), DIMENSION(0:1) :: v, k1, k2, k3, k4, k5, k6, e
	real(8):: tol,a,error
	WRITE (*, *)"x0 y0:",vi
	v = vi
	error=0.
	tol=0.005
	iter=1
	DO while (error<tol .and. iter<10)
		k1 = h*v_prima1(v)
		k2 = h*v_prima1(v + k1/4.0)
		k3 = h*v_prima1(v + (3.0*k1 + 9.0*k2)/32.0)
		k4 = h*v_prima1(v + (1932.0*k1 - 7200.0*k2 + 7296.0*k3)/2197.0)
		k5 = h*v_prima1(v + 439.0*k1/216.0 - 8.0*k2 + 3680.0*k3/513.0 - 845.0*k4/4104.0)
		k6 = h*v_prima1(v - 8.0*k1/27.0 + 2.0*k2 - 3544.0*k3/2565.0 + 1859.0*k4/4104.0 - 11.0*k5/40.0)
		v = v + (25.0*k1/216.0 + 1408.0*k3/2565.0 + 2197.0*k4/4104.0 - k5/5.0)
		e = k1/360.0 - 128.0*k3/4275.0 - 2197.0*k4/75240.0 + k5/50.0 + 2.0*k6/55.0
		error=abs(maxval(e))
		WRITE (*, *)"x y error h:",v,error,h
		if (tol>=error) then
			a=0.2
		else
			a=0.22
		end if
		h=h*abs((tol/error)**a)
		iter=iter+1
 END DO
END SUBROUTINE RungeKuttaFehlberg

end program
