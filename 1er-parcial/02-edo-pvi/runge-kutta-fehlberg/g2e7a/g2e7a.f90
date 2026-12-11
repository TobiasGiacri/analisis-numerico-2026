program g2e7a
	use rungekuttafehlberg
	implicit none
	
	h=0.1
	max_i=20
	
	call rungekuttafehl(vi,canteq,max_i,h)
	
	call system("gnuplot -persist script7a.p")
end program 
