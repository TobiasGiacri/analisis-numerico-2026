program ej4
implicit none
	real(8),dimension(1:4)::x,y,l
	x=[1.,1.+1./3.,1.+2./3.,2.]
	y=[0.,0.28,0.5,0.69]
	call LagrangePol(4,x,y,l)
	write(*,*)"polinomio resultante x^0 x^1 ... x^n-1",l
	write(*,*)"error en x=1.1:",errorLagrange(x,1.1,24./(1.1)**5.,4)
	write(*,*)"error en x=1.9:",errorLagrange(x,1.9,24./(1.9)**5.,4)
contains
SUBROUTINE MultVecBin(j,p,a,n)
	integer n
	REAL(8) a,p(1:n),Vaux(1:n)
	INTEGER i,j
	Vaux=p
	Vaux=VAux*a
	DO i=j,1,-1 !Hacemos un corrimiento del vector, yendo de atrás hacia adelante para no pisar ningún dato.
		p(i+1)=p(i)
	END DO
	p(1)=0
	p=p+Vaux
END SUBROUTINE

!METODO DE LAGRANGE
SUBROUTINE LagrangePol(n,x,y,l)
	real(8), intent(in), dimension(:)::x,y
	real(8), intent(inout), dimension(:)::l
	integer, intent(in)::n
	REAL(8):: denom,p(1:n)
	INTEGER:: i,j,k
	l=0
	DO k=1,n
		p=0
		p(1)=1
		j=1 ! Tamaño real del polinomio hasta el momento
		denom = 1.
		DO i=1,n
			IF (k/=i) THEN
				CALL MultVecBin(j,p,-x(i),n) !Llamo con j-1 que será el indice de la última
				!componente a mover (todas las anteriores se moverán también)
				denom=denom*(x(k)-x(i))
				j=j+1
			END IF
		END DO
		p=p*y(k)/denom
		l=l+p
	END DO
END SUBROUTINE LagrangePol
function errorLagrange(x,p,d,orden)
	real(8),intent(in),dimension(:)::x
	real::p,d
	integer,intent(in)::orden
	real(8)::errorLagrange
	integer::i
	errorLagrange=1.
	do i=1,orden
		errorLagrange=errorLagrange*(p-x(i))
	end do
	errorLagrange=errorLagrange*d/factorial(orden+1)
end function errorLagrange
function factorial(orden)
	integer,intent(in)::orden
	real(8)::factorial
	integer::i
	factorial=1.
	do i=1,orden
		factorial=factorial*i
	end do
end function factorial


end program
