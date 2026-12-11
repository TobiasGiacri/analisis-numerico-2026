program ej12
implicit none
	real(8), dimension(1:4,1:4)::m
	real(8), dimension(1:4)::b,x,aux
	real(8)::aux2
	m(1,:)=[1.28,2.9,-12.8,2.5]
	m(2,:)=[-8.26,1.26,5.3,1.02]
	m(3,:)=[0.96,-12.03,-3.6,2.54]
	m(4,:)=[3.6,1.26,-1.62,8.69]

	b=[0.,0.25,1.69,-5.6]
	x=0.
	write(*,*)"hay que pivotear para que cumpla la condicion de convergencia"
	aux=m(1,:)
	aux2=b(1)
	m(1,:)=m(3,:)
	b(1)=b(3)
	m(3,:)=aux
	b(3)=aux2
	
	aux=m(2,:)
	aux2=b(2)
	m(2,:)=m(1,:)
	b(2)=b(1)
	m(1,:)=aux
	b(1)=aux2
	call gauss_seidel(m,b,x,4)
	write(*,*)x
contains
SUBROUTINE gauss_seidel(a, b, x, orden)
! Subrutima de Gauss Seidel
	REAL(8), INTENT(IN), DIMENSION(:,:) :: a
	REAL(8), INTENT(IN), DIMENSION(:) :: b
	REAL(8), INTENT(INOUT), DIMENSION(:) :: x
	integer,INTENT(IN):: orden
	INTEGER :: iter, i, j,max_iter
	iter = 0
	max_iter=100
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
