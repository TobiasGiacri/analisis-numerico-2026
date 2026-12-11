program ej12
	real(8),dimension(1:5)::x,y,a,b,c,d
	real(8)::dx,h,p
	integer::i
	x=[0.,1.,2.,3.,4.]
	y=[-8.,-7.,0.,19.,56.]
	call Splines(x,y,5,a,b,c,d)
	write(*,*)"a:",a(:4)
	write(*,*)"b:",b(:4)
	write(*,*)"c:",c(:4)
	write(*,*)"d:",d(:4)
	dx=0.
	h=0.2
	i=1
	open(2,file='Splin.dat')
	open(3,file='funcion.dat')
	do while (dx<=4.2)
		p=a(i)+b(i)*dx+c(i)*dx**2.+d(i)*dx**3.
		write(2,*)dx,p
		write(3,*)dx,(dx**3-8.)
		dx=dx+h
		if (dx>=x(i+1).and. i<4)then
			i=i+1
		end if
	end do
	close(2)
	close(3)
	
contains
subroutine Splines(x,y,orden,a,b,c,d)
	real(8),intent(in),dimension(:)::x,y
	real(8),intent(inout),dimension(:)::a,c,b,d
	integer,intent(in)::orden
	real(8),dimension(1:orden-1)::h
	real(8),dimension(1:orden)::UD,DD,LD,TI
	integer::i
	a=y
	do i=1,orden-1
		h(i)=x(i+1)-x(i)
	end do
	UD=0.
	LD=0.
	DD=1.
	TI=0.
	do i=2,orden-1
		LD(i)=h(i-1)
		DD(i)=2.*(h(i-1)+h(i))
		UD(i)=h(i)
		TI(i)=3*((a(i+1)-a(i))/h(i) - (a(i)-a(i-1))/h(i-1))
	end do
	call thomas(LD,DD,UD,TI,c,orden-1)
	c(orden)=0.
	do i=1,orden-1
		b(i)=(a(i+1)-a(i))/h(i)-(2.*c(i)+c(i+1))*h(i)/3.
		d(i)=(c(i+1)-c(i))/(3.*h(i))
	end do
end subroutine Splines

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
