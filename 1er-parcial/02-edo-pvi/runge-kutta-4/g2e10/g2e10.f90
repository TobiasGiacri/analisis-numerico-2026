program g2e10
	use e10
	implicit none 
	h = 0.1
	tol = 0.005
	max_i = 50
	
	call rungekuttafehl(vi,canteq,max_i,h,tol)
	
	call system ("gnuplot -persist script10.p") 
end program
