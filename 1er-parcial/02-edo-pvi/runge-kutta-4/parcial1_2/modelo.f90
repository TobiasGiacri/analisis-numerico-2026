module modeloec
	implicit none
	integer, parameter :: canteq=4
	real, dimension(0:canteq) :: vi = [10.0,1.15,0.9,0.0,0.0]
	
	contains 
	function v_prima(v)
		real(8), dimension(0:canteq)::v,v_prima
			
		v_prima(0) = 1.0
		v_prima(1) = (-0.75*v(1)*(v(2)**2))/vi(0)
		v_prima(2) = (-2.0*(0.75*v(1)*(v(2)**2)))/vi(0)
		v_prima(3) = (0.75*v(1)*(v(2)**2) - (0.15*v(3)) + (0.025*v(4)) )/vi(0)
		v_prima(4) = ((0.15*v(3)) - (0.025*v(4)))/vi(0)
			
 	end function v_prima
end module
