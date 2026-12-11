program ej8
implicit none
	real(8),dimension(1:5)::x,y
	integer, parameter :: g1=2,g2=3,g3=4
	real(8), dimension(1:g1,1:g1+1)::aux
	real(8), dimension(1:g1,1:g1)::mat
	real(8), dimension(1:g1)::b,sn
	
	real(8), dimension(1:g2,1:g2+1)::aux2
	real(8), dimension(1:g2,1:g2)::mat2
	real(8), dimension(1:g2)::b2,sn2
	
	real(8), dimension(1:g3,1:g3+1)::aux3
	real(8), dimension(1:g3,1:g3)::mat3
	real(8), dimension(1:g3)::b3,sn3
	
	x=[0.,0.25,0.5,0.75,1.]
	y=[1.,1.284,1.6487,2.117,2.7183]
	
	aux=matrizMinimosCuadrados(x,y,5,g1)
	mat=aux(:,1:g1)
	b=aux(:,g1+1)
	call cholesky(mat,b,g1,sn)
	write(*,*)"polinomio de grado 1(x^0 x^1 ... x^n-1):",sn
	
	aux2=matrizMinimosCuadrados(x,y,5,g2)
	mat2=aux2(:,1:g2)
	b2=aux2(:,g2+1)
	call cholesky(mat2,b2,g2,sn2)
	write(*,*)"polinomio de grado 2(x^0 x^1 ... x^n-1):",sn2
	
	aux3=matrizMinimosCuadrados(x,y,5,g3)
	mat3=aux3(:,1:g3)
	b3=aux3(:,g3+1)
	call cholesky(mat3,b3,g3,sn3)
	write(*,*)"polinomio de grado 3(x^0 x^1 ... x^n-1):",sn3
	
contains
function matrizMinimosCuadrados(x,y,orden,grado)
	real(8),intent(in),dimension(:)::x,y
	integer, intent(in)::orden,grado
	real(8),dimension(1:grado,1:grado+1)::matrizMinimosCuadrados
	integer::i,j
	do i=1,grado
		do j=1,grado
			if (j==1 .and. i==1) then
				matrizMinimosCuadrados(i,j)=orden
			else
				matrizMinimosCuadrados(i,j)=suma(x,orden,i+j-2)
			end if
		end do
		matrizMinimosCuadrados(i,grado+1)=suma2(x,y,orden,i-1)
	end do

end function matrizMinimosCuadrados

function suma(x,n,exponente)
	real(8),intent(in),dimension(:)::x
	integer, intent(in)::exponente,n
	integer::i
	real(8)::suma
	suma=0.
	do i=1,n
		suma=suma+x(i)**exponente
	end do
end function suma

function suma2(x,y,n,exponente)
	real(8),intent(in),dimension(:)::x,y
	integer, intent(in)::exponente,n
	integer::i
	real(8)::suma2
	suma2=0.
	do i=1,n
		suma2=suma2+y(i)*x(i)**exponente
	end do
end function suma2

subroutine cholesky(A,B,n,X)
	real(8),intent(in),dimension(:,:)::A
	real(8),intent(in),dimension(:)::B
	real(8),intent(inout),dimension(:)::X
	integer,intent(in)::n
	real(8),dimension(1:n,1:n)::L
	real(8),dimension(1:n)::Y
	real(8)::s
	integer::i,j,k
	do i = 1, n
        do j = 1, i
            s = A(i,j)
            do k = 1, j-1
                s = s - L(i,k) * L(j,k)
            end do
            if (i == j) then
                L(i,j) = sqrt(s)
            else
                L(i,j) = s / L(j,j)
            end if
        end do
    end do

    ! Resolver Ly = B mediante sustitución hacia adelante
    do i = 1, n
        s = B(i)
        do j = 1, i-1
            s = s - L(i,j) * Y(j)
        end do
        Y(i) = s / L(i,i)
    end do

    ! Resolver L^T X = Y mediante sustitución hacia atrás
    do i = n, 1, -1
        s = Y(i)
        do j = i+1, n
            s = s - L(j,i) * X(j)
        end do
        X(i) = s / L(i,i)
    end do
end subroutine cholesky

end program
