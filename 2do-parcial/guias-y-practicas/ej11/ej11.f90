program ej11
implicit none
	real(8),dimension(1:8)::vec0
	integer::i
	real(8)::acum,deltax
	acum=0
	vec0=0.
	deltax=6.
	do i=2,7
		vec0(i)=deltax*(deltax-48.)/(48.**2.)
		deltax=deltax+6.
	end do
	vec0(2)=2.
	vec0(5)=-1.
	call elipses(vec0,8)

contains
subroutine elipses(vec0,n)
	real(8),intent(in),dimension(:)::vec0
	integer,intent(in)::n
	real(8),dimension(1:n)::vec00,vec1,vec2
	integer::i,iter
	
	vec00=vec0
	vec1=vec0
	do i=2,n-1
		vec1(i)=(vec0(i-1)+vec0(i+1))/2.
	end do
	write(*,*)"t-1:",vec00
	write(*,*)"t0:",vec1
	iter=1
	vec2=vec00
	do while (iter<10)
		do i=2,n-1
			vec2(i)=vec1(i-1)+vec1(i+1)-vec00(i)
		end do
		vec00=vec1
		vec1=vec2
		iter=iter+1
		write(*,*)vec2
	end do

end subroutine elipses
end program
