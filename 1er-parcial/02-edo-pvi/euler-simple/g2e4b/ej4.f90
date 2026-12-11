module ej4
	implicit none
	integer,parameter::canteq=1
	real, dimension(0:canteq)::vi = [0.0,1.0]
	integer max_i
	real h
	
	contains 
		function v_prima(v)
			real, dimension(0:canteq)::v,v_prima
			
			v_prima(0) = 1.0
			v_prima(1) = (-v(0)*v(1)) + (4.0*v(0))/v(1)
			
		end function v_prima
end module
