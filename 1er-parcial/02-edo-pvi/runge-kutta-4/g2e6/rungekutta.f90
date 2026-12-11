module rungekutta4to
	integer,parameter :: canteq=1
	real, dimension(0:canteq) :: vi = [0.0,0.0]
	integer max_i
	real h
	
	contains
		
		function v_prima(v)
			real, dimension(0:canteq)::v,v_prima
			
			v_prima(0) = 1.0
			v_prima(1) = v(0)*v(1) + 1.0 
		end function v_prima
		
		subroutine rungekutta(vi,canteq,max_i,h)
			implicit none
			real, intent(in), dimension(0:canteq) :: vi
			real, intent(in) :: h
			integer, intent(in) :: canteq,max_i
			integer i
			real, dimension(0:canteq)::v,k1,k2,k3,k4
		
			open(1, file = "g2e6.txt")
			write(*,'(I5,2F10.6)')0,vi
			write(1,'(I5,2F10.6)')0,vi
			v = vi
		
			do i=1,max_i
				k1 = h*v_prima(v)
				k2 = h*v_prima(v + k1/2.0)
				k3 = h*v_prima(v + k2/2.0)
				k4 = h*v_prima(v + k3)
				v = v + (k1 + 2.0*k2 + 2.0*k3 + k4)/6.0
			
				write(*,'(I5,2F10.6)')i,v
				write(1,'(I5,2F10.6)')i,v
				
			end do 
			close(1)
		end subroutine rungekutta
end module 
