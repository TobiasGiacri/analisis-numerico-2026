program ej5
implicit none
	real(8),dimension(1:5,1:6)::mat
	integer::i
	mat=0.
	mat(1,1)=-1.
	mat(1,2)=-1.
	mat(1,5)=-1.
	mat(1,6)=-1.
	mat(1,3:4)=100.
	mat(2,1)=-1.
	mat(2,2)=50.
	mat(2,4:6)=100.
	mat(3,6)=100.
	mat(4,6)=-1.
	mat(4,5)=100.
	mat(5,5)=-1.
	mat(5,6)=-1.
	write(*,*)"matriz inicial (los -1 son espacios 'vacios'), (h=k=1) (5x6)"
	do i=1,5
		write(*,*)mat(i,:)
	end do
	call metodoIndirecto(mat,6,5)
	write(*,*)"matriz resuelta por metodo indirecto"
	do i=1,5
		write(*,*)mat(i,:)
	end do


contains
subroutine metodoIndirecto(mat,n,m)
	real(8),intent(inout),dimension(:,:)::mat
	integer, intent(in)::n,m
	integer :: iter,i,j
	iter=0
	do while (iter<=100)
		do i=2,m-1
			do j=2,n-1
				if ((i==2 .and. j==3) .or. (i==4 .and. j<5) .or. i==3) then
					mat(i,j)=(mat(i-1,j)+mat(i+1,j)+mat(i,j-1)+mat(i,j+1))/4.
				end if
			end do
		end do
		iter=iter+1	
	end do
	
end subroutine metodoIndirecto


end program
