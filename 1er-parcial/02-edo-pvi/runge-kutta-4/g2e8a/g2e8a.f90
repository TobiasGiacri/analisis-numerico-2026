program g2e8a
	use e8a
	implicit none 
	tol = 0.005
	h = 0.1
	max_i = 30
	call rungekutta(vi,canteq,max_i,h,tol)
	
	call system("gnuplot -persist script8a.p") 
end program 
