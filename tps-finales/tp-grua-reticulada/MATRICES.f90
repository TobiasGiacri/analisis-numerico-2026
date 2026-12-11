MODULE MATRICES
 IMPLICIT NONE

real(8),parameter:: tol=0.00001 !tolerancia usada en metodos indirectos
integer,parameter:: N=88,max_iter=500 !N/2 cantidad de nodos

CONTAINS

SUBROUTINE Gauss(M,F,TI)
real(8):: M(N,N),F(N), TI(N)
real(8), allocatable, dimension(:,:):: MA
integer:: i,k, fila, orden

orden = SIZE(M,1)

CALL creaMatAmpliada(M,TI,MA)

!triangulacion Gauss
do k=1, orden 

CALL Pivoteo(MA,TI,k,0)

do fila=k+1, orden
  MA(fila,k+1:) = MA(fila,k+1:) - MA(k,k+1:)*MA(fila,k) / MA(k,k) 
  MA(fila,k) = 0.0
 enddo
enddo
 
!sustitucion regresiva
F(orden) = MA(orden,orden+1)/MA(orden,orden)
do i=(orden-1),1,-1
  F(i) = MA(i,orden+1) 
 do k=i+1,orden
  F(i)= F(i) - MA(i,k)*F(k)
 enddo
  F(i) =  F(i)/MA(i,i)
enddo
 
 DEALLOCATE(MA)
 
END SUBROUTINE Gauss

SUBROUTINE JordanGauss(M,F,TI)
real(8):: M(:,:), F(:), TI(:)
real(8), allocatable, dimension(:,:) :: MA
integer:: i,k, fila, orden

orden = SIZE(M,1)

CALL creaMatAmpliada(M,TI,MA)

!triangulacion JordanGauss
do k=1, orden

CALL Pivoteo(MA,TI,k,0)

 MA(k,k+1:) = MA(k,k+1:) / MA(k,k)
 MA(k,k) = 1.0
 
 do fila=1, k-1
   MA(fila,k+1:) = MA(fila,k+1:) - MA(k,k+1:)*MA(fila,k) 
   MA(fila,k) = 0.0
 enddo
 
 do fila=k+1, orden
   MA(fila,k+1:) = MA(fila,k+1:) - MA(k,k+1:)*MA(fila,k)  
   MA(fila,k) = 0.0
 enddo 
enddo

!calculo los valores de x
do i=1,orden
  F(i) = MA(i,orden+1) 
enddo

DEALLOCATE(MA)

END SUBROUTINE JordanGauss

SUBROUTINE CreaMatAmpliada(M,TI,MA)
real(8):: M(N,N), TI(N)
real(8),allocatable:: MA(:,:)
integer:: col,fila

col = SIZE(M,dim=2)
fila = SIZE(M,dim=1)

ALLOCATE(MA(fila,col+1))

MA(:,:col) = M
MA(:,col+1) = TI

END SUBROUTINE CreaMatAmpliada

SUBROUTINE ImprimeF(F)
real(8), dimension(N):: F
integer:: i

do i=1, size(F,1)
 write(*,'(A,I2,A3,F20.10,A)') "F",i," = ",F(i)," N" 
enddo

END SUBROUTINE ImprimeF

SUBROUTINE RellenaMat(M,TI)
real(8),dimension(:,:),intent(inout):: M
real(8),dimension(:):: TI
integer:: i

open(unit=2, file="datosmat.txt",status="old")

do i = 1, size(M,1)
  read(2, *) M(i,:),TI(i)
enddo

close(2)
END SUBROUTINE RellenaMat

SUBROUTINE Pivoteo(M,TI,k,flag)
real(8), dimension(:,:),intent(inout):: M
real(8), dimension(:),intent(inout):: TI
real(8), allocatable:: aux(:),aux2
real(8):: maxPivote
integer:: k,i, maxFila, flag

  maxPivote = abs(M(k,k))
  maxFila = k

!Encuentra el elemento pivote
do i = k+1 , size(M,1)
  if (abs(M(i,k)) > maxPivote) then
     maxPivote = abs(M(i,k))
     maxFila = i
   endif
enddo

!Intercambia filas si es necesario 
if(maxFila /= k)then
 allocate(aux(size(M,2)))
  aux = M(k,:)
  M(k,:) = M(maxFila,:)
  M(maxFila,:) = aux
  if(flag == 1)then !si estoy pivoteando sin matriz ampliada debo acomodar el vector de terminos ind tambien
   aux2 = TI(k)
   TI(k) = TI(maxFila)
   TI(maxFila)= aux2
  endif
 deallocate(aux)
endif   

END SUBROUTINE Pivoteo

SUBROUTINE Jacobi(M,F,TI)
real(8):: M(N,N), F(N), TI(N), S
real(8), allocatable:: F_ant(:)
real(8)::error
integer:: i, j, iter, orden


orden=size(M,1)
allocate(F_ant(size(F)))


F=0.0
iter=0
error=2*tol

