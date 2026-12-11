module ej2
	integer, parameter :: cantec=1
	real, parameter :: e=2.718
	real, dimension(0:cantec) :: v = [0.0,5.0]
	contains 
		function v_prima(v)
			real, dimension(0:cantec)::v_prima,v
			v_prima(0)=1.0
			v_prima(1)=-20.0*v(1)+7.0*e**(-0.5*v(0))
		end function
		
		function s_exacta(v)
			real, dimension(0:cantec)::v
			real s_exacta
			s_exacta = 5*e**(-20*v(0)) + (7*(e**(-0.5*v(0))-e**(-20*v(0))))/19.5
		end function 
end module 
