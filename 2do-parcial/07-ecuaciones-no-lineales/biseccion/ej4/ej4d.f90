program ej4d
implicit none
call puntofijo()
contains
subroutine puntofijo()
	real(8)::tol,error,x
	integer:: iter, max_iter
	x=0.3
	tol=0.00001
	error=1.
	iter=0
	max_iter=100
	do while (error>=tol .and. iter<=max_iter)
		x=g(x)
		write(*,*)x,f(x)
		error=abs(f(x))
		iter=iter+1
	end do
	write(*,*)"da mal. falta encontrar g(x)"
end subroutine
function f(x)
	real(8),intent(in)::x
	real(8)::f
	f=(4*x**2*(5-2*x)**2)/((1-x)*(4-3*x)**3)-0.9
end function f
function g(x)
	real(8),intent(in)::x
	real(8)::g
	g=-(4*x**2*(5-2*x)**2)/(0.9*(4-3*x)**3)+1
end function g

end program
