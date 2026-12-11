program g2e6
	use rungekutta4to
	implicit none
	h = 0.1
	max_i = 20
	
	call rungekutta(vi,canteq,max_i,h)
	
	call system("gnuplot -persist script6.p")
	
	h = 0.2
	max_i = 10
	
	call rungekutta(vi,canteq,max_i,h)
	
	call system("gnuplot -persist script6.p")
end program
