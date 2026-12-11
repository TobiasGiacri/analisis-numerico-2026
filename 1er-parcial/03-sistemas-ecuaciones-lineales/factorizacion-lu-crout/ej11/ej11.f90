program ej11
implicit none
	real(8),dimension(1:3)::vi
	vi=[0.1,0.1,-0.1]
	call p_fijo_sist(vi,3)

contains
SUBROUTINE p_fijo_sist(V_inic,n)
	real(8),intent(in),dimension(:)::V_inic
	integer,intent(in)::n
	real(8),dimension(1:n)::V,DV
	real(8),dimension(1:n,1:n)::J
	INTEGER:: iter, max_iter,i
	REAL(8):: tol, error
	tol=0.0001
	iter=0
	error=2*tol
	max_iter=100
	V=V_inic
	J = m_jacob(V, 3)
	CALL FactoizacionCrout(J,3)
	CALL crout_inverse(J,3)
	DO WHILE ((error > tol) .AND. (iter < max_iter))
		DV = v_func(V,3)
		V = V - MATMUL(J, DV)
		error = abs(maxval(DV))
		iter = iter + 1
		WRITE (*, *) iter, V
	ENDDO

END SUBROUTINE
function v_func(v,n)
	integer,intent(in)::n
	real(8),intent(in),dimension(:)::v
	real(8),dimension(1:n)::v_func
	v_func(1)=3*v(1)-cos(v(2)*v(3))-0.5
	v_func(2)=v(1)**2-81*(v(2)+0.1)**2+sin(v(3))+1.06
	v_func(3)=exp(-v(1)*v(2))+20*v(3)+9.471
end function v_func

FUNCTION m_jacob(V, n )
	INTEGER,intent(in)::n
	REAL(8),intent(in),dimension(:)::V
	REAL(8),dimension(1:n,1:n)::m_jacob
	m_jacob(1,1) = 3
	m_jacob(1,2) = +V(3)*sin(v(2)*v(3))
	m_jacob(1,3) = +v(2)*sin(v(2)*v(3))
	m_jacob(2,1) = 2*v(1)
	m_jacob(2,2) = -162*(v(2)+0.1)
	m_jacob(2,3) = cos(v(3))
	m_jacob(3,1) = -v(2)*exp(-v(1)*v(2))
	m_jacob(3,2) = -v(1)*exp(-v(1)*v(2))
	m_jacob(3,3) = 20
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
    integer, intent(in) :: n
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
    call invertir(L,3)
    call invertir(U,3)
    A=matmul(L,U)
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
