PROGRAM guia4

IMPLICIT NONE
	REAL(8),dimension(:,:),ALLOCATABLE :: mat(:,:)
	REAL(8),dimension(:),ALLOCATABLE :: b(:)
	real(8),dimension(:,:),ALLOCATABLE :: mate
	INTEGER :: n
	
	call residuo()
	
CONTAINS	
subroutine residuo()
	real(8),dimension(1:3,1:3) ::A,b,x,res,inv,deltax
	integer :: i,j
	A(1,1) = 3.2
	A(1,2) = -2.1
	A(1,3) = 8.1
	A(2,1) = 5.2
	A(2,2) = -3.7
	A(2,3) = 2.6
	A(3,1) = 1.2
	A(3,2) = 0.3
	A(3,3) = -1.4
	b=0.0
	b(1,1) = 9.2
	b(2,1) = 7.5
	b(3,1) = -2.7
	x=0.0
	x(1,1) = -0.7
	x(2,1) = -2.4
	x(3,1) = 0.7
	res=matmul(A,x)-b
	do i=1,3
		write(*,*)res(i,:)
		write(*,*)
	end do
	write(*,*)
	inv=invertir(3,A)
	deltax=res/inv
	x=x-deltax
	do i=1,3
		write(*,*)x(i,1)
		write(*,*)
	end do

	res=matmul(A,x)-b
	deltax=res/inv
	x=x-deltax
	do i=1,3
		write(*,*)x(i,1)
		write(*,*)
	end do
end subroutine residuo

FUNCTION invertir(n,mat)
	integer, intent(in) :: n
	real(8), intent(in), dimension(:,:) :: mat
	real(8), dimension(1:n,1:2*n) :: mate
	real(8), dimension(1:n,1:n) :: invertir
	integer :: i,j
	mate=0.
	mate=mat
	i=1
	do j=n+1,2*n
		mate(i,j)=1.
		i=i+1
	end do
	do i=1, n
    !dicvide a todos los eementos de la fila i-esima por el de la diagonal de esa fila
		mate(i,:)=mate(i,:)/mate(i,i)
    !hace cero a todos los elementos de debajo del pivote
		do j=i+1,n
			mate(j,:) = mate(j,:)- mate(i,:)*mate(j,i)
		end do
    !hace cero a todos los elementos por encima del pivote
		do j=1, i-1
			mate(j,:) = mate(j,:)- mate(i,:)*mate(j,i)
		end do
	end do
	invertir=mate(:,n+1:2*n)
END FUNCTION invertir

SUBROUTINE inicializacion(n,mat,b)
	INTEGER, intent(in) ::n
	real(8), dimension(:,:), intent(inout) :: mat(:,:)
	real(8), dimension(:), intent(inout) :: b(:)
	integer :: i,j
	DO i=1,n
		write (*,'(A,i2)')'ingrese termino independiente para la posicion: ',i
		read (*,*)b(i)
		do j=1,n
			write (*,'(A,2i2)')'ingrese valor para la posicion: ',i,j
			read (*,*)mat(i,j)
		end do
	end do
END SUBROUTINE inicializacion

SUBROUTINE muestra(n,mat,b)
	INTEGER, intent(in) ::n
	real(8), dimension(:,:), intent(inout) :: mat(:,:)
	real(8), dimension(:), intent(inout) :: b(:)
	integer :: i,j
	DO i=1,n
		do j=1,n
			write (*,'(f8.2)',advance= 'no')mat(i,j)
		end do
		write (*,'(a,f8.2)',advance= 'yes')'|',b(i)
	end do
END SUBROUTINE muestra

SUBROUTINE pivoteoC(n,mat,b)
	INTEGER, intent(in) ::n
	real(8), dimension(:,:), intent(inout) :: mat(:,:)
	real(8), dimension(:), intent(inout) :: b(:)
	real(8) :: aux(n)
	integer :: i,j
	DO i=1,n
		do j=i+1,n
			if (abs(mat(i,j))>abs(mat(i,i))) then
				aux(:)=mat(:,i)
				mat(:,i)=mat(:,j)
				mat(:,j)=aux(:)
			end if
		end do
	end do
END SUBROUTINE pivoteoC

SUBROUTINE pivoteoF(n,mat,b)
	INTEGER, intent(in) ::n
	real(8), dimension(:,:), intent(inout) :: mat(:,:)
	real(8), dimension(:), intent(inout) :: b(:)
	real(8) :: aux(n),auxb
	integer :: i,j
	DO j=1,n
		do i=j,n
			if (abs(mat(i,j))>abs(mat(j,j))) then
				aux(:)=mat(j,:)
				mat(j,:)=mat(i,:)
				mat(i,:)=aux(:)
				auxb=b(j)
				b(j)=b(i)
				b(i)=auxb
			end if
		end do
	end do
