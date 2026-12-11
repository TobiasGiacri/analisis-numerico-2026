program ej5
implicit none
real(8)::xi
xi=-1.
call newton(xi)
contains
subroutine newton(x)
	REAL(8),INTENT(INOUT)::x
	real(8)::tol,error
	error=1.
	tol=0.00000001
	do while (error>tol)
		x=x-f(x)/df(x)
		write(*,*)x,f(x)
		error=abs(f(x))
	end do
end subroutine newton
function f(x)
	real(8),intent(in)::x
	real(8)::f
	f=sin(x)+x**2.+exp(-x)-1
end function f
function df(x)
	real(8),intent(in)::x
	real(8)::df
	df=cos(x)+2.*x-exp(-x)
end function df
end program
