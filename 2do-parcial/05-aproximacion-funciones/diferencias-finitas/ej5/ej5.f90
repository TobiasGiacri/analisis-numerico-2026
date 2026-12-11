program ej5
implicit none
	real(8),dimension(1:5)::x,y,asc,p
	real(8)::xi,h
	x=[0.,0.25,0.5,0.75,1.]
	y=[0.9162,0.8109,0.6931,0.5596,0.4055]
	asc=diferencias(y,5)
	xi=x(1)
	h=0.25
	call NewtonAscendente(p,asc,xi,h,5)
	write(*,*)"polinomio resultante x^0 x^1 ... x^n-1",p
contains
function diferencias(y,orden)
	real(8),intent(in),dimension(:)::y
	integer,intent(in)::orden
	real(8),dimension(1:orden)::diferencias
	real(8),dimension(1:orden,1:orden)::mat
	integer::i,j
	mat(:,1)=y
	do j=2,orden
		do i=1,orden+1-j
			mat(i,j)=mat(i+1,j-1)-mat(i,j-1)
		end do
	end do
	diferencias=mat(1,:)
end function diferencias
SUBROUTINE MultVecBin(j,p,a,n)
	real(8),intent(inout),dimension(:)::p
	integer,intent(in)::n
	REAL(8),intent(in)::a
	integer,intent(in)::j
	real(8),dimension(1:n)::Vaux
	INTEGER:: i
	Vaux=p
	Vaux=Vaux*a
	DO i=j,1,-1 !Hacemos un corrimiento del vector, yendo de atrás hacia adelante para no pisar ningún dato.
		p(i+1)=p(i)
	END DO
	p(1)=0
	p=p+Vaux
END SUBROUTINE
!METODO DE NEWTON-DIFERENCIAS ASCENDENTES
SUBROUTINE NewtonAscendente(P,VAsc,xi,horig,n)
	real(8),intent(inout),dimension(:)::P
	real(8),intent(in),dimension(:)::VAsc
	real(8),intent(in)::xi,horig
	integer,intent(in)::n
	REAL(8),dimension(1:n)::s
	REAL(8)::hact
	INTEGER::i
	P=0
	!Preparamos el polinomio cargando los dos primeros términos de la fórmula
	P(1)=(-xi*VAsc(2)/horig)+VAsc(1)
	P(2)=VAsc(2)/horig
	hact=horig*horig
	s=0 !Cargamos el s inicial
	s(1)=-xi
	s(2)=1
	DO i=3,N !Vamos hasta N-1 que es la cantidad de términos del polinomio
		!La función llama con el opuesto, es decir, si tenemos X-1 debemos llamar con -1
		CALL MultVecBin(i,s,-(xi+(i)*horig),n) !Vamos multiplicando s 
		P=P+s*VAsc(i)/(factorial(i)*hact)
		hact=hact*horig
	END DO
END SUBROUTINE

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
