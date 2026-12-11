program ej2
implicit none
	real(8),dimension(1:4,1:7)::mat
	integer::i
	mat=0.
	mat(1,:)=0.
	mat(:,1)=0.
	mat(4,:)=0.
	mat(:,7)=100.
	write(*,*)"matriz inicia, (h=k=3+1/3) (4x7)"
	do i=1,4
		write(*,*)mat(i,:)
	end do
	call metodoIndirecto(mat,7,4)
	write(*,*)"matriz resuelta por metodo indirecto"
	do i=1,4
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