END SUBROUTINE pivoteoF

SUBROUTINE gauss(n,mat,b)
	INTEGER, intent(inout) ::n
	real(8), dimension(:,:), intent(inout) :: mat(:,:)
	real(8), dimension(:), intent(inout) :: b(:)
	real(8),dimension(n,n+1) :: mate
	integer :: t,orden,fila,i,j
	orden=n
	mate(:,:)=mat(1:n,1:n)
	mate(:,n+1)=b(:)
	DO t=1, orden
		DO fila=t+1, orden
			mate(fila,t+1:) = mate(fila,t+1:) - mate(t,t+1:)*mate(fila,t) / mate(t,t)
			mate(fila,t) = 0.0
		ENDDO
	ENDDO
	do i=1,n
		do j=1,n+1
			write (*,'(f8.2)',advance= 'no')mate(i,j)
		end do
			WRITE (*,*)
	end do
end SUBROUTINE gauss

SUBROUTINE gaussJordan(n,mate)
	INTEGER, intent(inout) ::n
	real(8), dimension(:,:), intent(inout) :: mate(:,:)
	integer :: t,orden,fila,i,j
	orden=n
	DO t=1, orden
		DO fila=1, t -1
			mate(fila,t+1:) = mate(fila,t+1:) - mate(t,t+1:)*mate(fila,t) / mate(t,t)
			mate(fila,t) = 0.0
		ENDDO
		DO fila=t+1, orden
			mate(fila,t+1:) = mate(fila,t+1:) - mate(t,t+1:)*mate(fila,t) / mate(t,t)
			mate(fila,t) = 0.0
		ENDDO
	ENDDO
end SUBROUTINE gaussJordan

SUBROUTINE solucionGS(n,mate)
	INTEGER, intent(inout) ::n
	real(8), dimension(:,:), intent(inout) :: mate(:,:)
	real(8) :: vecS(1:n)
	integer :: i
	Call gaussJordan(n,mate)
	do i=1,n
		vecS(i)=mate(i,i)/mate(i,n+1)
	end do
END SUBROUTINE solucionGS

SUBROUTINE crout(A,orden)
	REAL(8) A(orden,orden)
	INTEGER fila, col, i, k,orden
	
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

END SUBROUTINE crout

SUBROUTINE croutSN(A,orden,b)
	REAL(8) A(orden,orden),x(orden),b(orden),c(orden)
	INTEGER fila, col, i, k,orden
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

end subroutine

FUNCTION normaM(n,mat)
	real(8) :: normaM,aux=0
	INTEGER, intent(inout) ::n
	real(8), dimension(:,:), intent(inout) :: mat(:,:)
	integer :: i,j
	normaM=-99.0
	do i=1,n
		do j=1,n
			aux=aux+mat(i,j)
		end do
		if (aux>normaM) then
			normaM=aux
		end if
		aux=0.0
	end do
end FUNCTION normaM

FUNCTION normaL(n,mat)
	real(8) :: normaL,aux=0
	INTEGER, intent(inout) ::n
	real(8), dimension(:,:), intent(inout) :: mat(:,:)
	integer :: i,j
	normaL=-99.0
	do j=1,n
		do i=1,n
			aux=aux+mat(i,j)
		end do
		if (aux>normaL) then
			normaL=aux
		end if
		aux=0.0
	end do
end FUNCTION normaL

FUNCTION normaF(n,mat)
	real(8) :: normaF
	INTEGER, intent(inout) ::n
	real(8), dimension(:,:), intent(inout) :: mat(:,:)
	integer :: i,j
	do j=1,n
		do i=1,n
				normaF=normaF+mat(i,j)**2.0
		end do
	end do
	normaF=sqrt(normaF)
end FUNCTION normaF

FUNCTION condNum(n,mat,mati)
	real(8), dimension(:,:), intent(inout) :: mat(:,:),mati(:,:)
	integer, intent(inout) :: n
	real(8) :: condNum
	condNum=normaM(n,mat)*normaM(n,mati)
END FUNCTION condNum

FUNCTION normaMV(vec)
	real(8), dimension(:), intent(in) :: vec(:)
	real(8) :: normaMV
	normaMV=maxval(vec(:))
end function normaMV

FUNCTION normaEV(n,vec)
	real(8), dimension(:), intent(inout) :: vec(:)
	integer, intent(in) :: n
	real(8) :: normaEV
	integer :: i
	do i=1,n
		normaEV=normaEV+vec(i)**2.0
	end do
	normaEV=sqrt(normaEV)
