Program Matrizampliada

REAL(8), ALLOCATABLE, DIMENSION(:,:) :: A
REAL(8), ALLOCATABLE, DIMENSION(:) ::  B
integer N, i, j

!Cuerpo
	! write(*,*) 'Ingrese dimension de la matriz .'
	! read(*,*) N
	! 
    ! write(*,*) 'Ingrese la matriz por filas.'
    ! do i=1, N
    !     do j=1, N
    !         read(*,*) A(i,j)
    !     end do
	! 		read*,B(i)
    ! end do

!DIMENSION DE LA MATRIZ
N =5
ALLOCATE (A(N,N),B(N))

!##MATRIZ A##
A(1,1)=1.00  ;  A(1,2)=2.00  ;  A(1,3)=8.00  ;  A(1,4)=1.00  ;  A(1,5)=2.00  ;
A(2,1)=3.00  ;  A(2,2)=1.00  ;  A(2,3)=0.00  ;  A(2,4)=2.00  ;  A(2,5)=9.00  ;
A(3,1)=2.00  ;  A(3,2)=3.00  ;  A(3,3)=1.00  ;  A(3,4)=7.00  ;  A(3,5)=1.00  ;
A(4,1)=9.00  ;  A(4,2)=0.00  ;  A(4,3)=1.00  ;  A(4,4)=1.00  ;  A(4,5)=3.00  ;
A(5,1)=2.00  ;  A(5,2)=8.00  ;  A(5,3)=2.00  ;  A(5,4)=1.00  ;  A(5,5)=0.00  ;


!##TERMINOS INDEPENDIENTES##
B(1)=8.00
B(2)=6.00
B(3)=4.00
B(4)=7.00
B(5)=3.00

call escribir_matriz(A, B, N, 'MatrizOriginal.txt')
call pivoteo (A,B,N)
call escribir_matriz(A, B, N, 'MatrizAMP.txt')

contains

SUBROUTINE escribir_matriz(A, B, N, filename)
    REAL(8), INTENT(IN), DIMENSION(N, N) :: A
    REAL(8), INTENT(IN), DIMENSION(N) :: B
    INTEGER, INTENT(IN) :: N
    CHARACTER(*), INTENT(IN) :: filename
    INTEGER :: i, j
    OPEN(unit=2, file=filename, status='replace')
    WRITE(2, '(I3)') N
    DO i = 1, N
        DO j = 1, N
            WRITE(2, '(F9.4)', advance='no') A(i, j)
        END DO
        WRITE(2, '(F9.4)', advance='no') B(i)
        WRITE(2, *)
    END DO
    CLOSE(2)
END SUBROUTINE escribir_matriz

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
