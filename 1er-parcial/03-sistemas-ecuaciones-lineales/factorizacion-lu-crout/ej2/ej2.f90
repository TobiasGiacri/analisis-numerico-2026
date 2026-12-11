program ej2
implicit none
	real(8), dimension(1:4,1:4)::m,m2
	real(8),dimension(1:4)::b,b2,x,x2
	
	m(1,:)=[2.0,0.,0.,0.]
	m(2,:)=[1.,1.5,0.,0.]
	m(3,:)=[0.,-3.,0.5,0.]
	m(4,:)=[2.,-2.,1.,1.]
	b=[3.,4.5,-6.6,0.8]
		
	m2(1,:)=[2.1756,4.0231,2.1732,5.1960]
	m2(2,:)=[-4.0231,6.0,0.,1.1973]
	m2(3,:)=[-1.,-5.2107,1.1111,0.0]
	m2(4,:)=[6.0235,7.,0.,4.1561]
	b2=[17.1020,-6.1593,3.0004,0.]
	
	write(*,*)"matriz 1 sin factorizar"
	call muestra(m,4)
	write(*,*)"matriz 2 sin factorizar"
	call muestra(m2,4)
	write(*,*)"matriz 1 factorizada CROUT"
	call FactoizacionCrout(m,4)
	call muestra(m,4)
	call solucionCrout(m,b,4,x)
	call refinamientoIterativo(m,b,x,4)
	write(*,*)"matriz 2factorizada CROUT"
	call FactoizacionCrout(m2,4)
	call muestra(m2,4)
	call solucionCrout(m2,b2,4,x2)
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

subroutine FactoizacionCrout(A,orden)
	integer,intent(in)::orden
	REAL(8),intent(inout),dimension(:,:):: A
	INTEGER fila, col, i, k
	A(1,2:)=A(1,2:) / A(1,1)
	DO i=2, orden
	! Calcula la columna i
		DO fila=i, orden
			DO k=1,i-1
				A(fila,i)=A(fila,i) - A(fila,k)*A(k,i)
			END DO
		END DO
	! Calcula fila i
		DO col=i+1, orden
			DO k=1,i-1
				A(i, col)=A(i,col) - A(i,k)*A(k,col)
			END DO
			A(i,col) = A(i,col) / A(i,i)
		END DO
	END DO 

end subroutine FactoizacionCrout

subroutine solucionCrout(A,b,orden,sn)
	REAL(8),intent(in),dimension(:,:):: A
	REAL(8),intent(in),dimension(:)::b
	REAL(8),intent(inout),dimension(:)::sn
	integer,intent(in)::orden
	REAL(8),dimension(1:orden)::x,c
	INTEGER i, k
	! Calcula el vector c
	c(1) = b(1) / A(1,1)
	DO i=2, orden
		c(i) = b(i)
		DO k=1, i-1
			c(i) = c(i) - A(i,k)*c(k)
		END DO
		c(i) = c(i) / A(i,i)
	END DO
	! Calcula la Solución
	x(orden) = c(orden)
	DO i=(orden-1), 1, -1
		x(i) = c(i)
		DO k=i+1,orden
			x(i) = x(i) - A(i,k)*x(k)
		END DO
	END DO
	write (*,*)"solucion:",x
	sn=x
end subroutine solucionCrout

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
