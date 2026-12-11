program ej11
implicit none
	real(8),dimension(1:3)::x,y,a,b,c,d
	real(8),dimension(1:4)::x2,y2,a2,b2,c2,d2
	x=[2.2,2.4,2.6]
	y=[0.5207843,0.5104147,0.4813306]
	call Splines(x,y,3,a,b,c,d)
	write(*,'(A F11.6)')"S2(2.5)=",a(2)+b(2)*2.5+c(2)*2.5**2+d(2)*2.5**3
	x2=[1.1,1.2,1.3,1.4]
	y2=[0.48603,0.8616,1.59751,3.76155]
	call Splines(x2,y2,4,a2,b2,c2,d2)
	write(*,'(A F11.6)')"S2(1.25)=",a2(2)+b2(2)*1.25+c2(2)*1.25**2+d2(2)*1.25**3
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
