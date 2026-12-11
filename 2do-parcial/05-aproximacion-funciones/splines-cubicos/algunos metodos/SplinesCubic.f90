PROGRAM SplinesC
IMPLICIT NONE
	integer :: n,i
	real(8),allocatable,dimension(:)::x,a,h
	read(*,*)n
	n=n-1
	allocate(x(0:n),a(0:n),h(0:n-1))
	do i=0,n
		read(*,*)x(i),a(i)
	end do
	do i=0,n-1
		h(i)=x(i+1)-x(i)
	end do
	call splineCubico(a, h, n)
CONTAINS

SUBROUTINE splineCubico(a, h, n)
	integer, intent(in) :: n
	REAL(8) a(0:), h(0:)
	REAL(8), ALLOCATABLE :: b(:), c(:), d(:), uD(:), dD(:), lD(:)
	INTEGER  i
	!print *, n
	ALLOCATE(b(0:n), c(0:n), d(0:n))
	ALLOCATE(uD(0:n-1), dD(0:n), lD(0:n-1))
	uD(0) = 0
	dD(0) = 1
	lD(0) = h(0)
	c(0) = 0
	DO i=1, n-1
		uD(i) = h(i)
		dD(i) = 2*(h(i-1)+h(i))
		lD(i) = h(i)
		c(i) = 3*((a(i+1)-a(i))/h(i) - (a(i)-a(i-1))/h(i-1))
	END DO
	dD(n) = 1
	lD(n-1) = 0
	c(n) = 0
	call Thomas(lD,dD,uD,c,n)
	DO i=0, n-1
		b(i) = (a(i+1)-a(i))/h(i) - h(i)*(2*c(i)+c(i+1))/3
		d(i) = (c(i+1)-c(i))/(3*h(i))
		write (*,'(4f8.4)')a(i),b(i),c(i),d(i)
	ENDDO
 DEALLOCATE(uD, dD, lD)
END SUBROUTINE

SUBROUTINE Thomas(a, b, c, d, n)
	real(8),intent(inout), dimension(:):: a, b, c, d
	integer,intent(in) :: n
	real(8), dimension(0:n):: u
	integer :: i
	! Eliminación hacia adelante
	do i = 2, n
		a(i-1) = a(i-1) / b(i-1)
		b(i) = b(i) - a(i-1) * c(i-1)
		d(i) = d(i) - a(i-1) * d(i-1)
	end do

  ! Sustitución hacia atrás
	u(n) = d(n) / b(n)
	do i = n-1, 0, -1
		u(i) = (d(i) - c(i) * u(i+1)) / b(i)
	end do

	! Impresión de la solución
	!print *, "Solución:"
	!do i = 0, n
	!	print *, "u(", i, ") =", u(i)
	!end do
	c=u
END SUBROUTINE
END PROGRAM SplinesC
