PROGRAM EDOSo1
IMPLICIT NONE
	REAL(8), DIMENSION(0:1) :: vi
	real(8) :: h
	integer :: cant_iter
	print *,"ingrese valor de x0 e y0"
	read *,vi(0),vi(1)
	print *,"ingrese valor de h"
	read *,h
	print *,"ingrese cantidad de iteraciones"
	read *,cant_iter

CONTAINS 

subroutine EulerS(vi,h,cant_iter)
	REAL(8),intent(in), DIMENSION(0:1) :: vi
	real(8),intent(in) :: h
	integer,intent(in) :: cant_iter
	INTEGER :: iter
	REAL(8), DIMENSION(0:1) :: v
	v=vi
	
	WRITE (*, *) 0, v
	DO iter = 1, cant_iter
		v = v + h*v_prima(v)
		WRITE(*, '(2F10.6)') v(0), v(1)
	END DO
end subroutine EulerS

subroutine EulerSMejorado(vi,h,cant_iter)
	REAL(8),intent(in), DIMENSION(0:1) :: vi
	real(8),intent(in) :: h
	integer,intent(in) :: cant_iter
	INTEGER :: iter
	REAL(8), DIMENSION(0:1) :: v,vp
	v=vi
	
	WRITE (*, *) 0, v

	DO iter = 1, cant_iter
		vp = v_prima(v)
		v = v + h*(vp + v_prima(v + h*vp))/2.0 
		WRITE (*, *) iter, v
	END DO
end subroutine EulerSMejorado

subroutine RungeKutta4(vi,h,cant_iter)
	REAL(8),intent(in), DIMENSION(0:1) :: vi
	real(8),intent(in) :: h
	integer,intent(in) :: cant_iter
	INTEGER :: iter
	REAL(8), DIMENSION(0:1) :: v,k1,k2,k3,k4
	v=vi
	
	WRITE (*, *) 0, v

	DO iter = 1, cant_iter
		k1 = h*v_prima(v)
		k2 = h*v_prima(v+k1/2.0)
		k3 = h*v_prima(v+k2/2.0)
		k4 = h*v_prima(v+k3)
		v = v + (k1 + 2.0*k2 + 2.0*k3 +k4)/6.0
		WRITE (*, *) iter, v
	END DO
end subroutine RungeKutta4

subroutine RungeKuttaFehlberg(vi,h,cant_iter)
	REAL(8),intent(in), DIMENSION(0:1) :: vi
	real(8),intent(in) :: h
	integer,intent(in) :: cant_iter
	INTEGER :: iter
	REAL(8), DIMENSION(0:1) :: v,k1,k2,k3,k4,k5,k6,e
	v=vi
	
	WRITE (*, *) 0, v
	DO iter = 1, cant_iter
		k1 = h*v_prima(v)
		k2 = h*v_prima(v + k1/4.0)
		k3 = h*v_prima(v + (3.0*k1 + 9.0*k2)/32.0)
		k4 = h*v_prima(v + (1932.0*k1 - 7200.0*k2 + 7296.0*k3)/2197.0)
		k5 = h*v_prima(v + 439.0*k1/216.0 - 8.0*k2 + 3680.0*k3/513.0 - 845.0*k4/4104.0)
		k6 = h*v_prima(v - 8.0*k1/27.0 + 2.0*k2 - 3544.0*k3/2565.0 + 1859.0*k4/4)
		v = v + (25.0*k1/216.0 + 1408.0*k3/2565.0 + 2197.0*k4/4104.0 - k5/5.0)
		e = k1/360.0 - 128.0*k3/4275.0 - 2197.0*k4/75240.0 + k5/50.0 + 2.0*k6/55.0
		WRITE (*, *) iter, v
	END DO
end subroutine RungeKuttaFehlberg

subroutine EulerSH1(vi,h,cant_iter)
	REAL(8),intent(in), DIMENSION(0:1) :: vi
	real(8),intent(inout) :: h
	integer,intent(in) :: cant_iter
	INTEGER :: iter
	REAL(8), DIMENSION(0:1) :: v,v2
	real(8) :: tol
	write(*,*)'ingrese tolerancia'
	read(*,*)tol
	v=vi
	v2=vi
	WRITE (*, *) 0, v
	DO iter=1,cant_iter
		v = v + h*v_prima(v)
		v2= v2 + (h/2.)*v_prima(v)
		v2= v2 + (h/2.)*v_prima(v)
		h=calh1(v,v2,tol,h)
		WRITE(*, '(3F10.6)') v(0), v(1),h
	END DO
end subroutine EulerSH1

