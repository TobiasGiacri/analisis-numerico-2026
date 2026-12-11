PROGRAM g1e6
IMPLICIT NONE
INTEGER fact,i,n
	write(*,*)'ingrese n'
	read(*,*)n
	fact=n
	do i=1,n-1,1
		fact = fact*(n-i)
	end do
	write(*,*)fact
END
