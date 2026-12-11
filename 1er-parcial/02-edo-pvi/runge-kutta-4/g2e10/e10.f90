module e10
	integer, parameter :: canteq = 2
	real, dimension(0:canteq) :: vi = [0.0,4.0,6.0]
	real h,tol
	integer i,max_i
	
	contains 
	
			function v_prima(v)
				real, dimension(0:canteq)::v,v_prima
			
				v_prima(0) = 1.0
				v_prima(1) = -0.5*v(1)
				v_prima(2) = 4.0 - 0.1*v(1) -0.3*v(2)
			
			end function v_prima
		
		subroutine rungekuttafehl(vi,canteq,max_i,h,tol)
			implicit none 
			real, intent(in), dimension(0:canteq) :: vi
			real, intent(inout) :: h,tol
			integer, intent(in) :: max_i,canteq
			real alfa,error
			integer i
			real, dimension(0:canteq) :: v,k1,k2,k3,k4,k5,k6,e
			
			open(1, file = "g2e10.txt")
			
			write(*,'(I5,6F15.6)')0,vi,0.0,0.0,0.0
			write(1,'(I5,6F15.6)')0,vi,0.0,0.0,0.0
			
			v = vi
			
			do i=1,max_i
				k1=h*v_prima(v)
				k2=h*v_prima(v+k1/4.0)
				k3=h*v_prima(v+(3.0*k1+k2*9.0)/32.0)
				k4=h*v_prima(v+(1932.0*k1-k2*7200.0+7296.0*k3)/2197.0)
				k5=h*v_prima(v+(439.0/216.0*k1-k2*8.0+3680.0/513.0*k3-845.0/4104.0*k4))
				k5=h*v_prima(v+(-8.0/27.0*k1+k2*2.0-3544.0/2565.0*k3-1859.0/4104.0*k4-11.0/40.0*k5))
				v=v+(25.0/216.0*k1+1408.0/2565.0*k3+2197.0/4104*k4-k5/5.0)
				e = (k1/360.0 - (128.0*k3)/4275.0 - (2197.0*k4)/75240.0 + k5/50.0 + (2.0*k6)/55.0)
				write(*,'(I5,6F15.6)')i,v,e
				write(1,'(I5,6F15.6)')i,v,e
				
				error = maxval(abs(e))
				if(tol>=error)then
					alfa = 0.2
				else
					alfa = 0.22
				end if
				
				h = h*(tol/error)**alfa
			end do
		end subroutine 

end module 
