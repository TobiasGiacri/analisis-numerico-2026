module e16
	implicit none
	integer, parameter :: canteq = 6
	real, dimension(0:canteq) :: vi = [0.0,0.0,0.0,0.0,0.0,0.0,0.0],v
	real h
	
	contains 
		function v_prima(v)
			real, dimension(0:canteq) :: v,v_prima
			
			v_prima(0) = 1.0
			v_prima(1) = v(2)
			v_prima(2) = (1.0 - 0.1*v(2) - 1.0*v(1) + 0.1*v(4) +1.0*v(3))
			v_prima(3) = v(4)
			v_prima(4) = 0.1*v(2) + 1.0*v(1) + 0.1*v(4) + (1.0 + 1.0)*v(3) - 1.0*v(5)
			v_prima(5) = v(6)
			v_prima(6) = -1.0*v(6) + 1.0*v(3) + (1.0 + 1.0)*v(5)
			
		end function v_prima
		
		subroutine rungekutta(v)
			implicit none
			real, dimension(0:canteq),intent(inout) :: v
			real, dimension(0:canteq)::k1,k2,k3,k4
	
				k1 = h*v_prima(v)
				k2 = h*v_prima(v + k1/2.0)
				k3 = h*v_prima(v + k2/2.0)
				k4 = h*v_prima(v + k3)
				v = v + (k1 + 2.0*k2 + 2.0*k3 + k4)/6.0
				
		end subroutine rungekutta
end module
