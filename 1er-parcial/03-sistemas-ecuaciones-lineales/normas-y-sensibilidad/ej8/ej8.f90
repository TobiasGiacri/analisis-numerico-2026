program ej8
implicit none
	real(8), dimension(1:4,1:4)::a,ai,ainv
	real(8), dimension(1:4)::b,bi,x,xi
	real(8) :: cond,ea,eb
	a(1,:)=[10.1,6.99,8.01,6.99]
	a(2,:)=[6.99,5.01,5.99,5.01]
	a(3,:)=[8.01,5.99,10.01,8.99]
	a(4,:)=[6.99,5.01,8.99,10.01]
	
	ai(1,:)=[10.,7.,8.,7.]
	ai(2,:)=[7.,5.,6.9,5.]
	ai(3,:)=[8.,6.,10.,9.]
	ai(4,:)=[7.,5.,9.,10.]
	
	b=[32.01,23.02,32.99,30.99]
	bi=[32.,23.,33.,31.]
	
	x=solucion(a,b,4)
	xi=solucion(ai,bi,4)
	ainv=invertir(a,4)
	
	cond=normaMatM(a,4)*normaMatM(ainv,4)
	write(*,*)"condicion:",cond
	ea=abs(normaMatM(a-ai,4))/normaMatM(a,4)
	eb=abs(normaMvec(b-bi))/normaMvec(b)
	
	write(*,*)"cota teorica=",(cond/(1-cond*ea))*(ea*eb)
contains

function solucion(mat,b,orden)
	real(8),intent(inout),dimension(:,:)::mat
	real(8),intent(inout),dimension(:)::b
	integer,intent(in)::orden
	integer :: t,fila
	real(8),dimension(1:orden,1:orden+1)::mat_amp
	real(8),dimension(1:orden)::x,solucion
	mat_amp(:,:orden)=mat(:,:)
	mat_amp(:,orden+1)=b(:)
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
	
	do t=1,orden
		x(t)=mat_amp(t,orden+1)/mat_amp(t,t)
	end do
	
	solucion=x
end function solucion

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
