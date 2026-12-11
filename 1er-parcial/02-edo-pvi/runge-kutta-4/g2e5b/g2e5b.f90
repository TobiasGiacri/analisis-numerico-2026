program g2e5b
	use rungekutta4to
	implicit none
	h = 0.1
	max_i = 20
	
	call rungekutta(vi,canteq,max_i,h)
	
	call system("gnuplot -persist script5b.p")
end program

