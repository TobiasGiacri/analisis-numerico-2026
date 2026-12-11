program ej10
	real(8)::a,b,e
	a=1.
	b=2.
	e=0.00001
	call biseccion(a,b,e)
	a=1.
	call newton(a)
contains
subroutine newton(x)
	REAL(8),INTENT(INOUT)::x
	real(8)::tol,error
	integer::iter
	error=1.
	tol=0.00001
	iter=0
	do while (error>tol)
		x=x-f(x)/df(x)
		error=abs(f(x))
		iter=iter+1
	end do
	write(*,*)"raiz por newton, iter=",iter,x
end subroutine newton
subroutine biseccion(a,b,e)
	real(8),intent(inout)::a,b,e
	integer::n,i
	real(8)::aux
	n=floor(log10((b-a)/e)/log(2.)+0.5)
	do i=1,n
		aux=(a+b)/2.
		if (f(a)*f(aux)<0.) then
			b=aux
		else
			a=aux
		end if
	end do
	write(*,*)"raiz por biseccion, iter=",n,a
end subroutine biseccion
function f(x)
	real(8),intent(in)::x
	real(8)::f
	f=-0.2969*sqrt(x)+0.126*x+0.3516*x**2.-0.2843*x**3.+0.1015*x**4.-0.1
end function f
function df(x)
	real(8),intent(in)::x
	real(8)::df
	df=-0.14845*x**(-0.5)+0.162+0.7032*x-0.8529*x**2.+0.406*x**3.
end function df


end program
