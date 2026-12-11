program ej77
implicit none
	real(8),dimension(0:5)::x,y,asc,p
	real(8)::xi,h
	integer::orden
	orden=5
	x=[0.5,1.0,1.5,2.,2.5,3.]
	y=[1.143,1.,0.828,0.667,5.33,0.428]
	asc=diferencias(y,6)
	xi=x(1)
	h=0.5
	call NewtonAscendente(p,asc,xi,h,orden)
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

SUBROUTINE MultVecBin(j,p,a,orden)
	integer, intent(in)::orden
	real(8),intent(inout),dimension(0:orden)::p
	real(8),dimension(0:orden)::Vaux
	REAL(8):: a
	INTEGER:: i,j
	Vaux=p
	Vaux=Vaux*a
	DO i=j,0,-1 !Hacemos un corrimiento del vector, yendo de atrás hacia adelante para no pisar ningún dato.
		p(i+1)=p(i)
	END DO
	p(0)=0
	p=p+Vaux
END SUBROUTINE
!METODO DE NEWTON-DIFERENCIAS ASCENDENTES
SUBROUTINE NewtonAscendente(P,VAsc,xi,horig,orden)
	integer,intent(in)::orden
	real(8),intent(inout),dimension(0:orden)::P
	real(8),intent(in),dimension(0:orden)::VAsc
	real(8),dimension(0:orden)::s
	REAL(8):: xi,horig,hact
	INTEGER i
	P=0
	!Preparamos el polinomio cargando los dos primeros términos de la fórmula
	P(0)=(-xi*VAsc(1)/horig)+VAsc(0)
	P(1)=VAsc(1)/horig
	hact=horig*horig
	s=0 !Cargamos el s inicial
	s(0)=-xi
	s(1)=1
	DO i=2,orden!Vamos hasta N-1 que es la cantidad de términos del polinomio
    !La función llama con el opuesto, es decir, si tenemos X-1 debemos llamar con -1
		CALL MultVecBin(i-1,s,-(xi+(i-1)*horig),orden) !Vamos multiplicando s 
		P=P+s*VAsc(i)/(Factorial(i)*hact)
		hact=hact*horig
	END DO
end subroutine NewtonAscendente

FUNCTION Factorial(n)
  INTEGER n,i,Factorial
  Factorial=1
  DO i=n,1,-1
    Factorial=Factorial*i  
  END DO
END FUNCTION
end program
