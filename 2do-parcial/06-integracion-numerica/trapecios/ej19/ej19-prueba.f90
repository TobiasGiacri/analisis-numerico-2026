program prueba
implicit none
	integer::n
	real(8),dimension(1:9)::y
	real(8)::h,r
	n=9
	h=1.
	y=[1.,2.,3.,4.,5.,6.,7.,8.,9.]
	call roomberg(y,h,n,r)


contains
function trapecios(y,h,n)
	real(8),intent(in),dimension(:)::y
	integer,intent(in)::n
	real(8)::h
	real(8)::trapecios
	trapecios=h/2.*(y(1)+2*sum(y(2:n-1))+y(n))
end function

subroutine roomberg(y,h,n,r)
	real(8),intent(inout),dimension(:)::y
	real(8),intent(inout)::h,r
	integer,intent(inout)::n
	real(8),dimension(1:n-2)::vec,aux
	integer::j,i,k
	j=1
	i=1
	do while(j<=n-1)
		if (j==1) then
			vec(i)=h/2.*(y(1)+y(n))
		end if
		if (j==n-1) then
			vec(i)=trapecios(y,h,n)
		end if
		if (j/=1 .and. j/=n-1) then
			vec(i)=h/2.*(y(1)+2*sum(y(n/j+1:n-1:n/j))+y(n))
		end if
		i=i+1
		j=j*2
	end do
	!i-1 me dice la cantidad de columnas maximas
	k=i-1
	do i=1,k-1
		aux=vec
		do j=1,k-i
			vec(j)=(4**i*aux(j+1)-aux(j))/(4**i-1)
		end do
	end do
	r=vec(1)
end subroutine roomberg


end program
