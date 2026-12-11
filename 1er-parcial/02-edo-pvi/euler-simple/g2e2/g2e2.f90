program g2e2
	use ej2
	implicit none
	integer i,maxi
	real h,s
	maxi = 90
	h=0.001
	
	open(1,file = "g2e2.txt")
	write(*,'(2F10.6, F10.6)')v,v(1)
	write(1,'(2F10.6, F10.6)')v,v(1)
	
	do i=1,maxi
		v = eulersimple(v)
		s = s_exacta(v)
		write(*,'(2F10.6, F10.6)')v,s
		write(1,'(2F10.6, F10.6)')v,s
	end do 
	
	close(1)
	
	call system("gnuplot -persist scriptg2e2.p")
	contains 
		function eulersimple(v)
			real, dimension(0:cantec):: eulersimple,v
			eulersimple = v + h*v_prima(v)
		end function 
end program 
