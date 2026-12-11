module ej3
	integer, parameter :: cantec=1
	real, parameter :: e=2.718
	real, dimension(0:cantec) :: v = [0.0,1.0]
	contains 
		function v_prima(v)
			real, dimension(0:cantec)::v_prima,v
			v_prima(0)=1.0
			v_prima(1)=v(0)+v(1)+v(0)*v(1)
		end function 
end module 
