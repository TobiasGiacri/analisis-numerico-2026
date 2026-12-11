program ej5
implicit none
	real(8), dimension(1:3,1:3)::A,AI
	real(8), dimension(1:3)::b,bi,x,xi
	real(8):: condicion
	A(1,:)=[6.,6.,3.00001]
	A(2,:)=[10.,8.,4.00003]
	A(3,:)=[6.,4.,2.00002]
	b=[30.00002,42.00006,22.00004]
	bi=[30.,42.,22.]
	x=[1.,3.,2.]
	xi=[1.,4.,0.]
	AI=invertir(A,3)
	condicion=normaMatM(A,3)*normaMatM(AI,3)
	write(*,'(A, F20.4)')"el numero de condicion es=",condicion
	write(*,'(A, F20.4)')"el error relativo es=",abs(normaMvec(x)-normaMvec(xi))/normaMvec(x)
	write(*,'(A, F20.4)')"la cota de error relativo es=",condicion*abs(normaMvec(b)-normaMvec(bi))/normaMvec(b)

contains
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

function normaMvec(vec)
	real(8),intent(in) , dimension(:)::vec
	real(8)::normaMvec
	normaMvec=abs(maxval(abs(vec)))
end function normaMvec
end program
