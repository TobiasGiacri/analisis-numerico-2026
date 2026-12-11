program ej8
implicit none
	real(8),dimension(1:10)::vec
	vec=0.
	vec(10)=100.
	write(*,*)"solucion con metodo explicito h=1pulgada(2.54cm), deltaT=5/6"
	call metodoExplicito(vec,10,2.54,5./6.)
contains
subroutine metodoExplicito(vec,n,deltax,deltat)
	real(8),intent(inout), dimension(:) :: vec
	real:: deltax,deltat
	integer,intent(in)::n
	integer::iter,i
	real(8)::r,acum
	real(8),dimension(1:n)::vecant
	
	r=(0.13*deltat)/(0.11*7.8*(deltax)**2.)
	acum=0.
	iter=0
	write (*,*)acum,vec
	do while (iter<10)
		if (iter==1) then
			vecant(n)=0.
			vec(n)=0.
		end if
		vecant=vec
		do i=2,n-1
			vec(i)=r*(vecant(i-1)+vecant(i+1))+(1.-2.*r)*vecant(i)
		end do
		acum=acum+deltat
		write(*,*)acum,vec
		iter=iter+1
	end do
end subroutine



end program
