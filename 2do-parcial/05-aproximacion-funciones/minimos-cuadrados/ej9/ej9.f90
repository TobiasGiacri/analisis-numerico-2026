program ej9
implicit none
	real(8),dimension(1:17)::x,y
	integer, parameter :: grado=2
	real(8), dimension(1:grado,1:grado+1)::aux
	real(8), dimension(1:grado,1:grado)::mat
	real(8), dimension(1:grado)::b,sn
	real(8)::pol
	integer::i,j
	open(1,file='puntos.txt')
	do i=1,17
		READ(1,'(F5.3,X,F4.1)')x(i),y(i)
	end do
	aux=matrizMinimosCuadrados(x,y,17,grado)
	mat=aux(:,1:grado)
	b=aux(:,grado+1)
	call cholesky(mat,b,grado,sn)
	open(2,file='grado1.dat')
	do i=1,17
		pol=0.
		do j=1,grado
			pol=pol+sn(j)*x(i)**(j-1)
		end do
		write(2,'(2F10.4)')x(i),pol
	end do
	close(2)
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
