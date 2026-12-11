program g2e8b
	use e8b
	implicit none
	h = 0.1
	tol = 0.0005
	max_i = 50
	
	call rungekuttafehl(vi,canteq,max_i,h,tol)
	call system("gnuplot -persist script8b.p")
end program 
