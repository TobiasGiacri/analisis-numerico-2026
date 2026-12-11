program ej2
implicit none
	real(8),dimension(0:1)::vi
	real(8) ::h
	h=0.001
	vi=[0.,5.]
	call EulerSimple(vi,h)
	h=0.01
	Write(*,*)
	call EulerSimple(vi,h)
contains
FUNCTION v_prima(v)
	REAL(8), DIMENSION(0:1) :: v, v_prima
	v_prima(0) = 1.0
	v_prima(1) = -20.*v(1)+7.*exp(-0.5*v(0))
END FUNCTION v_prima

SUBROUTINE EulerSimple(vi, h)
	REAL(8), INTENT(IN), DIMENSION(0:1) :: vi
	REAL(8), INTENT(IN) :: h
	REAL(8), DIMENSION(0:1) :: v
	real(8) :: deltax
	OPEN (2, FILE = 'prueba.dat')
	WRITE (*, '(I5, 2F10.6)') 0, vi
	v = vi
	deltax=0.
	do While (deltax<=0.09) 
		v = v + h*v_prima(v)
		WRITE (*, '(3F10.6)') v,error(v)
		WRITE (2,'(2F10.6)') v
		deltax=deltax+h
	END DO
	CLOSE (2)
END SUBROUTINE EulerSimple

function error(vi)
	REAL(8), INTENT(IN), DIMENSION(0:1) :: vi
	real(8)::f,error
	f=5.*exp(-20.*vi(0))+7.*(exp(-0.5*vi(0))-exp(-20.*vi(0)))/19.5
	error=abs(vi(1)-f)
end function error

end program ej2
