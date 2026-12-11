program ej6
implicit none
real(8),dimension(0:1)::v
real(8),dimension(0:3)::sn
integer :: i
v=[0.0,0.]
i=0
write(*,*)"RK h=0.2"
call RungeKutta(v,0.2,sn,i)
write(*,*)"RK h=0.1"
call RungeKutta(v,0.1,sn,i)
WRITE (*, '(A,F10.6,A,F10.6)')"diferencia en y(1)= ", abs(abs(sn(0))-abs(sn(2)))," diferencia en y(2)= ",abs(abs(sn(1))-abs(sn(3)))
contains
FUNCTION v_prima(v)
	REAL(8), DIMENSION(0:1) :: v, v_prima
	v_prima(0) = 1.0
	v_prima(1) = v(0)*v(1)+1.
END FUNCTION v_prima
SUBROUTINE RungeKutta(vi, h, sn, i)
	REAL(8), INTENT(IN), DIMENSION(0:1) :: vi
	real(8), intent(inout),dimension(0:3)::sn
	integer, intent(inout) :: i
	REAL :: h
	REAL(8), DIMENSION(0:1) :: v, k1, k2, k3, k4
	WRITE (*, '(2F10.6)') vi
	v = vi
	DO while (v(0)<2)
		k1 = h*v_prima(v)
		k2 = h*v_prima(v+k1/2.0)
		k3 = h*v_prima(v+k2/2.0)
		k4 = h*v_prima(v+k3)
		v = v + (k1 + 2.0*k2 + 2.0*k3 +k4)/6.0
		WRITE (*, '(2F10.6)') v
		if (v(0)>=1.0 .and. v(0)<1.1 .OR. v(0)>=2.0 .and. v(0)<2.1) then
			sn(i)=v(1)
			i=i+1
		end if
	END DO
END SUBROUTINE RungeKutta
end program
