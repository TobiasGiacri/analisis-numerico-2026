program g1e17
	implicit none
	integer n
	print*,'ingrese un numero'
	read*,n
	call fibonacci(n)
	call system("gnuplot -persist g1e17.p")
contains 
	subroutine fibonacci(n)
		implicit none
		integer, intent(in) :: n
		integer a,b,c,i
		a=0
		b=1
		open(unit = 1, file ='data.txt')
		do i=1,n
			c=a+b
			write(1,'(2I3)')i,a
			a=b
			b=c
		end do
		close(1)
	end subroutine fibonacci
end program
