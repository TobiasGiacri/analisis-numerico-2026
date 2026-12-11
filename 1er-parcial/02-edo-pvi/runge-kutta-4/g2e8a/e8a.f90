module e8a
	implicit none
	integer, parameter :: canteq = 1
	real, dimension(0:canteq) :: vi = [0.0,1.0]
	real h,tol
	integer max_i
	contains 
		function v_prima(v)
				real, dimension(0:canteq)::v,v_prima
			
				v_prima(0) = 1.0
				v_prima(1) = -v(1)/(1.0 + v(0)**2)
			end function v_prima
		
		subroutine rungekutta(vi,canteq,max_i,h,tol)
			implicit none
			real, intent(in), dimension(0:canteq) :: vi
			real, intent(inout) :: h,tol
			integer, intent(in) :: canteq,max_i
			integer i
			real, dimension(0:canteq)::v,v1,k1,k2,k3,k4
		
			open(1, file = "g2e8a.txt")
			write(*,'(I5,2F10.6)')0,vi
			write(1,'(I5,2F10.6)')0,vi
			v = vi 
			v1 = vi
			do i=1,max_i
				k1 = h*v_prima(v)
				k2 = h*v_prima(v + k1/2.0)
				k3 = h*v_prima(v + k2/2.0)
				k4 = h*v_prima(v + k3)
				v = v + (k1 + 2.0*k2 + 2.0*k3 + k4)/6.0
				k1 = (h/2.0)*v_prima(v1)
				k2 = (h/2.0)*v_prima(v1 + k1/2.0)
				k3 = (h/2.0)*v_prima(v1 + k2/2.0)
				k4 = (h/2.0)*v_prima(v1 + k3)
				v1 = v1 + (k1 + 2.0*k2 + 2.0*k3 + k4)/6.0
				write(*,'(I5,2F10.6)')i,v
				write(1,'(I5,2F10.6)')i,v
				call estrategia1(v,v1,tol,h)
			end do 
			close(1)
		end subroutine rungekutta
		
		subroutine estrategia1(v,v1,tol,h)
			real, dimension(:),intent(in)::v,v1
			real, intent(in)::tol
			real, intent(inout):: h
			real dif
			
			dif = abs(v(1)-v1(1))
			
			if (dif > tol) then
				h = h/2
			end if
		end subroutine estrategia1
end module 	
