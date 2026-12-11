program ej14
implicit none
	real(8), dimension(1:4,1:4)::mat
	real(8), dimension(1:4)::b,x
	
	mat(1,:)=[-31./42.,0.5,1./6.,0.]
	mat(2,:)=[0.5,-149./14.,10.,1./7.]
	mat(3,:)=[1./6.,10.,-307./30.,1./15.]
	mat(4,:)=[0.,1./7.,1./15.,-43./105.]
	b=[-0.25,0.,0.,0.]
	write(*,*)"solucion por gauss jordan"
	call gaussJordan(mat,b,4,x)
	call refinamientoIterativo(mat,b,x,4)
contains
subroutine gaussJordan(mat,b,orden,sn)
	real(8),intent(in),dimension(:,:)::mat
	real(8),intent(in),dimension(:)::b
	real(8),intent(inout),dimension(:)::sn
	integer,intent(in)::orden
	integer :: t,fila
	real(8),dimension(1:orden,1:orden+1)::mat_amp
	real(8),dimension(1:orden)::x
	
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
	write(*,*)x
	sn=x
end subroutine gaussJordan

subroutine refinamientoIterativo(mat,b,x,orden)
	real(8),intent(in),dimension(:,:)::mat
	real(8),intent(in),dimension(:)::b
	real(8),intent(inout),dimension(:)::x
	integer,intent(in)::orden
	real(8),dimension(1:orden)::r,deltax
	real(8),dimension(1:orden,1:orden)::ai
	real(8)::tol,error
	integer::iter,max_iter
	tol=0.001
	error=0.
	iter=1
	max_iter=10
	ai=mat
	call invertir(ai,orden)
	do while (iter<=max_iter)
		r=matmul(mat,x)-b
		error=abs(maxval(abs(r)))
		if (error>tol) then
			deltax=matmul(r,ai)
			x=x-deltax
		end if
		iter=iter+1
	end do
	write(*,*)"solucion con refinamiento itreativo (10)",x

end subroutine refinamientoIterativo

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
