module eulermodificado
	implicit none
	integer,parameter::canteq=1
	real, dimension(0:canteq)::vi = [0.0,1.0]
	integer max_i
	real h
	
	contains 
		function v_prima(v)
			real, dimension(0:canteq)::v,v_prima
			
			v_prima(0) = 1.0
			v_prima(1) = -1/(1+v(1)**2)
			
		end function v_prima
		
		subroutine eulermod(vi,canteq,max_i,h)
			implicit none
			
			real, dimension(0:canteq), intent(in) :: vi
			integer, intent(in) :: canteq,max_i
			real, intent(in)::h
			integer i
			real, dimension(0:canteq) :: v,vp
			
			open(1, file="g2e5a.txt")
			
			write(*,fmt = '(I5,2F10.6)')0,vi
			write(1,fmt = '(I5,2F10.6)')0,vi
			v = vi
			do i=1,max_i
				vp = v_prima(v)
				v = v + h*(vp + v_prima(v + h*vp))/2.0
				write(*,fmt = '(I5,2F10.6)')i,v
				write(1,fmt = '(I5,2F10.6)')i,v
			end do 
	
			close(1)
			
		end subroutine eulermod
end module 
