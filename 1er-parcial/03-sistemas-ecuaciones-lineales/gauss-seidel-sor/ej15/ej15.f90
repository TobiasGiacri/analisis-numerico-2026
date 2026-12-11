program ej15
implicit none
	real(8), dimension(1:3,1:3)::m
	real(8), dimension(1:3)::b,x
	
	m(1,:)=[250.,285.,396.]
	m(2,:)=[325.,450.,360.]
	m(3,:)=[500.,555.,900.]
	b=[15400.,17500.,33000.]
	x=0.
	call gauss_seidel(m,b,x,3)
	write(*,*)"solucion por gauss-seidel:",x
contains
SUBROUTINE gauss_seidel(a, b, x, orden)
! Subrutima de Gauss Seidel
	REAL(8), INTENT(IN), DIMENSION(:,:) :: a
	REAL(8), INTENT(IN), DIMENSION(:) :: b
	REAL(8), INTENT(INOUT), DIMENSION(:) :: x
	integer,INTENT(IN):: orden
	INTEGER :: iter, i, j,max_iter
	iter = 0
	max_iter=400
	DO WHILE ((iter < max_iter) )
		DO i=1, orden
			x(i) = b(i)
			DO j=1, i-1
				x(i) = x(i) - a(i,j) * x(j)
			ENDDO
			DO j=i+1, orden
				x(i) = x(i) - a(i,j) * x(j)
			ENDDO
			x(i) = x(i) / a(i,i)
		ENDDO
		iter = iter + 1
	ENDDO
	
END SUBROUTINE gauss_seidel
end program
