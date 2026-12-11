program g1e18
	implicit none
	integer n
	print*,'ingrese un numero'
	read*,n
	call funcion(n)
	call system("gnuplot -persist g1e18.p")
contains 
	subroutine funcion(n)
		implicit none
		integer, intent(in) :: n
		integer a,b,c,i
		a=0
		b=0
		c=0
		open(unit = 1, file ='data.txt')
		do i=0,n
			a=i+1
			b=i+2
			c=i+3
			write(1,'(2I3)', advance ='no')i
			write(1,'(2I3)', advance ='no')a
			write(1,'(2I3)', advance ='no')b
			write(1,'(2I3)', advance ='yes')c		
		end do
		close(1)
	end subroutine funcion
end program