end function normaEV

SUBROUTINE jacobi(n,mat,b)
	real(8), intent(in),dimension(:,:)::mat
	real(8), intent(in),dimension(:)::b
	integer, intent(inout)::n
	real(8),dimension(1:n)::x,x_ant
	real(8)::tol,error
	integer ::max_iter,iter,i,j
	write (*,*)'ingrese tolerancia'
	read (*,*)tol
	write (*,*)'ingrese cantidad de iteraciones'
	read (*,*)max_iter
	do i=1,n
		write (*,*)'ingrese valor inicial de vector'
		read(*,*)x(i)
	end do
	iter=0
	error=tol
	DO WHILE ((iter < max_iter) .AND. (tol <= error))
		x_ant = x
		DO i=1, n
			x(i) = b(i)
			DO j=1, i-1
				x(i) = x(i) - mat(i,j) * x_ant(j)
			ENDDO
			DO j=i+1, n
				x(i) = x(i) - mat(i,j) * x_ant(j)
			ENDDO
			x(i) = x(i) / mat(i,i)
		ENDDO
		iter = iter + 1
		error = normaMV(x_ant - x)
	ENDDO
	do i=1,n
		write (*,*)x(i)
	end do
END SUBROUTINE jacobi

SUBROUTINE gaussSeidel(n,mat,b)
	real(8), intent(in),dimension(:,:)::mat
	real(8), intent(in),dimension(:)::b
	integer, intent(inout)::n
	real(8),dimension(1:n)::x,x_ant
	real(8)::tol,error
	integer ::max_iter,iter,i,j
	write (*,*)'ingrese tolerancia'
	read (*,*)tol
	write (*,*)'ingrese cantidad de iteraciones'
	read (*,*)max_iter
	do i=1,n
		write (*,*)'ingrese valor inicial de vector'
		read(*,*)x(i)
	end do
	iter = 0
	error = tol
	DO WHILE ((iter < max_iter) .AND. (tol <= error))
		DO i=1, n
			x(i) = b(i)
			DO j=1, i-1
				x(i) = x(i) - mat(i,j) * x(j)
			ENDDO
			DO j=i+1, n
				x(i) = x(i) - mat(i,j) * x(j)
			ENDDO
			x(i) = x(i) / mat(i,i)
		ENDDO
		iter = iter + 1
		error = normaMV(MATMUL(mat,x) - b)
	ENDDO
END SUBROUTINE gaussSeidel

FUNCTION isDiagDom(n,mat)
	integer, intent(in) :: n
	real(8), intent(in),dimension(:,:) :: mat
	real(8) ::suma=0,diag=-1.0
	integer :: isDiagDom,j,i=1
	DO 	while (abs(suma)>abs(diag) .AND. i<=n)
		suma=0
		diag=mat(i,i)
		do j=1,n
			if (j/=i) then
				suma= suma + mat(i,j)
			end if
		end do
		i=i+1
	end do
	if (i<=n) then
		isDiagDom=0
	else
		isDiagDom=1
	end if
end function isDiagDom

FUNCTION matresiduo(n,mat,x)
	real(8),intent(inout),dimension(1:n,1:n) :: mat
	real(8),intent(inout),dimension(1:n) :: x
	integer, intent(in) :: n
	real(8), dimension(1:n,1:n) :: matid,matresiduo,xaux
	integer :: i
	matid=0
	xaux=0
	do i=1,n
		xaux(i,1)=x(i)
		mat(i,i)=1
	end do
	matresiduo=abs(matmul(mat,xaux)-matid)
END FUNCTION matresiduo 

FUNCTION NumCondicion(Mat,MatInv)
  REAL(8) Mat(n,n),MatInv(n,n),NumCondicion
  NumCondicion=MAXVAL(SUM(ABS(Mat),DIM=1))*MAXVAL(SUM(ABS(MatInv),DIM=1))
END FUNCTION

SUBROUTINE refinamiento(n,mat,term_indep,sol)
	integer, intent(inout) :: n
	real(8), intent(inout), dimension(:,:) :: mat
	real(8), intent(inout), dimension(:) :: term_indep
	real(8), intent(inout), dimension(:) :: sol
	real(8), dimension(1:n,1:n) :: x,resto,b,deltax
	real(8) :: tol
	tol=0.0001
	x(1,:)=sol
	b(1,:)=term_indep
	resto=0
	do while (abs(normaM(n,resto))>tol)
		resto=matmul(mat,x)-b
		if (abs(normaM(n,resto))>tol) then
			deltax=matmul(resto,invertir(n,mat))
			x=x-deltax
		end if
	end do
END SUBROUTINE refinamiento

END PROGRAM guia4
