program ej7
implicit none
	real(8),dimension(1:5)::vec,vec2
	integer:: n
	n=5
	vec=0.
	vec(2)=sin(3.15*0.25)
	vec(3)=sin(3.15*0.5)
	vec(4)=sin(3.15*0.75)
	write(*,*)"solucion con crank-nicolson h=0.25, deltaT=0.01"
	write(*,*)"t x=0 x=0.25 x=0.5 x=0.75 x=1"
	call CrankNicolson(vec,n,0.01)
	vec2=0.
	vec2(2)=cos(3.15*(0.25-0.5))
	vec2(3)=cos(3.15*(0.5-0.5))
	vec2(4)=cos(3.15*(0.75-0.5))
	write(*,*)"solucion con crank-nicolson h=0.25, deltaT=0.09"
	write(*,*)"t x=0 x=0.25 x=0.5 x=0.75 x=1"
	call CrankNicolson(vec,n,0.09)
contains
subroutine CrankNicolson(vec,n,deltat)

	real(8),intent(inout),dimension(:)::vec
	integer,intent(inout)::n
	real(8),dimension(1:n)::vecant
	real(8),dimension(1:n-2)::d,l,u,b,sn
	real::deltat
	integer::iter,i
	real(8)::acum
	acum=0.
	iter=1
	d=4.
	l=-1.
	u=-1.
	l(1)=0.
	u(n-2)=0.
	write(*,*)acum,vec
	do while (iter<=10)
		vecant=vec
		do i=2,n-1
			if (i==2) then
				b(i-1)=2*vecant(1)+vecant(3)
			end if
			if (i==n-1) then
				b(i-1)=2*vecant(n)+vecant(n-2)
			end if
			if (i/=2 .and. i/=n-1) then
				b(i-1)=vecant(i-1)+vecant(i+1)
			end if
		end do
		call thomas(l,d,u,b,sn,n-2)
		vec=vecant
		vec(2:n-1)=sn
		acum=acum+deltat
		write(*,*)acum,vec
		iter=iter+1
	end do
end subroutine CrankNicolson

subroutine thomas(a, b, c, d, x, n)
    real(8), intent(inout),dimension(:) :: a, b, c, d
    real(8), intent(inout),dimension(:) :: x
    integer, intent(in) :: n
    real(8),dimension(1:n) :: m
    integer :: i

    ! Eliminación hacia adelante
    m(1) = a(1) / b(1)
    b(1) = b(1) - m(1) * c(1)
    d(1) = d(1) - m(1) * d(1)
    do i = 2, n-1
        m(i) = a(i) / b(i-1)
        b(i) = b(i) - m(i) * c(i-1)
        d(i) = d(i) - m(i) * d(i-1)
    end do

    ! Sustitución hacia atrás
    x(n) = d(n) / b(n)
    do i = n-1, 1, -1
        x(i) = (d(i) - c(i) * x(i+1)) / b(i)
    end do
    
end subroutine thomas

end program
