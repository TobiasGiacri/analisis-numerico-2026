program ej1
	real(8)::a,b,e
	a=0.5
	b=1.
	e=0.001
	call biseccion(a,b,e)


contains 
subroutine biseccion(a,b,e)
	real(8),intent(inout)::a,b,e
	integer::n,i
	real(8)::aux
	n=floor(log10((b-a)/e)/log(2.)+0.5)
	write(*,*)n
	do i=1,n
		write(*,*)a,b,f(a)
		aux=(a+b)/2.
		if (f(a)*f(aux)<0.) then
			b=aux
		else
			a=aux
		end if
	end do
end subroutine biseccion
function f(x)
	real(8),intent(in)::x
	real(8)::f
	f=0.5*exp(x/3.)-sin(x)
end function
end program