do while ((error>tol).AND.(iter<max_iter))
 iter=iter+1
 F_ant=F
 do i=1,n
  S=0
  do j=1,i-1
   S=S+(M(i,j)*F_ant(j))
  enddo  
  do j=i+1,n
   S=S+(M(i,j)*F_ant(j))
  enddo   
  F(i)=(TI(i)-S)/M(i,i)
 enddo
  iter = iter+1 
  error = maxval(abs(MATMUL(M,F)-TI))
  F_ant = F
enddo
deallocate(F_ant)

write(*,*) "Cantidad de iteraciones: ",iter
write(*,*) "Error: ",error

END SUBROUTINE Jacobi

SUBROUTINE GaussSeidel(M,F,TI)
real(8):: M(N,N), F(N), TI(N)
real(8)::error, S
integer:: i, j, iter, orden

orden=size(M,1)
F = 100
error = tol
iter = 0

do while((iter < max_iter) .AND. (error >= tol))
 do i=1,orden
   S=0
   do j=1,i-1
     S=S+(M(i,j)*F(j))
   end do 
   do j=i+1,n
     S=S+(M(i,j)*F(j))
   end do 
   F(i)=(TI(i)-S)/M(i,i)
  end do
  iter = iter+1 
  error = maxval(abs((MATMUL(M,F)-TI)))
enddo

write(*,*) "Cantidad de iteraciones: ",iter
write(*,*) "Error: ",error

END SUBROUTINE GaussSeidel

FUNCTION DiagonalDominante(M)
real(8):: M(:,:)
integer:: i,DiagonalDominante

DiagonalDominante = 1
i=1

do while(DiagonalDominante == 1)
 if(sum(abs(M(i,:)))-abs(M(i,i)) > abs(M(i,i))) then
  DiagonalDominante = 0
 endif 
 i = i+1
enddo

END FUNCTION

SUBROUTINE Crout(M,F,TI)
real(8), dimension(:,:), intent(in) :: M
real(8), dimension(:), intent(in) :: TI
real(8), dimension(:),intent(inout):: F
real(8), allocatable:: c(:)
real(8), allocatable:: mat(:,:)
integer:: i, k, fila, col, orden

orden = size(M,1)
allocate(mat(orden,orden))
mat = M

mat(1,2:) = mat(1,2:)/mat(1,1)

do i=2, orden
! Calcula la columna i
 do fila=i, orden
  do k=1,i-1
   mat(fila,i) = mat(fila,i) - mat(fila,k)*mat(k,i)
  enddo
 enddo
! Calcula fila i
 do col=i+1, orden
  do k=1,i-1
   mat(i, col) = mat(i,col) - mat(i,k)*mat(k,col)
  enddo
  mat(i,col) = mat(i,col) / mat(i,i) 
 enddo
enddo 

!susticion progresiva para valores de c (nos quedo LUx=b -> Lc=b con c=Ux)
allocate(c(orden))
 c(1) = TI(1) / mat(1,1)
do i=2, orden
 c(i) = TI(i)
 do k=1, i-1
 c(i) = c(i) - mat(i,k)*c(k)
 enddo
 c(i) = c(i) / mat(i,i)
enddo

!sustituci0n regresiva para x resolviendo Ux=c
F(orden) = c(orden)
do i=(orden-1), 1, -1
 F(i) = c(i)
 do k = i+1,orden
 F(i) = F(i) - mat(i,k)*F(k)
 enddo
enddo

deallocate(c)


END SUBROUTINE Crout

SUBROUTINE Doolittle(M,F,TI)
real(8):: M(N,N),TI(N),F(N)
real(8), allocatable:: c(:)
real(8), allocatable:: mat(:,:)
integer:: i, k, fila, col, orden

orden = size(M,1)
allocate(mat(orden,orden))

mat = M

mat(2:,1) = mat(2:,1)/mat(1,1)
do i=2,orden

 do col=i, orden
  do k=1, i-1
   mat(i,col) = mat(i,col) - mat(k,col)*mat(i,k)
  enddo
 enddo
 
 do fila=i+1, orden
  do k=1, i-1
   mat(fila,i) = mat(fila,i) - mat(fila,k)*mat(k,i)
  enddo
   mat(fila,i) = mat(fila,i) / mat(i,i)
 enddo
enddo

allocate(c(orden))

!susticion progresiva para valores de c (nos quedo LUx=b -> Lc=b con c=Ux)
c(1) = TI(1) 
do i=2,orden
 c(i) = TI(i)
 do k=1, i-1
  c(i) = c(i) - mat(i,k)*c(k)
 enddo
enddo

!sustitucion regresiva x resolviendo Ux=c
F(orden) = c(orden)/mat(orden,orden)
do i=orden-1, 1,-1
 F(i) = c(i)
 do k=i+1,orden
  F(i) = F(i) - mat(i,k)*F(k)
 enddo
 F(i) = F(i) / mat(i,i)
enddo
deallocate(c)


END SUBROUTINE Doolittle

END MODULE MATRICES
