program ej7
implicit none
	real(8), dimension(1:2,1:2)::A,AI
	real(8), dimension(1:2)::b,bi,x,xi
	real(8)::condicion
	A(1,:)=[7.,10.]
	A(2,:)=[5.,7.]
	AI=invertir(A,2)
	b=[1.,0.7]
	bi=[1.01,0.69]
	x=[0.,0.1]
	xi=[-0.17,0.22]
	condicion=normaMatM(A,2)*normaMatM(AI,2)
	write(*,'(A, F20.4)')"el numero de condicion es=",condicion
	write(*,'(A, F20.4)')"el error relativo es=",abs(normaMvec(x-xi))/normaMvec(x)
	write(*,'(A, F20.4)')"la cota de error relativo es=",condicion*abs(normaMvec(b-bi))/normaMvec(b)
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
