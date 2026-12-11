PROGRAM guia6
IMPLICIT NONE
	INTEGER :: n,i
	real(8), dimension(:), allocatable :: x,y
	write (*,*)'ingrese cantidad de puntos'
	read (*,*)n
	allocate(x(n),y(n))
	
	call CargaDatos(n,x,y)
	call interpolacion(n,x,y)
CONTAINS

SUBROUTINE CargaDatos(n,x,y)
  INTEGER i,n
  REAL(8) x(:),y(:)
  OPEN(UNIT=1,FILE='Puntos.txt',ACCESS='SEQUENTIAL',ACTION='READ')
  OPEN(UNIT=2,FILE='ptos.dat',ACCESS='SEQUENTIAL',ACTION='WRITE')
  DO i=1,n
    READ(1,'(F8.4,F8.4)')x(i),y(i)
    WRITE(2,'(F8.4,F8.4)')x(i),y(i)
  END DO
  CLOSE(1,STATUS='KEEP')
  CLOSE(2,STATUS='KEEP')
END SUBROUTINE

subroutine interpolacion(n,x,y)
	integer, intent(in) :: n
	real(8), intent(in), dimension(:) ::x,y
	real(8), dimension(1:n,1:(n+1)) :: mat
	real(8), dimension(1:n) :: sn
	real(8) :: resu
	integer :: i,j,t,fila
	do j=1,n
		do i=1,n
			mat(i,j)=x(i)**(j-1)
		end do
		write(*,*)
	end do
	mat(:,(n+1))=y(:)
	DO t=1, n
		DO fila=1, t -1
			mat(fila,t+1:) = mat(fila,t+1:) - mat(t,t+1:)*mat(fila,t) / mat(t,t)
			mat(fila,t) = 0.0
		ENDDO
		DO fila=t+1, n
			mat(fila,t+1:) = mat(fila,t+1:) - mat(t,t+1:)*mat(fila,t) / mat(t,t)
			mat(fila,t) = 0.0
		ENDDO
	ENDDO
	DO i=n,1,-1
		sn(i)=mat(i,n+1)/mat(i,i)
	end do 
	OPEN(UNIT=2,FILE='grafico.dat',ACCESS='SEQUENTIAL',ACTION='WRITE')
	do i=1,n
		resu=0.0
		do j=1,n
			if (j==1) then
				resu=sn(j)
			else
				resu=resu+sn(j)*x(i)**(j-1)
			end if
		end do
		write(2,'(2f8.4)')x(i),resu
	end do
	CLOSE(2,STATUS='KEEP')
end subroutine interpolacion

subroutine lagrange(n,x,y)
	integer, intent(in) :: n
	real(8), intent(in), dimension(:) ::x,y
	integer :: i,j
	real(8)::deltax,valor,yi,resultado
	
	resultado=0
	deltax=0.05
	valor=minval(x)
	do while (valor<=maxval(x)+deltax)
		do i=1,n
			yi=y(i)
			do j=1,n
				if (j/=i) then
					yi=yi*(valor-x(j))/(x(i)-x(j))
				end if
			end do
			resultado=resultado+yi
		end do
		write(*,'(2f8.2)')valor,resultado
		resultado=0
		valor=valor+deltax
    end do
end subroutine lagrange

subroutine newtonAscentede(n,x,y)
	integer, intent(in) :: n
	real(8), intent(in), dimension(:) ::x,y
	real(8), dimension(1:n-1) :: df
	real(8) :: h,valor,resu,multi
	integer :: i,j
	h=x(2)-x(1)
	valor=x(1)
	call generadf(n,x,y,df)
	do while (valor<=x(n))
		resu=y(1)
		do i=1,n-1
			multi=df(i)
			do j=1,i
				multi=multi*(valor-x(1)-j+1)
			end do
				multi=multi/factorial(i-1)
				resu=resu+multi
		end do
		write (*,'(2f8.6)')valor,resu
		valor=valor+h
	end do


end subroutine newtonAscentede

subroutine generadf(n,x,y,df)
	integer, intent(in) :: n
	real(8), intent(in), dimension(:) ::x,y
	real(8), intent(inout), dimension(:) ::df
	real(8), dimension(1:(2*n-1),1:n) :: mat
	integer :: i,j,k
	k=1
	do j=1,n
		i=j
		do while (i<=(2*n-1))
			if (j==1) then
				mat(i,j)=y(k)
				k=k+1
			else
				mat(i,j)=mat(i+1,j-1)-mat(i-1,j-1)
				if (i==j) then
					df(j-1)=mat(i,j)
				end if
			end if
			i=i+2
		end do
	end do
end subroutine generadf
function factorial(i)
	integer, intent(in) :: i
	integer :: j
	integer :: factorial
	
	if (i==0) then
		factorial=1
	else
		factorial=1
		do j=1,i
			factorial=factorial*j
		end do
	
	end if
