program g2e12
	use e12
	implicit none 
	
	h = 0.05
	max_i = 20
	
	call rungekutta(vi,canteq,max_i,h)
	call system("gnuplot -persist script12.p")
end program
