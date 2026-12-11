program ej4b
implicit none
	real(8)::a,b,e
	a=1.
	b=3.
	e=0.0000005
	call biseccion(a,b,e)
	a=4.
	b=5.
	call biseccion(a,b,e)
contains 
subroutine biseccion(a,b,e)
	real(8),intent(inout)::a,b,e
	integer::n,i
	real(8)::aux
	n=floor(log10((b-a)/e)/log(2.)+0.5)
	write(*,*)"iteraciones:",n
	do i=1,n
		aux=(a+b)/2.
		if (f(a)*f(aux)<0.) then
			b=aux
		else
			a=aux
		end if
	end do
	write(*,*)"a,b,f(a):",a,b,f(a)
end subroutine biseccion
function f(x)
	real(8),intent(in)::x
	real(8)::f
	f=cosh(x)*cos(x)+1
end function f
end program
