program g2e5b
	use eulermodificado
	implicit none
	h = 0.1
	max_i = 20
	
	call eulermod(vi,canteq,max_i,h)
	
	call system("gnuplot -persist script5a.p")
end program
