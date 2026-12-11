program ej4
implicit none
real(8),dimension(0:1)::v
real(8)::h
h=0.5
v=[1.,-2.]
write(*,*)"funcion 1, h=0.5, [1,3]"
call EulerMOD(v,h,1)
write(*,*)"funcion 2, h=0.25, [0,1]"
h=0.25
v=[0.,1.]
call EulerMOD(v,h,2)
contains 
FUNCTION v_prima1(v)
! Definición de la Ecuacion Diferencial
REAL(8), DIMENSION(0:1) :: v, v_prima1
 v_prima1(0) = 1.0
 v_prima1(1) = 1./v(0)*(v(1)**2.0+v(1))
END FUNCTION v_prima1
FUNCTION v_prima2(v)
! Definición de la Ecuacion Diferencial
REAL(8), DIMENSION(0:1) :: v, v_prima2
 v_prima2(0) = 1.0
 v_prima2(1) = -v(0)*v(1)+4.*v(0)/v(1)
END FUNCTION v_prima2
SUBROUTINE EulerMOD(vi, h, f)
	REAL(8), INTENT(IN), DIMENSION(0:1) :: vi
	REAL(8), INTENT(IN) :: h
	integer, intent(in) :: f
	REAL(8), DIMENSION(0:1) :: v,vp
	WRITE (*, *)"x0 y0", vi
	v = vi
	if (f==1) then
		do While (v(0)<3)
			vp=v_prima1(v)
			v = v + h*(vp + v_prima1(v + h*vp))/2.0 
			WRITE (*, *)"x y", v
		END DO
	else
		do While (v(0)<1) 
			vp=v_prima2(v)
			v = v + h*(vp + v_prima2(v + h*vp))/2.0 
			WRITE (*, *)"x y", v
		END DO
	end if
END SUBROUTINE EulerMOD
end program 
