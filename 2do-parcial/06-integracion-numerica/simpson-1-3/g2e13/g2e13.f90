program g2e13
	use e13
	implicit none
	h = 0.1
	tol = 0.0001
	v=vi
	v1=vi
	open(1, file = "g2e13.txt")
	write(*,'(6F10.6)')h,vi
	write(1,'(6F10.6)')h,vi
	do while(v(0)<30)
		call rungekutta(v,h)
		write(*,'(5F10.6)')v
		write(1,'(5F10.6)')v
	end do
	close(1)
	call system("gnuplot -persist script13.p")
end program
