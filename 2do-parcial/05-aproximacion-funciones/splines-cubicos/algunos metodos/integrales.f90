PROGRAM integrales
implicit none
INTEGER, PARAMETER:: N=3
	REAL(8) x(1:N),y(1:N)
	CALL CargaDatos(x,y)
contains

SUBROUTINE CargaDatos(x,y)
	INTEGER i
	REAL(8) x(1:N),y(1:N)
	OPEN(UNIT=1,FILE='Puntos.txt',ACCESS='SEQUENTIAL',ACTION='READ')
	DO i=1,N
		READ(1,'(2F5.2)')x(i),y(i)
	END DO
	CLOSE(1,STATUS='KEEP')
END SUBROUTINE

SUBROUTINE trapecios(n,y)
	integer, intent(in) :: n
	real(8),intent(in), dimension(:) :: y
	real(8) :: area,h
	write(*,*)'ingerese H'
	read(*,*)h
	
	area = h*(y(1)+2*SUM(y(2:n-1))+y(n))/2.0

	write (*,'(f8.4)')area
	
end subroutine trapecios

SUBROUTINE simpson13(n,y)
	integer, intent(in) :: n
	real(8),intent(in), dimension(:) :: y
	real(8) :: area,h
	write(*,*)'ingerese H'
	read(*,*)h
	
	area = h*(y(1)+4*SUM(y(2:n-1:2))+2*SUM(y(3:n-2:2))+y(n))/3.0

	write (*,'(f8.4)')area
	
end subroutine simpson13

SUBROUTINE simpson38(n,y)
	integer, intent(in) :: n
	real(8),intent(in), dimension(:) :: y
	real(8) :: area,h
	integer :: i
	write(*,*)'ingerese H'
	read(*,*)h
	
	area = y(1)+y(n)+2*sum(y(4:n-2:3))
	do i=2,n-1,3
		if (i==n-1) then
			area=area+3*y(i)
		else
			area=area+3*(y(i)+y(i+1))
		end if
	end do
	area=(3./8.)*h*area
	
	write (*,'(f8.4)')area
	
end subroutine simpson38

function romberg(n,v)
	INTEGER  n,i,j,nt,nv,paso
	REAL(8) romberg,v(n),h
	REAL(8),ALLOCATABLE :: t(:)
	paso=N-1
	nt=INT(LOG(REAL(paso))/LOG(2.0))
	ALLOCATE(t(0:nt))
	DO i=0,nt
		t(i)=trap(INT(2.0**i)+1,paso*h,v(::paso))
		paso=paso/2
	END DO
	nv=nt-1
	DO j=2,nt+1
		DO i=0,nv
			t(i)=(4**(j-1)*t(i+1)-t(i))/(4**(j-1)-1)
		END DO
		nv=nv-1
	END DO
	romberg=t(0)
	DEALLOCATE(t)
end function romberg
function trap(n,h,v)
	INTEGER n
	REAL(8) v(n)
	REAL(8) trap, h
	trap = h*(v(1)+2*SUM(v(2:n-1))+v(n))/2.0
end function trap


END PROGRAM integrales
