program g2e11
	use e11
	implicit none
	h = 0.2
	max_i = 10
	call rungekutta(vi,canteq,max_i,h)
	call system("gnuplot -persist script11.p")
	
end program
