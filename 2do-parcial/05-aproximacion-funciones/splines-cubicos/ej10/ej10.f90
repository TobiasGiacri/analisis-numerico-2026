program ej10
implicit none
	real(8),dimension(1:3)::x,y,pol
	real(8),dimension(1:5)::x1,y1,pol1
	real(8),dimension(1:7)::x2,y2,pol2
	x=[-1.,0.,1.]
	y=[0.,5.,0.]
	call LagrangePol(3,x,y,pol)
	write(*,*)"Polinomio lagrange grado 2 (x^0 x^1 ... x^n-1):",pol
	write(*,*)"splines con 3 puntos"
	call Splines(x,y,3)
	
	x1=[-1.,-0.5,0.,0.5,1.]
	y1=[0.,0.,5.,0.,0.]
	call LagrangePol(5,x1,y1,pol1)
	write(*,*)"Polinomio lagrange grado 4 (x^0 x^1 ... x^n-1):",pol1
	write(*,*)"splines con 5 puntos"
	call Splines(x1,y1,5)
	
	x2=[-1.,-2./3.,-1./3.,0.,1./3.,2./3.,1.]
	y2=[0.,0.,0.,5.,0.,0.,0.]
	call LagrangePol(7,x2,y2,pol2)
	write(*,*)"Polinomio lagrange grado 6 (x^0 x^1 ... x^n-1):",pol2
	write(*,*)"splines con 7 puntos"
	call Splines(x2,y2,7)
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

subroutine Splines(x,y,orden)
	real(8),intent(in),dimension(:)::x,y
	integer,intent(in)::orden
	real(8),dimension(1:orden-1)::h
	real(8),dimension(1:orden)::a,c,b,d,UD,DD,LD,TI
	real(8)::adv,deltax,p
	integer::i
	a=y
	do i=1,orden-1
		h(i)=x(i+1)-x(i)
	end do
	UD=0.
	LD=0.
	DD=1.
	TI=0.
	do i=2,orden-1
		LD(i)=h(i-1)
		DD(i)=2.*(h(i-1)+h(i))
		UD(i)=h(i)
		TI(i)=3*((a(i+1)-a(i))/h(i) - (a(i)-a(i-1))/h(i-1))
	end do
	call thomas(LD,DD,UD,TI,c,orden-1)
	c(orden)=0.
	do i=1,orden-1
		b(i)=(a(i+1)-a(i))/h(i)-(2.*c(i)+c(i+1))*h(i)/3.
		d(i)=(c(i+1)-c(i))/(3.*h(i))
	end do
	write(*,*)"a:",a(:orden-1)
	write(*,*)"b:",b(:orden-1)
	write(*,*)"c:",c(:orden-1)
	write(*,*)"d:",d(:orden-1)
	open(2,file='Splines2.dat')
	adv=0.1
	deltax=-1.
	do while (deltax<=1.1)
		p=0.
		if (deltax<=0.) then
			p=a(1)+b(1)*deltax+c(1)*deltax**2.+d(1)*deltax**3.
		else
			p=a(2)+b(2)*deltax+c(2)*deltax**2.+d(2)*deltax**3.
		end if
		write(2,*)deltax,p
		deltax=deltax+adv
	end do
end subroutine Splines

subroutine thomas(a, b, c, d, x, n)
    real(8), intent(inout),dimension(:) :: a, b, c, d
    real(8), intent(inout),dimension(:) :: x
    integer, intent(in) :: n
    real(8),dimension(1:n) :: m
    integer :: i

    ! Eliminación hacia adelante
    m(1) = a(1) / b(1)
    b(1) = b(1) - m(1) * c(1)
    d(1) = d(1) - m(1) * d(1)
    do i = 2, n-1
        m(i) = a(i) / b(i-1)
        b(i) = b(i) - m(i) * c(i-1)
        d(i) = d(i) - m(i) * d(i-1)
    end do

    ! Sustitución hacia atrás
    x(n) = d(n) / b(n)
    do i = n-1, 1, -1
        x(i) = (d(i) - c(i) * x(i+1)) / b(i)
    end do
    
end subroutine thomas
end program
