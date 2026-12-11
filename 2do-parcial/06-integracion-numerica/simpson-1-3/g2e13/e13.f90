module e13
	implicit none
	integer,parameter :: canteq = 4
	real, dimension(0:canteq) :: vi = [0.0,-5.0,0.0,7.0,0.0],v,v1
	real h,h1,tol
	
	contains 
		function v_prima(v)
			real, dimension(0:canteq)::v,v_prima
			
			v_prima(0) = 1.0
			v_prima(1) = v(2)
			v_prima(2) = (-41.0*v(2) + 8.80*(v(3)-v(1)) - 6.10*v(1))/174.0
			v_prima(3) = v(4)
			v_prima(4) = -1.0*(21.0*v(4) + 5.80*v(3) + 8.80*(v(3)-v(1)))/132.0

		end function v_prima
		
		subroutine rungekutta(v,h)
			implicit none
			real, intent(inout),dimension(:) :: v
			real, intent(in) :: h
			real, dimension(0:canteq)::k1,k2,k3,k4
		
				k1 = h*v_prima(v)
				k2 = h*v_prima(v + k1/2.0)
				k3 = h*v_prima(v + k2/2.0)
				k4 = h*v_prima(v + k3)
				v = v + (k1 + 2.0*k2 + 2.0*k3 + k4)/6.0

		end subroutine rungekutta
		
		subroutine estrategia1(v,v1,h,tol)
			real, dimension(:), intent(in):: v,v1
			real, intent(inout) :: h
			real, intent(in) :: tol
			real dif
			
			dif = maxval(abs(v-v1))
			
			if (dif>tol) then
				h = h/2
			end if
		end subroutine 
end module
