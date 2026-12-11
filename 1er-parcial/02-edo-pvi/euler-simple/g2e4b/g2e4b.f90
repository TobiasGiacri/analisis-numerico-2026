program g2e4b
	use ej4
	implicit none
	max_i=4
	h=0.25
	call eulermod(vi,canteq,max_i,h)
	
	call system("gnuplot -persist script4b.p")
	
	contains 
		subroutine eulermod(vi,canteq,max_i,h)
			implicit none
			
			real, dimension(0:canteq), intent(in) :: vi
			integer, intent(in) :: canteq,max_i
			real, intent(in)::h
			integer i
			real, dimension(0:canteq) :: v,vp
			
			open(1, file="g2e4b.txt")
			
			write(*,fmt = '(I5,2F10.6)')0,vi
			write(1,fmt = '(I5,2F10.6)')0,vi
			
			v = vi
			
			do i=1,max_i
				vp = v_prima(v)
				v = v + h*(vp + v_prima(v + h*vp))/2.0 
				write(*,fmt = '(I5,2F10.6)')i,v
				write(1,fmt = '(i5,2F10.6)')i,v
			end do 
	
			close(1)
			
		end subroutine eulermod
end program
