program g2e3
	use ej3
	implicit none
	integer i,maxi
	real h
	maxi = 50
	h=0.01
	
	open(1,file = "g2e3.txt")
	write(*,'(2F10.6)')v
	write(1,'(2F10.6)')v
	
	do i=1,maxi
		v = eulersimple(v)
		write(*,'(2F10.6)')v
		write(1,'(2F10.6)')v
	end do 
	
	close(1)
	
	call system("gnuplot -persist g2e3.p")
	contains 
		function eulersimple(v)
			real, dimension(0:cantec):: eulersimple,v
			eulersimple = v + h*v_prima(v)
		end function 
end program 
