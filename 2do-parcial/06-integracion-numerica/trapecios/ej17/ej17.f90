program ej17
	real(8),dimension(1:71)::y
	integer::i
	real(8)::h,dx
	dx=0.
	h=1./70.
	do i=1,71
		y(i)=1./(1.+dx**2.)
		dx=dx+h
	end do
	write(*,*)"70 trapecios(h=1/70)",trapecios(y,h,70),"error global=",errorGlobal(h,70,0.,1.)
contains
function trapecios(y,h,n)
	real(8),intent(in),dimension(:)::y
	integer,intent(in)::n
	real(8),intent(in)::h
	real(8)::trapecios
	trapecios=h/2.*(y(1)+2*sum(y(2:n-1))+y(n))
end function
function errorGlobal(h,n,a,b)
	real(8),intent(in)::h
	integer,intent(in)::n
	real::a,b
	real(8)::errorGlobal,dx
	integer::i
	errorGlobal=0.
	dx=a+h
	do i=2,n
		errorGlobal=errorGlobal+Derivada2(dx)
		dx=dx+h
	end do
	errorGlobal=abs(errorGlobal*(h**2.)*(a-b)/12.)
end function errorGlobal
function Derivada2(x)
	real(8),intent(in)::x
	real(8)::Derivada2
	Derivada2=2.*(3.*x**2-1.)/(x**2.+1)**3.
end function Derivada2
end program
