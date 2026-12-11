program ej6
implicit none
	real(8),dimension(1:5)::vec,vec2
	vec=0.
	vec(2)=sin(3.15*0.25)
	vec(3)=sin(3.15*0.5)
	vec(4)=sin(3.15*0.75)
	write(*,*)"solucion con metodo explicito h=0.25, deltaT=0.01"
	write(*,*)"t x=0 x=0.25 x=0.5 x=0.75 x=1"
	call metodoExplicito(vec,5,0.25,0.01)
	vec2=0.
	vec2(2)=cos(3.15*(0.25-0.5))
	vec2(3)=cos(3.15*(0.5-0.5))
	vec2(4)=cos(3.15*(0.75-0.5))
	write(*,*)"solucion con metodo explicito h=0.25, deltaT=0.09"
	write(*,*)"t x=0 x=0.25 x=0.5 x=0.75 x=1"
	call metodoExplicito(vec,5,0.25,0.09)
contains
subroutine metodoExplicito(vec,n,deltax,deltat)
	real(8),intent(inout), dimension(:) :: vec
	real:: deltax,deltat
	integer,intent(in)::n
	integer::iter,i
	real(8)::r,acum
	real(8),dimension(1:n)::vecant
	
	r=deltat/(deltax)**2.
	acum=0.
	iter=0
	write (*,*)acum,vec
	do while (iter<10)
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
