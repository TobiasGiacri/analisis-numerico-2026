program newtoncotesASC
IMPLICIT NONE
	INTEGER, PARAMETER:: N=6
	REAL(8) x(1:N),y(1:N)
	CALL CargaDatos(x,y)
	CALL newtonASC(x,y)
CONTAINS

SUBROUTINE CargaDatos(x,y)
  INTEGER i
  REAL(8) x(1:N),y(1:N)
  OPEN(UNIT=1,FILE='Puntos.txt',ACCESS='SEQUENTIAL',ACTION='READ')
  DO i=1,N
    READ(1,'(F5.2,F7.4)')x(i),y(i)
  END DO
  CLOSE(1,STATUS='KEEP')
END SUBROUTINE

SUBROUTINE newtonASC(x,y)
	real(8),intent(in),dimension(:)::x,y
	integer :: i,j,k
	real(8) :: h,resultado,valor,deltax,multi
	real(8),dimension(1:n,1:n)::mat
	real(8),dimension(1:n)::dif
	h=x(2)-x(1)
	mat(:,1)=y(:)
	do i=1,n
		write(*,'(f8.2)')mat(i,1)
	end do
	write(*,*)
	k=1
	do j=2,n
		do i=1,n-k
			mat(i,j)= mat(i+1,j-1)- mat(i,j-1)
		end do
		k=k+1
	end do
	dif(:)=mat(1,:)
	valor=minval(x)
	deltax=0.01
	do while (valor<=maxval(x))
		resultado=0.
		do i=1,n
			multi=dif(i)
			if (i/=1) then
				do j=1,i-1
					multi=multi*(((valor-x(1))/h)-j+1)
				end do
				resultado=resultado+multi/factorial(j)
			else
				resultado=resultado+multi
			end if
			
		end do
		write(*,'(2f8.3)')valor,resultado
		valor=valor+deltax
	end do
	
END SUBROUTINE

function factorial(i)
	integer, intent(in) ::i
	integer :: factorial,k
	factorial=1
	if (i/=0) then
		do k=1,i
			factorial=factorial*k
		end do
	end if
end function factorial
end program newtoncotesASC
