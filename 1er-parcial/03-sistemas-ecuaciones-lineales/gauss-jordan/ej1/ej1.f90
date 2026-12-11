program ej1
implicit none
	real(8), dimension(1:4,1:4)::m,m2
	real(8),dimension(1:4)::b,b2,x,x2
	write(*,*)"FALTA PIVOTEO PARCIAL Y RESOLVER POR GAUSS"
	write(*,*)"solucion de matriz 1 por gauss-jordan"
	m(1,:)=[2.0,0.,0.,0.]
	m(2,:)=[1.,1.5,0.,0.]
	m(3,:)=[0.,-3.,0.5,0.]
	m(4,:)=[2.,-2.,1.,1.]
	b=[3.,4.5,-6.6,0.8]
	call gaussJordan(m,b,4,x)
	call refinamientoIterativo(m,b,x,4)
	write(*,*)"solucion de matriz 2 por gauss-jordan"
	m2(1,:)=[2.1756,4.0231,2.1732,5.1960]
	m2(2,:)=[-4.0231,6.0,0.,1.1973]
	m2(3,:)=[-1.,-5.2107,1.1111,0.0]
	m2(4,:)=[6.0235,7.,0.,4.1561]
	b2=[17.1020,-6.1593,3.0004,0.]
	call gaussJordan(m2,b2,4,x2)
	call refinamientoIterativo(m2,b2,x2,4)
contains

subroutine muestra(mat,orden)
	real(8),intent(in),dimension(:,:)::mat
	integer,intent(in)::orden
	integer::i
	do i=1,orden
		write(*,*)mat(i,:)
	end do
end subroutine muestra

subroutine pivoteoFILAS(mat,b,orden)
	real(8),intent(inout),dimension(:,:)::mat
	real(8),intent(inout),dimension(:)::b
	integer,intent(in)::orden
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
subroutine gauss(mat,b,orden)
	real(8),intent(inout),dimension(:,:)::mat
	real(8),intent(inout),dimension(:)::b
	integer,intent(in)::orden
	integer :: t,fila
	real(8),dimension(1:orden,1:orden+1)::mat_amp
	mat_amp(:,:orden)=mat(:,:)
	mat_amp(:,orden+1)=b(:)
	DO t=1, orden
		DO fila=t+1, orden
			mat_amp(fila,t+1:) = mat_amp(fila,t+1:) - mat_amp(t,t+1:)*mat_amp(fila,t) / mat_amp(t,t)
			mat_amp(fila,t) = 0.0
		ENDDO
	ENDDO
	call muestra(mat_amp,4)
end subroutine gauss

subroutine gaussJordan(mat,b,orden,sn)
	real(8),intent(inout),dimension(:,:)::mat
	real(8),intent(inout),dimension(:)::b,sn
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
		write(*,*)'x',t,x(t)
	end do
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
