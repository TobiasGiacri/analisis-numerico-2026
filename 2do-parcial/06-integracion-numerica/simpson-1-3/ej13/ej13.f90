program ej13
	real(8),dimension(1:9,1:9)::mat
	real(8),dimension(1:9)::b,aux
	integer, parameter::orden=9
	integer::i,j
	
	open(1,file='matriz.txt')
	do i=1,9
		do j=1,9
			read(1,'(f6.4)')mat(i,j)
		end do
	end do
	close(1)
	b=[0.,-1000.,0.,0.,500.,0.,0.,-500.,0.]
	do i=1,orden
		write(*,*)mat(i,:)
	end do
	call pivoteoFILAS(mat,b)
	call pivoteoCOL(mat)
	aux=mat(:,6)
	mat(:,6)=mat(:,3)
	mat(:,3)=aux

	do i=1,orden
		write(*,*)mat(i,:)
	end do
contains
subroutine pivoteoFILAS(mat,b)
	real(8),intent(inout),dimension(:,:)::mat
	real(8),intent(inout),dimension(:)::b
	real(8),dimension(1:orden)::maux
	real(8) :: maximo,baux
	integer ::i,j,k
	do i=1,orden
		maximo=0
		k=i
		do j=i,orden
			if (abs(mat(j,i))>maximo) then
				maximo=abs(mat(j,i))
				k=j
			end if
		end do
		baux=b(k)
		b(k)=b(i)
		b(i)=baux
		maux(:)=mat(k,:)
		mat(k,:)=mat(i,:)
		mat(i,:)=maux(:)
	end do
end subroutine pivoteoFILAS

subroutine pivoteoCOL(mat)
	real(8),intent(inout),dimension(:,:)::mat
	real(8),dimension(1:orden)::maux
	real(8) :: maximo
	integer ::i,j,k,caux
	do j=1,orden
		maximo=0.
		do k=j,orden
			if (abs(mat(j,k))>maximo) then
				maximo=abs(mat(j,k))
				cuax=k
				maux=mat(:,k)
			end if
		end do
		mat(:,cuax)=mat(:,j)
		mat(:,j)=maux
		
	end do
end subroutine pivoteoCOL
end program
