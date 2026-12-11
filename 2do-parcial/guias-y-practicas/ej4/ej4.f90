program ej4
implicit none
	real(8),dimension(1:4,1:4)::m1
	real(8),dimension(1:5,1:5)::m2
	integer::i,j
	open(1,file='mat1.txt')
	do i=1,4
		do j=1,4
			read(1,'(F10.4)')m1(i,j)
		end do
	end do
	close(1)
	open(1,file='mat2.txt')
	do i=1,5
		do j=1,5
			read(1,'(F10.3)')m2(i,j)
		end do
	end do
	close(1)
	write(*,*)"matriz 1:"
	call muestra(m1,4)
	write(*,*)"matriz 1 invertida:"
	call invertir(m1,4)
	call muestra(m1,4)
	write(*,*)"matriz 2:"
	call muestra(m2,5)
	write(*,*)"matriz 2 invertida:"
	call invertir(m2,5)
	call muestra(m2,5)
contains

subroutine muestra(mat,orden)
	real(8),intent(in),dimension(:,:)::mat
	integer,intent(in)::orden
	integer::i
	do i=1,orden
		write(*,*)mat(i,:)
	end do
end subroutine muestra

subroutine invertir(mat, orden)
	real(8),intent(inout),dimension(:,:)::mat
	integer,intent(in)::orden
	real(8),dimension(1:orden,1:2*orden)::mat_amp
	real(8),dimension(1:orden,1:orden)::inv
	integer:: i,t,fila
	mat_amp=0.
	do i=1,orden
		mat_amp(i,orden+i)=1.
	end do
	mat_amp(:,1:orden)=mat(:,:)
	DO t=1, orden
		DO fila=1, t -1
			mat_amp(fila,t+1:) = mat_amp(fila,t+1:) - mat_amp(t,t+1:)*mat_amp(fila,t) / mat_amp(t,t)
			mat_amp(fila,t) = 0.0
		ENDDO
		DO fila=t+1, orden
			mat_amp(fila,t+1:) = mat_amp(fila,t+1:) - mat_amp(t,t+1:)*mat_amp(fila,t) / mat_amp(t,t)
			mat_amp(fila,t) = 0.0
		ENDDO
	ENDDO
	do i=1,orden
		mat_amp(i,:)=mat_amp(i,:)/mat_amp(i,i)
	end do
	inv(:,:)=mat_amp(:,orden+1:2*orden)
	mat=inv
end subroutine invertir
end program
