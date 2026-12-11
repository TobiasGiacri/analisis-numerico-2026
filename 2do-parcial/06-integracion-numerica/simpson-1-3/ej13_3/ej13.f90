program ej13a
implicit none
	real(8),dimension(1:3)::vi
	integer::n
	n=3
	vi=[2.5,0.2,1.6]
	call newton(vi,n)
contains

function v_func(v,n)
	integer,intent(in)::n
	real(8),intent(in),dimension(:)::v
	real(8),dimension(1:n)::v_func
	v_func(1)=v(1)**2+v(2)**2+v(3)**2-9
	v_func(2)=v(1)*v(2)*v(3)-1
	v_func(3)=v(1)+v(2)-v(3)**2-1
end function v_func

FUNCTION m_jacob(V, n)
	INTEGER,intent(in)::n
	REAL(8),intent(in),dimension(:)::V
	REAL(8),dimension(1:n,1:n)::m_jacob
	m_jacob(1,1) = 2*v(1)
	m_jacob(1,2) = 2*v(2)
	m_jacob(1,3) = 2*v(3)
	m_jacob(2,1) = v(2)*v(3)
	m_jacob(2,2) = v(1)*v(3)
	m_jacob(2,3) = v(1)*v(2)
	m_jacob(3,1) = 1. 
	m_jacob(3,2) = 1.
	m_jacob(3,3) = -2*v(3)
END FUNCTION

subroutine newton(vi,n)
	real(8),intent(in),dimension(:)::vi
	integer,intent(inout)::n
	real(8),dimension(1:n)::V,DV
	real(8),dimension(1:n,1:n)::J
	INTEGER:: iter, max_iter,i
	REAL(8):: tol, error
	tol=0.0000005
	iter=0
	error=2*tol
	max_iter=100
	V=vi
	DO WHILE ((error > tol) .AND. (iter < max_iter))
		J = m_jacob(V, n)
		DV = v_func(V, n) 
		call FactoizacionCrout(J,n)
		call solucionCrout(J,DV,n)
		V = V - DV 
		error=abs(maxval(DV))
		iter = iter+1
		WRITE (*, *) iter, V
	end do
end subroutine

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

subroutine solucionCrout(A,b,orden)
	REAL(8),intent(inout),dimension(:,:):: A
	REAL(8),intent(inout),dimension(:)::b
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
	b=x
end subroutine solucionCrout

end program
