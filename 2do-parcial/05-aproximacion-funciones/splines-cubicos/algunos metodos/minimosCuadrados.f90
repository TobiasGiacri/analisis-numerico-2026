PROGRAM minimos
IMPLICIT NONE
	INTEGER, PARAMETER:: N=17
	REAL(8) x(1:N),y(1:N)
	CALL CargaDatos(x,y)
	CALL minimosCuadrados(x,y)

CONTAINS

SUBROUTINE CargaDatos(x,y)
  INTEGER i
  REAL(8) x(1:N),y(1:N)
  OPEN(UNIT=1,FILE='Puntos.txt',ACCESS='SEQUENTIAL',ACTION='READ')
  DO i=1,N
    READ(1,'(2F8.4)')x(i),y(i)
  END DO
  CLOSE(1,STATUS='KEEP')
END SUBROUTINE

SUBROUTINE minimosCuadrados(x,y)
	real(8), intent(inout), dimension(:) ::x,y
	integer :: orden,i,j
	real(8), dimension(:,:),allocatable::mat
	real(8), dimension(:), allocatable:: b
	
	write (*,*)'ingrese orden'
	read *,orden
	orden=orden+1
	
	allocate(mat(orden,orden),b(orden))
	
	do i=1,orden
		do j=1,orden
			if (i+j-2==0) then
				mat(i,j)=N
			else
				mat(i,j)=sumatoria(x,i+j-2)
			end if
		end do
	end do
	j=orden+1
	do i=1,orden
		if (i==1) then
			b(i)=sumatoria(y,1)
		else
			b(i)=productoriaRARA(x,y,i-1)
		end if
	end do
	DO i=1,orden
		do j=1,orden
			write (*,'(f8.2)',advance= 'no')mat(i,j)
		end do
		write (*,'(f8.2)')b(i)
	end do
	call cholesky(mat,b,orden,x,y)

END SUBROUTINE minimosCuadrados

function sumatoria(x,i)
	integer, intent(in) :: i
	real(8), intent(in), dimension(:) ::x
	real(8) :: sumatoria
	integer:: j
	sumatoria=0
	do j=1,N
		sumatoria=sumatoria+x(j)**i
	end do
end function sumatoria

function productoriaRARA(x,y,i)
	integer, intent(in) :: i
	real(8), intent(in), dimension(:) ::x,y
	real(8)::productoriaRARA
	integer :: j
	productoriaRARA=0
	do j=1,N
		productoriaRARA=productoriaRARA + y(j)*x(j)**i
	end do
end function productoriaRARA
	
subroutine cholesky(A,b,n,vecx,vecy)
	REAL(8),intent(in),dimension(:,:) :: A
	REAL(8),intent(in),dimension(:) :: b,vecx,vecy
	integer, intent(in) :: n
	real(8) :: L(n,n),y(n),x(n),resu
	integer :: i, j

	! Inicializar matrices con ceros
	L = 0.0d0
	y = 0.0d0
	x = 0.0d0

	! Factorización de Cholesky
	do i = 1, n
		do j = 1, i
			if (i == j) then
				L(i, j) = sqrt(A(i, i) - sum(L(i, 1:j-1)**2))
			else
				L(i, j) = (A(i, j) - sum(L(i, 1:j-1) * L(j, 1:j-1))) / L(j, j)
			end if
		end do
	end do

	! Resolver Ly = b
	do i = 1, n
		y(i) = (b(i) - dot_product(L(i, 1:i-1), y(1:i-1))) / L(i, i)
	end do

	! Resolver L^T x = y
	do i = n, 1, -1
		x(i) = (y(i) - dot_product(L(i+1:n, i), x(i+1:n))) / L(i, i)
	end do
	! Imprimir solución del sistema Ax = b
	write (*,*) 'Solucion x del sistema Ax = b:'
	write (*,'(f20.4)')  x
	call graficar(x,vecx,n,vecy)
end subroutine cholesky
	
subroutine graficar(coef,x,orden,y)
	real(8), intent(in), dimension(:) :: coef,x,y
	integer, intent(in) :: orden
	integer :: i,j
	real(8) :: resu,rms,varianza
	OPEN(UNIT=2,FILE='mc10.dat',ACCESS='SEQUENTIAL',ACTION='WRITE')
	rms=0
	do i=1,N
		resu=0.0
		do j=1,orden
			if (j==1) then
				resu=coef(j)
			else
				resu=resu+coef(j)*x(i)**(j-1)
			end if
		end do
		write(2,'(2f8.4)')x(i),resu
		rms=rms+(y(i)-resu)**2.
	end do
	varianza=rms/(N-orden-1)
	rms=sqrt(rms/N)
	write(*,*)rms,varianza
	CLOSE(2,STATUS='KEEP')


end subroutine
END PROGRAM minimos
