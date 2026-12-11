program ej3
call puntofijo()
contains
subroutine puntofijo()
	real(8)::tol,error,x
	tol=0.0005
	error=1.
	do while (error>=tol)
		x=g(x)
		write(*,*)x,f(x)
		error=abs(f(x))
	end do

end subroutine
function f(x)
	real(8),intent(in)::x
	real(8)::f
	f=sin(3.*x)-(x+1.)/(x-1.)
end function f
function g(x)
	real(8),intent(in)::x
	real(8)::g
	g=sin(3.*x)*(x-1.)-1.
end function g



end program
