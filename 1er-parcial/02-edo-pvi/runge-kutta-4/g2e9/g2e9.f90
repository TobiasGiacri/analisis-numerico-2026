program g2e9	
	use e9
	implicit none
	h = 0.5
	call rungekuttafehl(vi,canteq,h)
	call system("gnuplot -persist script9.p")
end program
