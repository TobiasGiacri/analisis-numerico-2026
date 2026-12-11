program ej11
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
	call jacobi(m,b,x,4)
	write(*,*)x
contains
SUBROUTINE jacobi(a, b, x, orden)
! Subrutima de Jacobi
	REAL(8), INTENT(IN), DIMENSION(:,:) :: a
	REAL(8), INTENT(IN), DIMENSION(:) :: b
	REAL(8), INTENT(INOUT), DIMENSION(:) :: x
	INTEGER, INTENT(IN) :: orden
	
	INTEGER:: iter, i, j, max_iter
	REAL(8), dimension(1:orden) :: x_ant,res
	integer :: flag

	flag=0
	iter = 0
	max_iter=100
	
	DO WHILE ((iter < max_iter))
		x_ant = x
		DO i=1, orden
			x(i) = b(i)
			DO j=1, i-1
				x(i) = x(i) - a(i,j) * x_ant(j)
			ENDDO
			DO j=i+1, orden
				x(i) = x(i) - a(i,j) * x_ant(j)
			ENDDO
			x(i) = x(i) / a(i,i)
		ENDDO
		res=matxvec(a,x,4)-b
		if (maxval(res)<0.0000007 .and. flag==0) then
			flag=1
		end if
		iter = iter + 1
	ENDDO

END SUBROUTINE jacobi

function normaMvec(vec,orden)
	real(8),intent(in) , dimension(:)::vec
	integer,intent(in)::orden
	real(8)::normaMvec
	integer::i
	normaMvec=-1.
	do i=1,orden
		if (abs(vec(i))>normaMvec) then
			normaMvec=abs(vec(i))
		end if
	end do
end function normaMvec

function matxvec(mat,vec,orden)
	real(8),intent(in),dimension(:,:) :: mat
	real(8),intent(in),dimension(:)::vec
	integer,intent(in)::orden
	real(8),dimension(1:orden)::matxvec
	integer::i,j
	DO i = 1, orden
		matxvec(i) = 0.0
		DO j = 1, orden
			matxvec(i) = matxvec(i) + mat(i, j) * vec(j)
		END DO
	END DO
end function matxvec
end program
