program g2e4a
	use ej4
	implicit none
	max_i=4
	h=0.5
	call eulermod(vi,canteq,max_i,h)
	
	call system("gnuplot -persist script4a.p")
	
	contains 
		subroutine eulermod(vi,canteq,max_i,h)
			implicit none
			
			real, dimension(0:canteq), intent(in) :: vi
			integer, intent(in) :: canteq,max_i
			real, intent(in)::h
			integer i
			real, dimension(0:canteq) :: v,vp
			
			open(1, file="g2e4a.txt")
			
			write(*,fmt = '(2F10.6)')vi
			write(1,fmt = '(2F10.6)')vi
			v = vi
			do i=1,max_i
				vp = v_prima(v)
				v = v + h*(vp + v_prima(v + h*vp))/2.0
				write(*,fmt = '(2F10.6)')v
				write(1,fmt = '(2F10.6)')v
			end do 
	
			close(1)
			
		end subroutine eulermod
end program
