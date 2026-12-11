program invertir

 implicit none
  real(8), allocatable :: A(:,:), B(:,:), A2(:,:)!A es la matriz con terminos de la ecuacion y A2 la ampliada
  integer n, i,j
 
 write(*,*) 'ingrese la cantidad de incognitas'
 read(*,*) n
 
 allocate(A(n,n), B(n,n), A2(n,2*n))
 
 do i=1, n
   do j=1, n
     write(*,*) 'ingrese el elemento fila ',i,'columna ',j
     read(*,*) A(i,j)
   end do
 end do
 
 call MatrizId(B,n)
 call ImprimeMatriz(B,n,n)
 
 A2(:, 1:n) = A
 A2(:, n+1:2*n) = B

 call ImprimeMatriz(A2,n,2*n)
 call GaussJordan(A2, n)
 
 deallocate (A, B, A2)
 
 contains
 
 subroutine ImprimeMatriz(mat, n, m)
   integer i,j,n,m
   real(8), dimension (n,m):: mat
   
   print *, 'imprime matriz'
   do i=1, n
     do j=1, m
     !print *, i, j
      write(*,'(F10.4, x)', advance='no') mat(i,j)
     end do
     write(*,*) ' '
   end do
  
  end subroutine
 
 subroutine MatrizId(B,n)
 
 integer n, i, j
 real(8) :: B(n,n)
 
 
  do i=1, n
   do j=1, n
     if (j==i) then
       B(i,j)=1
     else 
       B(i,j)=0
     end if
   end do
  end do
 
 end subroutine
 
 SUBROUTINE GaussJordan(Amp,n)
  real(8) Amp(n,2*n)
  integer n,i,j
  
  do i=1, n
    !dicvide a todos los eementos de la fila i-esima por el de la diagonal de esa fila
    Amp(i,:)=Amp(i,:)/Amp(i,i)
    !hace cero a todos los elementos de debajo del pivote
    do j=i+1,n
     Amp(j,:) = Amp(j,:)- Amp(i,:)*Amp(j,i)
    end do
    !hace cero a todos los elementos por encima del pivote
    do j=1, i-1
     Amp(j,:) = Amp(j,:)- Amp(i,:)*Amp(j,i)
    end do

  end do
  
  call ImprimeMatriz (A2,n,2*n)
 
 END SUBROUTINE
 
end program
