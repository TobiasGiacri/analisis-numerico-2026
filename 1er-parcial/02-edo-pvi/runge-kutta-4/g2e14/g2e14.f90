program g2e14
	use e14
	implicit none
	
	h=0.2
	max_i = 30
	
	call rungekuttafehl(vi,canteq,max_i,h)
	call system("gnuplot -persist script14.p")
end program