end function factorial

SUBROUTINE splines(n,x,y)
	INTEGER, INTENT(INOUT):: n
	REAL (8), INTENT(IN), DIMENSION(1:n) :: x,y
	REAL(8):: a(0:n-1), h(0:n-1),valor,deltax,imagen
	REAL(8), ALLOCATABLE :: b(:), c(:), d(:), uD(:), dD(:), lD(:)
	integer :: i,INFO
	a(:)=y(:)
	do i=0,n-1
		h(i)=x(i+1)-x(i)
	end do
	ALLOCATE(b(0:n-1), c(0:n-1), d(0:n-1))
	ALLOCATE(uD(0:n-2), dD(0:n-1), lD(0:n-2))
	uD(0) = 0
	dD(0) = 1
	lD(0) = h(0)
	c(0) = 0
	n=n-1
	DO i=1, n-1
		uD(i) = h(i)
		dD(i) = 2*(h(i-1)+h(i))
		lD(i) = h(i)
		c(i) = 3*((a(i+1)-a(i))/h(i) - (a(i)-a(i-1))/h(i-1))
	END DO
	dD(n) = 1
	lD(n-1) = 0
	c(n) = 0
	CALL DGTSV( n, 1, lD, dD, uD, c, n, INFO )
	DO i=0, n-1
		b(i) = (a(i+1)-a(i))/h(i) - h(i)*(2*c(i)+c(i+1))/3
		d(i) = (c(i+1)-c(i))/(3*h(i))
	ENDDO
	DEALLOCATE(uD, dD, lD)
	i=0
	deltax=0.5
	valor=x(1)
	do while (valor<=x(n))
		if (valor>x(i+1)) then
			i=i+1
		else
			imagen=a(i)+b(i)*(valor-x(i+1))+c(i)*(valor-x(i+1))**2+d(i)*(valor-x(i+1))**3
		end if
		write(*,'(2f8.4)')valor,imagen
		valor=valor+deltax
	end do

END SUBROUTINE splines
SUBROUTINE minimosCuadrados(n,x,y)
	integer, intent(inout) :: n
	real(8), intent(inout), dimension(:) ::x,y
	integer :: orden,i,j
	real(8), dimension(:,:),allocatable::mat
	real(8), dimension(:), allocatable:: b,sn
	
	write (*,*)'ingrese orden'
	read *,orden
	orden=orden+1
	allocate(mat(orden,orden),b(orden),sn(orden))
	do i=1,orden
		do j=1,orden
			if (i+j-2==0) then
				mat(i,j)=n
			else
				mat(i,j)=sumatoria(n,x,i+j-2)
			end if
		end do
	end do
	j=orden+1
	do i=1,orden
		if (i==1) then
			b(i)=sumatoria(n,y,1)
		else
			b(i)=productoriaRARA(n,x,y,i-1)
		end if
	end do
	DO i=1,orden
		do j=1,orden + 1
			write (*,'(f8.2)',advance= 'no')mat(i,j)
		end do
		write (*,*)
	end do
	call cholesky_solve(mat, b, sn, n)
	DO i=1,orden
		write (*,'(f8.2)',advance= 'no')sn(i)
	end do	
END SUBROUTINE

function sumatoria(n,x,i)
	integer, intent(in) :: n,i
	real(8), intent(in), dimension(:) ::x
	real(8) :: sumatoria
	integer:: j
	sumatoria=0
	do j=1,n
		sumatoria=sumatoria+x(j)**i
	end do
end function sumatoria

function productoriaRARA(n,x,y,i)
	integer, intent(in) :: n,i
	real(8), intent(in), dimension(:) ::x,y
	real(8)::productoriaRARA
	integer :: j
	productoriaRARA=0
	do j=1,n
		productoriaRARA=productoriaRARA + y(j)*x(j)**i
	end do
end function productoriaRARA

subroutine cholesky_solve(A, b, x,n)
        real(8), intent(inout) :: A(:,:), b(:), x(:)
        integer,intent(in)::n
        integer :: i, j, k

        ! Descomposición de Cholesky
        do k = 1, n
            A(k, k) = sqrt(A(k, k) - sum(A(k, 1:k-1)**2))
            do i = k+1, n
                A(i, k) = (A(i, k) - dot_product(A(i, 1:k-1), A(k, 1:k-1))) / A(k, k)
            end do
        end do

        ! Resolver Ly = b
        do i = 1, n
            x(i) = b(i) / A(i, i)
            do j = 1, i-1
                b(i) = b(i) - A(i, j) * x(j)
            end do
        end do

        ! Resolver L^T x = y
        do i = n, 1, -1
            x(i) = x(i) / A(i, i)
            do j = i+1, n
                x(i) = x(i) - A(j, i) * x(j)
            end do
        end do
end subroutine cholesky_solve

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
END PROGRAM guia6
