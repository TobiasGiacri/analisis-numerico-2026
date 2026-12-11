program ej19
implicit none
	integer::n
	real(8),dimension(1:5)::y
	real(8)::h,r
	y=[0.9162,0.8109,0.6931,0.5596,0.4055]
	h=0.25
	write(*,*)"4 trapecios h=0.25",trapecios(y,h,5)
	h=0.5
	write(*,*)"4 trapecios h=0.5",trapecios(y,h,5)
	n=5
	call roomberg(y,h,n,r)
	write(*,*)"roomberg para h=0.5",r
	h=0.25
	call roomberg(y,h,n,r)
	write(*,*)"roomberg para h=0.25",r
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
