program ej1
implicit none
	real(8), dimension(1:2,1:2)::mat
	real(8), dimension(1:2)::b,pol
	real(8)::error
	
	b=[0.5,0.87758]
	mat(1,:)=[1.,0.]
	mat(2,:)=[1.,1.]
	
	call gaussJordan(mat,b,pol,2)
	
	error=pol(1)+pol(2)*0.25
	error=abs(error-cos(0.25))
	write(*,*)'polinomio resultante x^0 x^1 ... x^n-1',pol
	write(*,*)"error x=0.25:",error
contains
subroutine gaussJordan(mat,b,pol,orden)
	real(8),intent(inout),dimension(:,:)::mat
	real(8),intent(inout),dimension(:)::b,pol
	integer::orden
	integer :: t,fila
	real(8),dimension(1:orden,1:orden+1)::mat_amp
	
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
		pol(t)=mat_amp(t,orden+1)/mat_amp(t,t)
	end do
end subroutine gaussJordan


end program
