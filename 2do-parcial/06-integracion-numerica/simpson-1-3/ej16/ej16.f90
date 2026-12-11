program ej16
implicit none
	real(8),dimension(1:17)::y1
	real(8),dimension(1:33)::y2
	integer::i
	real(8)::h,dx
	dx=0.
	h=3./16.
	do i=1,17
		y1(i)=dx**3.-2.*dx**2.+dx+2.
		dx=dx+h
	end do
	write(*,*)"funcion 1 16 trapecios(h=3/16) =",trapecios(y1,h,17)
	dx=0.
	h=3./32.
	do i=1,33
		y2(i)=dx**3.-2.*dx**2.+dx+2.
		dx=dx+h
	end do
	write(*,*)"funcion 2 32 trapecios(h=3/32) =",trapecios(y2,h,33)
	dx=0.
	h=3.14/4./16.
	do i=1,17
		y1(i)=tan(dx)
		dx=dx+h
	end do
	write(*,*)"funcion 2 16 trapecios(h=pi/4/16) =",trapecios(y1,h,17)
	dx=0.
	h=3.14/4./32.
	do i=1,33
		y2(i)=tan(dx)
		dx=dx+h
	end do
	write(*,*)"funcion 2 32 trapecios(h=pi/4/32) =",trapecios(y2,h,33)
	dx=0.
	h=1./16.
	do i=1,17
		y1(i)=1./(2.+dx)
		dx=dx+h
	end do
	write(*,*)"funcion 3 16 trapecios(h=1/16) =",trapecios(y1,h,17)
	dx=0.
	h=1./32.
	do i=1,33
		y2(i)=1./(2.+dx)
		dx=dx+h
	end do
	write(*,*)"funcion 3 32 trapecios(h=1/32) =",trapecios(y2,h,33)
contains
function trapecios(y,h,n)
	real(8),intent(in),dimension(:)::y
	integer,intent(in)::n
	real(8),intent(in)::h
	real(8)::trapecios
	trapecios=h/2.*(y(1)+2*sum(y(2:n-1))+y(n))
end function
end program
