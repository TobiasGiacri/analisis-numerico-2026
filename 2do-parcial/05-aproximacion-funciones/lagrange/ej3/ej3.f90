program ej3
implicit none
	real(8),dimension(1:3)::x,y,l
	real(8),dimension(1:5)::x1,y1,l1
	x1=[0.,0.25,0.5,0.75,1.]
	y1=[0.9163,0.8109,0.6931,0.5596,0.4055]
	x=[0.25,0.5,0.75]
	y=[0.8109,0.6931,0.5596]
	write(*,*)"polinomio de lagrange para 3 puntos"
	call LagrangePol(3,x,y,l)
	write(*,*)"polinomio resultante x^0 x^1 ... x^n-1",l
	write(*,*)"error de lagrange para 3 puntos en x=0.6",errorLagrange(x,0.6,-0.26,5)
	write(*,*)"polinomio de lagrange para 5 puntos"
	call LagrangePol(5,x1,y1,l1)
	write(*,*)"polinomio resultante x^0 x^1 ... x^n-1",l1
	write(*,*)"poliomio de 5 puntos en x=0.6",lagrange(x1,y1,5,0.6)
contains
function lagrange(x,y,orden,punto)
	real(8),intent(in),dimension(:)::x,y
	real::punto
	integer,intent(in)::orden
	real(8)::lagrange,aux
	integer::i,j
	lagrange=0.
	do i=1,orden
		aux=y(i)
		do j=1,orden
			if (j/=i) then
				aux=aux*(punto-x(j))/(x(i)-x(j))
			end if
		end do
		lagrange=lagrange+aux
	end do

end function lagrange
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

end program
