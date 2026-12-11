program ej4
implicit none
	real(8),dimension(1:5,1:6)::mat
	integer::i
	mat=0.
	mat(1,2)=60.
	mat(1,3)=120.
	mat(1,4)=180.
	mat(1,5)=240.
	mat(1,6)=300.
	mat(2,6)=225.
	mat(3,6)=150.
	mat(4,6)=75.
	write(*,*)"matriz inicial, (h=2.4 k=3.75) (5x6)"
	do i=1,5
		write(*,*)mat(i,:)
	end do
	call metodoIndirecto(mat,6,5,2.4,3.75)
	write(*,*)"matriz resuelta por metodo indirecto"
	do i=1,5
		write(*,*)mat(i,:)
	end do
contains
subroutine metodoIndirecto(mat,n,m,h,k)
	real(8),intent(inout),dimension(:,:)::mat
	real(4),intent(in)::h,k
	integer, intent(in)::n,m
	integer :: iter,i,j
	iter=0
	do while (iter<=100)
		do i=2,m-1
			do j=2,n-1
				mat(i,j)=((mat(i-1,j)+mat(i+1,j))/h**2.+(mat(i,j-1)+mat(i,j+1))/k**2.)/(2.*(1./h**2+1./k**2))
			end do
		end do
		iter=iter+1	
	end do
	
end subroutine metodoIndirecto


end program
