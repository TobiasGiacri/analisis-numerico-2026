program ej2
implicit none
real(8)::xi
xi=0.5
call newton(xi)


contains
subroutine newton(x)
	REAL(8),INTENT(INOUT)::x
	real(8)::tol,error
	error=1.
	tol=0.000005
	do while (error>tol)
		x=x-f(x)/df(x)
		write(*,*)x,f(x)
		error=abs(f(x))
	end do


end subroutine newton
function f(x)
	real(8),intent(in)::x
	real(8)::f
	f=x*exp(x)-1.
end function f
function df(x)
	real(8),intent(in)::x
	real(8)::df
	df=x*exp(x)+exp(x)
end function df




end program
