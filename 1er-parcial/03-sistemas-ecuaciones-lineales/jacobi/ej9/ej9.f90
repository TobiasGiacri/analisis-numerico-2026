program ej9
implicit none
	real(8),dimension(1:6,1:6)::m1,m2
	real(8),dimension(1:6)::x1,x2,b1,b2
	m1(1,:)=[4.,-2.,0.,-1.,0.,0.]	
	m1(2,:)=[1.,4.,-1.,0.,-1.,0.]	
	m1(3,:)=[0.,1.,4.,0.,0.,-1.]	
	m1(4,:)=[-1.,0.,0.,4.,-1.,0.]	
	m1(5,:)=[0.,-1.,0.,-1.,1.,-1.]	
	m1(6,:)=[0.,0.,-1.,0.,-1.,4.]
	b1=[0.,5.,0.,6.,-2.,6.]	
	x1=0
	call jacobi(m1,b1,x1,6)
	write(*,*)"solucion matriz 1 JACOBI:",x1
	
	m2(1,:)=[0.,0.,-1.,0.,-1.,4.]	
	m2(2,:)=[4.,-1.,0.,-1.,0.,0.]	
	m2(3,:)=[-1.,4.,-1.,0.,-1.,0.]	
	m2(4,:)=[-1.,0.,0.,4.,-1.,0.]	
	m2(5,:)=[0.,-1.,0.,-1.,0.,-1.]	
	m2(6,:)=[0.,-1.,0.,-1.,4.,-1.]
	b2=[0.,100.,0.,100.,0.,0.]	
	x2=0.
	write(*,*)'se pivoteo la matriz 2 para que no haya 0 en la diagonal pero da mal porque no cumlple con la condicion de comvergencia'
	call piveoteofilasESP(m2,b2,6)
	call jacobi(m2,b2,x2,6)
	write(*,*)"solucion matriz 2 JACOBI:",x2
contains
SUBROUTINE jacobi(a, b, x, orden)
! Subrutima de Jacobi
	REAL(8), INTENT(IN), DIMENSION(:,:) :: a
	REAL(8), INTENT(IN), DIMENSION(:) :: b
	REAL(8), INTENT(INOUT), DIMENSION(:) :: x
	INTEGER, INTENT(IN) :: orden
	REAL(8):: error,tol
	INTEGER:: iter, i, j, max_iter
	REAL(8), dimension(1:orden) :: x_ant

	tol=0.000005
	iter = 0
	error = tol
	max_iter=10
	
	
	DO WHILE ((iter < max_iter) .AND. (tol <= error))
		x_ant = x
		DO i=1, orden
			x(i) = b(i)
			DO j=1, orden
				if (j/=i) then
					x(i) = x(i) - a(i,j) * x_ant(j)
				end if
			ENDDO
			x(i) = x(i) / a(i,i)
		ENDDO
		iter = iter + 1
		error = normaMvec(x_ant - x)
	ENDDO

END SUBROUTINE jacobi

subroutine piveoteofilasESP(mat,b,orden)
	real(8),intent(inout) ,dimension(:,:)::mat
	real(8),intent(inout) ,dimension(:)::b
	integer,intent(in)::orden
	real(8),dimension(1:orden)::aux
	real(8)::aux2
	integer::i,j
	
	do i=1,orden
		if (mat(i,i)==0) then
			j=i+1
			do while (mat(j,i)==0 .or. mat(i,j)==0 .and. j<=orden)
				j=j+1
			end do
			aux=mat(j,:)
			aux2=b(j)
			mat(j,:)=mat(i,:)
			b(j)=b(i)
			mat(i,:)=aux
			b(i)=aux2
		end if
	end do

end subroutine piveoteofilasESP

function normaMvec(vec)
	real(8),intent(in) , dimension(:)::vec
	real(8)::normaMvec
	normaMvec=abs(maxval(abs(vec)))
end function normaMvec

end program
