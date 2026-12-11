module e9
	implicit none
	integer,parameter :: canteq=1
	real, dimension(0:canteq) :: vi = [0.0,40.0]
	real h
	
	contains
		
		function v_prima(v)
			real, dimension(0:canteq)::v,v_prima
			
			v_prima(0) = 1.0
			v_prima(1) = -1.0*v(1)/25.0
			
		end function v_prima
		
		subroutine rungekuttafehl(vi,canteq,h)
			implicit none 
			real, intent(in), dimension(0:canteq) :: vi
			real, intent(in) :: h
			integer, intent(in) :: canteq
			real, dimension(0:canteq) :: v,k1,k2,k3,k4,k5,k6,e
			
			open(1, file = "g2e9.txt")
			
			write(*,'(4F15.6)')vi,0.0,0.0
			write(1,'(4F15.6)')vi,0.0,0.0
			
			v = vi
			
			do while (v(1) > 4.0)
				k1=h*v_prima(v)
				k2=h*v_prima(v+k1/4.0)
				k3=h*v_prima(v+(3.0*k1+k2*9.0)/32.0)
				k4=h*v_prima(v+(1932.0*k1-k2*7200.0+7296.0*k3)/2197.0)
				k5=h*v_prima(v+(439.0/216.0*k1-k2*8.0+3680.0/513.0*k3-845.0/4104.0*k4))
				k5=h*v_prima(v+(-8.0/27.0*k1+k2*2.0-3544.0/2565.0*k3-1859.0/4104.0*k4-11.0/40.0*k5))
				v=v+(25.0/216.0*k1+1408.0/2565.0*k3+2197.0/4104*k4-k5/5.0)
				e = (k1/360.0 - (128.0*k3)/4275.0 - (2197.0*k4)/75240.0 + k5/50.0 + (2.0*k6)/55.0)
				write(*,'(4F15.6)')v,e
				write(1,'(4F15.6)')v,e
			end do
				close(1)
				write(*,'(A,F15.6)')'El tiempo trasncurrido es:',v(0)
		end subroutine 

end module
