module e8b
	implicit none
	integer, parameter :: canteq=1
	real, parameter :: nroe = 2.718
	real, dimension(0:canteq) :: vi = [0.0,1.0]
	real h,tol
	integer max_i
	contains 
	function v_prima(v)
		real,dimension(0:canteq)::v,v_prima
		v_prima(0)=1.0
		v_prima(1)= 3*v(1) + nroe**(1.0+v(0))
	end function
	
	subroutine rungekuttafehl(vi,canteq,max_i,h,tol)
			implicit none 
			real, intent(in), dimension(0:canteq) :: vi
			real, intent(inout) :: h
			real, intent(in) :: tol
			integer, intent(in) :: max_i,canteq
			integer i
			real, dimension(0:canteq) :: v,k1,k2,k3,k4,k5,k6,e
			
			open(1, file = "g2e8b.txt")
			
			write(*,'(I5,4F15.6)')0,vi,0.0,0.0
			write(1,'(I5,4F15.6)')0,vi,0.0,0.0
			
			v = vi
			
			do i=1,max_i
				k1=h*v_prima(v)
				k2=h*v_prima(v+k1/4.)
				k3=h*v_prima(v+(3.*k1+9.*k2)/32.)
				k4=h*v_prima(v+(1932.*k1 - 7200.*k2 + 7296.*k3)/2197.)
				k5=h*v_prima(v+439.*k1/216.-8.*k2 + 3680.*k3/513.-845.*k4/4104.)
				k6=h*v_prima(v-8.*k1/27.+2.*k2-3544.*k3/2565.+1859.*k4/4104.-11.*k5/40.)
				v=v+(25.*k1/216.+1408.*k3/2565.+2197.*k4/4104.-k5/5.)
				e=k1/360.-128.*k3/4275.-2197*k4/75240.+k5/50.+2.*k6/55.
				write(*,'(I5,4F15.6)')i,v,e
				write(1,'(I5,4F15.6)')i,v,e
				call estrategia2(e(1),h,tol)
			end do
		end subroutine 
		
		subroutine estrategia2(error,h,tol)
			real, intent(in) :: tol,error
			real, intent(inout) :: h
			real alfa
				
			if(tol>=error)then
				alfa = 0.2
			else 
				alfa = 0.22
			end if
			h  = h*((tol/error)**alfa)
		end subroutine
end module
