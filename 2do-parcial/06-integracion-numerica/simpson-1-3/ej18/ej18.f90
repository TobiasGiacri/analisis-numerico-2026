program ej18
	real(8),dimension(1:5)::y
	real(8),dimension(1:9)::y1
	real(8),dimension(1:17)::y2
	real(8),dimension(1:33)::y3
	real(8),dimension(1:65)::y4
	integer::i
	real(8)::h,dx
	h=(2-1)/4.
	dx=1.
	do i=1,5
		y(i)=log10(1.+dx)/dx
		dx=dx+h
	end do
	write(*,*)"2 arcos(h=1/4)",simpson13(y,h,5),"error=",errorGS13(h,5,1.,2.)
	
	h=(2-1)/8.
	dx=1.
	do i=1,9
		y1(i)=log10(1.+dx)/dx
		dx=dx+h
	end do
	write(*,*)"4 arcos(h=1/8)",simpson13(y1,h,9),"error=",errorGS13(h,9,1.,2.)
	
	h=(2-1)/16.
	dx=1.
	do i=1,17
		y2(i)=log10(1.+dx)/dx
		dx=dx+h
	end do
	write(*,*)"8 arcos(h=1/8)",simpson13(y2,h,17),"error=",errorGS13(h,17,1.,2.)
	
	h=(2-1)/32.
	dx=1.
	do i=1,33
		y3(i)=log10(1.+dx)/dx
		dx=dx+h
	end do
	write(*,*)"16 arcos(h=1/16)",simpson13(y3,h,33),"error=",errorGS13(h,33,1.,2.)
	
	h=(2-1)/64.
	dx=1.
	do i=1,65
		y4(i)=log10(1.+dx)/dx
		dx=dx+h
	end do
	write(*,*)"32 arcos(h=1/8)",simpson13(y4,h,65),"error=",errorGS13(h,65,1.,2.)
	
contains
function simpson13(y,h,n)
	real(8),intent(in),dimension(:)::y
	real(8),intent(in)::h
	integer,intent(in)::n
	real(8)::simpson13
	simpson13=h/3.*(y(1)+4*sum(y(2:n-1:2))+2*sum(y(3:n-2:2))+y(n))
end function
function errorGS13(h,n,a,b)
real(8),intent(in)::h
	integer,intent(in)::n
	real::a,b
	real(8)::errorGS13,dx
	integer::i
	errorGS13=0.
	dx=a+h
	do i=2,n/2
		errorGS13=errorGS13+Derivada4(dx)
		dx=dx+h
	end do
	errorGS13=(b-a)/180*h**4*errorGS13
end function errorGS13
function Derivada4(x)
	real(8),intent(in)::x
	real(8)::Derivada4
	Derivada4=2.*((12*x**4+48*x**3+72*x**2+48*x+12)*log(x+1.)-25*x**4-52*x**3-42*x**2-12*x)/(log(10.)*x**5*(x+1)**4)
end function Derivada4
end program
