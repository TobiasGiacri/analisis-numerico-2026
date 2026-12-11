module modparcial
	implicit none
	integer, parameter :: canteq = 4
	real(8), dimension(0:canteq) :: vi = [10.0,1.15,0.9,0.0,0.0]
	real(8) h,e
	
	contains 
		function v_prima(v)
			real(8), dimension(0:canteq)::v,v_prima
			
			v_prima(0) = 1.0
			v_prima(1) = (-0.75*v(1)*(v(2)**2))/vi(0)
			v_prima(2) = (-2.0*(0.75*v(1)*(v(2)**2)))/vi(0)
			v_prima(3) = (0.75*v(1)*(v(2)**2) - (0.15*v(3)) + (0.025*v(4)) )/vi(0)
			v_prima(4) = ((0.15*v(3)) - (0.025*v(4)))/vi(0)
			
 		end function v_prima
		
		subroutine rungekutta(vi,canteq,h)
			implicit none
			real(8), intent(inout), dimension(0:canteq) :: vi
			real(8), intent(inout) :: h
			integer, intent(in) :: canteq
			real(8), dimension(0:canteq)::v,k1,k2,k3,k4
		
			open(1, file = "datosrk.txt")
			write(*,'(5F10.6)')vi
			write(1,'(5F10.6)')vi
			v = vi
			do while (v(0)<=100)
				k1 = h*v_prima(v)
				k2 = h*v_prima(v + (k1/2.0))
				k3 = h*v_prima(v + (k2/2.0))
				k4 = h*v_prima(v + k3)
				v = v + (k1 + (2.0*k2) + (2.0*k3) + k4)/6.0
				
				write(*,'(5F10.6)')v
				write(1,'(5F10.6)')v
				
			end do 
			close(1)
		end subroutine rungekutta
		
		subroutine eulersimple(vi)
			real(8), intent(inout), dimension(0:canteq):: vi
			real(8), dimension(0:canteq):: v
			v = vi
			
			open(2, file = "datoseuler.txt")
			
			write(*,'(5F10.6)')vi
			write(2,'(5F10.6)')vi
			
			do while (v(0)<=100)
				v = v + h*v_prima(v)
				write(*,'(5F10.6)')v
				write(2,'(5F10.6)')v
			end do 
			close(2)
		end subroutine
	
end module