subroutine EulerSMejoradoH1(vi,h,cant_iter)
	REAL(8),intent(in), DIMENSION(0:1) :: vi
	real(8),intent(inout) :: h
	integer,intent(in) :: cant_iter
	INTEGER :: iter
	REAL(8), DIMENSION(0:1) :: v,vp,v2
	real(8) :: tol
	write(*,*)'ingrese tolerancia'
	read(*,*)tol
	v=vi
	v2=vi
	WRITE (*, *) 0, v

	DO iter = 1, cant_iter
		vp = v_prima(v)
		v = v + h*(vp + v_prima(v + h*vp))/2.0
		v2 = v2 + (h/2.)*(vp + v_prima(v2 + (h/2.)*vp))/2.0
		v2 = v2 + (h/2.)*(vp + v_prima(v2 + (h/2.)*vp))/2.0
		h=calh1(v,v2,tol,h)
		WRITE (*, *) iter, v, h
	END DO
end subroutine EulerSMejoradoH1

subroutine RungeKutta4H1(vi,h,cant_iter)
	REAL(8),intent(in), DIMENSION(0:1) :: vi
	real(8),intent(inout) :: h
	integer,intent(in) :: cant_iter
	INTEGER :: iter
	REAL(8), DIMENSION(0:1) :: v,k1,k2,k3,k4,v2
	real(8) :: tol
	write(*,*)'ingrese tolerancia'
	read(*,*)tol
	v=vi
	v2=vi
	WRITE (*, *) 0, v

	DO iter = 1, cant_iter
		k1 = h*v_prima(v)
		k2 = h*v_prima(v+k1/2.0)
		k3 = h*v_prima(v+k2/2.0)
		k4 = h*v_prima(v+k3)
		v = v + (k1 + 2.0*k2 + 2.0*k3 +k4)/6.0
		v2 = v2 + (k1/2.0 + 2.0*k2/2.0 + 2.0*k3/2.0 +k4/2.0)/6.0
		v2 = v2 + (k1/2.0 + 2.0*k2/2.0 + 2.0*k3/2.0 +k4/2.0)/6.0
		h=calh1(v,v2,tol,h)
		WRITE (*, *) iter, v,h
	END DO
end subroutine RungeKutta4H1

subroutine RungeKuttaFehlbergH2(vi,h,cant_iter)
	REAL(8),intent(in), DIMENSION(0:1) :: vi
	real(8),intent(inout) :: h
	integer,intent(in) :: cant_iter
	INTEGER :: iter
	REAL(8), DIMENSION(0:1) :: v,k1,k2,k3,k4,k5,k6,e
	real(8) :: tol
	write(*,*)'ingrese tolerancia'
	read(*,*)tol
	v=vi
	
	WRITE (*, *) 0, v
	DO iter = 1, cant_iter
		k1 = h*v_prima(v)
		k2 = h*v_prima(v + k1/4.0)
		k3 = h*v_prima(v + (3.0*k1 + 9.0*k2)/32.0)
		k4 = h*v_prima(v + (1932.0*k1 - 7200.0*k2 + 7296.0*k3)/2197.0)
		k5 = h*v_prima(v + 439.0*k1/216.0 - 8.0*k2 + 3680.0*k3/513.0 - 845.0*k4/4104.0)
		k6 = h*v_prima(v - 8.0*k1/27.0 + 2.0*k2 - 3544.0*k3/2565.0 + 1859.0*k4/4)
		v = v + (25.0*k1/216.0 + 1408.0*k3/2565.0 + 2197.0*k4/4104.0 - k5/5.0)
		e = k1/360.0 - 128.0*k3/4275.0 - 2197.0*k4/75240.0 + k5/50.0 + 2.0*k6/55.0
		h=calh2(tol,e,h)
		WRITE (*, *) iter, v,h
	END DO
end subroutine RungeKuttaFehlbergH2

FUNCTION calh2(tol,e,h)
	real(8), intent(in), dimension(:)::e
	real(8), intent(in) :: tol
	real(8) :: calh2,a,h
	if (tol>=maxval(e)) then
		a=0.22
	else
		a=0.2
	end if
	calh2=h*abs((tol/maxval(e)))**a

END FUNCTION calh2

FUNCTION calh1(v,v2,tol,h)
	real(8),intent(in), dimension(:) :: v,v2
	real(8),intent(in) :: tol,h
	real(8) :: calh1
	if (abs(maxval(v)-maxval(v2))>tol) then
			calh1=h/2.
		else
			if (abs(maxval(v)-maxval(v2))<(tol/5.)) then
				calh1=2.*h
			end if
		end if
end function calh1

FUNCTION v_prima(v)
REAL(8), DIMENSION(0:1) :: v, v_prima
 v_prima(0) = 1.0
 v_prima(1) = v(0)*v(1)**(1/3.)
END FUNCTION v_prima

END PROGRAM EDOSo1
