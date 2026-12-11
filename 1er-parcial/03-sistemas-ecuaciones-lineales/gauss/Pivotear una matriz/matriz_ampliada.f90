Program Matrizampliada

REAL(8), ALLOCATABLE, DIMENSION(:,:) :: A
REAL(8), ALLOCATABLE, DIMENSION(:) ::  B
integer N, i, j

!Cuerpo
	write(*,*) 'Ingrese dimension de la matriz .'
	read(*,*) N
	ALLOCATE (A(N,N),B(N))
    write(*,*) 'Ingrese la matriz por filas.'
    do i=1, N
        do j=1, N
            read(*,*) A(i,j)
        end do
			read*,B(i)
    end do
call pivoteo (A,B,N)
open(unit=2, file='MatrizAMP1.txt', status='replace')
write(2,'(I3)') N
do i=1, N
    do j=1, N
        write(2,'(F9.4)', advance='no') A(i,j)
    end do
    write(2,'(F9.4)', advance='no') B(i)
    write(2,*)
end do
close(2)

contains
SUBROUTINE Pivoteo(A, B, N)

!Variables
REAL(8), Intent (inout), DIMENSION(N,N) :: A
REAL(8), DIMENSION(N) :: B, aux
REAL(8) pivote, auxB
INTEGER N, i, k, filap
    Do k=1,N
    pivote = A(k,k)
    filap = k
    !parcial por filas
    DO i=k, N				                          
        IF (abs(A(i,k)) >= abs(pivote)) THEN
            pivote = A(i,k)
            filap = i
        END IF
	end do
	!parcial por columnas
	DO i=k, N
        IF (abs(A(k,i)) >= abs(pivote)) THEN
            pivote = A(k,i)
            filap = i
        END IF
	end do

    aux(:) = A(k,:)
    auxB = B(k)
    A(k,:) = A(filap,:)
    B(k) = B(filap)
    A(filap,:) = aux(:)
    B(filap) = auxB
end do
END SUBROUTINE Pivoteo

   
  ENd
