program ej12d
implicit none
	real(8),dimension(1:2)::vi
	integer::n
	n=2
	vi=[-0.1,0.1]
	call p_fijo_sist(vi,n)

contains
SUBROUTINE p_fijo_sist(V_inic,n)
	real(8),intent(in),dimension(:)::V_inic
	integer,intent(inout)::n
	real(8),dimension(1:n)::V,DV,DVant
	real(8),dimension(1:n,1:n)::J
	INTEGER:: iter, max_iter
	REAL(8):: tol, error
	tol=0.0000005
	iter=0
	error=2*tol
	max_iter=100
	V=V_inic
	J = m_jacob(V, n)
	CALL FactoizacionCrout(J,n)
	CALL crout_inverse(J,n)
	DO WHILE ((error > tol) .AND. (iter < max_iter))
		DVant=DV
		DV = v_func(V,n)
		V = V - MATMUL(J, DV)
		error = abs(maxval(DV)-maxval(DVant))
		iter = iter + 1
		WRITE (*, *) iter, V
	ENDDO

END SUBROUTINE
function v_func(v,n)
	integer,intent(in)::n
	real(8),intent(in),dimension(:)::v
	real(8),dimension(1:n)::v_func
	v_func(1)=0.5*sin(v(1)*v(2))-v(2)/(4*3.14)-v(1)/2
	v_func(2)=(1-1/(4*3.14))*(exp(2*v(1))-exp(1.))+(v(2)*exp(1.))/3.14-2*v(1)*exp(1.)
end function v_func

FUNCTION m_jacob(V, n)
	INTEGER,intent(in)::n
	REAL(8),intent(in),dimension(:)::V
	REAL(8),dimension(1:n,1:n)::m_jacob
	m_jacob(1,1) = -0.5*v(2)*cos(v(1)*v(2))-0.5
	m_jacob(1,2) = -0.5*v(1)*cos(v(1)*v(2))-1./(4*3.14)
	m_jacob(2,1) = 2*(1-1./(4*3.14))*exp(2*v(1))-2*exp(1.)
	m_jacob(2,2) = exp(1.)/3.14
END FUNCTION

subroutine FactoizacionCrout(A,orden)
	REAL(8),intent(inout),dimension(:,:):: A
	integer,intent(in)::orden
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

subroutine crout_inverse(A, n)
    integer, intent(inout) :: n
    real(8), intent(inout),dimension(:,:) :: A
    real(8), dimension(1:n,1:n) :: L,U
    integer::i,j
	L=0.
	U=0.
	do i=1,n
		do j=1,i
			L(i,j)=A(i,j)
		end do
		do j=i,n
			if(j==i) then
				U(i,j)=1.
			else
				U(i,j)=A(i,j)
			end if
		end do
	end do
    call invertir(L,n)
    call invertir(U,n)
    A=matmul(U,L)
end subroutine crout_inverse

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
