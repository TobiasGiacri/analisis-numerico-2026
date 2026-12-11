program g2e16
	use e16
	implicit none
	h = 0.01
	v = vi
	open(1,file='g2e16.txt')
	
	write(*,'(7F15.6)')vi
	write(1,'(7F15.6)')vi
	do while(v(0)<10)
		call rungekutta(v)
		write(*,'(7F15.6)')v
		write(1,'(7F15.6)')v
	end do
	
	call system("gnuplot -persist script16.p")
end program
