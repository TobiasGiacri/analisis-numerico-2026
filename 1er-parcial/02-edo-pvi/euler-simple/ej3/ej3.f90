program ej3
implicit none
	real(8),dimension(0:1)::vi,vii
	real(8) ::h
	h=0.1
	vi=[0.,1.]
	vii=[0.,1.]
	write(*,*)"funcion 1, h=0.1, [0;0.5]"
	call eulersimple1(vi,h)
	write(*,*)"funcion 1, h=0.1, [0;1]"
	call eulersimple2(vii,h)
contains

FUNCTION v_prima1(v)
	REAL(8), DIMENSION(0:1) :: v, v_prima1
	v_prima1(0) = 1.0
	v_prima1(1) = exp(-v(0))-3.*v(1)
END FUNCTION v_prima1

FUNCTION v_prima2(v)
	REAL(8), DIMENSION(0:1) :: v, v_prima2
	v_prima2(0) = 1.0
	v_prima2(1) = v(0)*v(1)+v(0)+v(1)
END FUNCTION v_prima2
SUBROUTINE EulerSimple1(vi, h)
	REAL(8), INTENT(IN), DIMENSION(0:1) :: vi
	REAL(8), INTENT(IN) :: h
	REAL(8), DIMENSION(0:1) :: v
	real(8) :: deltax
	OPEN (2, FILE = 'prueba1.dat')
	WRITE (*, *)"x0 y0:",vi
	WRITE (2, '(2F10.6)') vi
	WRITE (2, '(2F10.6)') vi
	v = vi
	deltax=0.
	do While (deltax<=0.5) 
		v = v + h*v_prima1(v)
		WRITE (*, *)"x y:",v
		WRITE (2, '(3F10.6)') v
		deltax=deltax+h
	END DO
	CLOSE (2)
END SUBROUTINE EulerSimple1

SUBROUTINE EulerSimple2(vi, h)
	REAL(8), INTENT(IN), DIMENSION(0:1) :: vi
	REAL(8), INTENT(IN) :: h
	REAL(8), DIMENSION(0:1) :: v
	real(8) :: deltax
	OPEN (2, FILE = 'prueba2.dat')
	WRITE (*, *)"x0 y0:",vi
	WRITE (2, '(2F10.6)') vi
	v = vi
	deltax=0.
	do While (deltax<=1.) 
		v = v + h*v_prima1(v)
		WRITE (*, *)"x y:",v
		WRITE (2, '(3F10.6)') v
		deltax=deltax+h
	END DO
	CLOSE (2)
END SUBROUTINE EulerSimple2

end program
