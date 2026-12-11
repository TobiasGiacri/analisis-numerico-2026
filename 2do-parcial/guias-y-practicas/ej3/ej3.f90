program ej3
implicit none
	real(8),dimension(1:6,1:5)::mat
	integer::i
	mat=0.
	mat(1,:)=20.
	mat(6,:)=20.
	mat(:,1)=20.
	mat(:,5)=100.
	write(*,*)"matriz inicial, (h=k=3) (6x5)"
	do i=1,6
		write(*,*)mat(i,:)
	end do
	call metodoIndirecto(mat,5,6)
	write(*,*)"matriz resuelta por metodo indirecto"
	do i=1,6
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
				mat(i,j)=(mat(i-1,j)+mat(i+1,j)+mat(i,j-1)+mat(i,j+1))/4.
			end do
		end do
		iter=iter+1	
	end do
	
end subroutine metodoIndirecto



end program
