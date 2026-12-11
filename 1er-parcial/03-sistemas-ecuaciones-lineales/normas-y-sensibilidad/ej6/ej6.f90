program ej6
implicit none
	real(8),dimension(1:4,1:4)::m1,m2,m1i,m2i
	real(8)::condicion
	m1(1,:)=[0.5, 0.25, 0., 0.]
	m1(2,:)=[0.35, 0.8, 0.4, 0.]
	m1(3,:)=[0., 0.25, 1., 0.5]
	m1(4,:)=[0., 0., 1., -2.]
	
	m2(1,:)=[4.5556, 0.0345, 12.0009, -1.9987]
	m2(2,:)=[0.567, 1.3456, 1234.9, 34.5]
	m2(3,:)=[4.56, 0.1, 12., -2.]
	m2(4,:)=[38.01, -3.67, 2.10, -3.]
	
	m1i=invertir(m1,4)
	m2i=invertir(m2,4)
	condicion=normaMatM(m1,4)*normaMatM(m1i,4)
	write(*,'(A, F20.4)')"el numero de condicion 1 es=",condicion
	condicion=normaMatM(m2,4)*normaMatM(m2i,4)
	write(*,'(A, F20.4)')"el numero de condicion 2 es=",condicion
contains

function normaMatM(mat,orden)
	real(8),intent(in),dimension(:,:)::mat
	integer,intent(in)::orden
	real(8)::normaMatM,suma
	integer::i,j
	normaMatM=-1.
	do i=1,orden
		suma=0.
		do j=1,orden
			suma=suma+abs(mat(i,j))
		end do
		if (suma>normaMatM) then
			normaMatM=suma
		end if
	end do
end function normaMatM

function invertir(mat, orden)
	real(8),intent(in),dimension(:,:)::mat
	integer,intent(in)::orden
	real(8),dimension(1:orden,1:2*orden)::mat_amp
	real(8),dimension(1:orden,1:orden)::invertir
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
	
	invertir(:,:)=mat_amp(:,orden+1:2*orden)
	
end function invertir

end program
