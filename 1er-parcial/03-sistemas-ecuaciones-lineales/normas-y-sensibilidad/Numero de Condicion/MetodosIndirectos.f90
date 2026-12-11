MODULE MetodosIndirectos

USE MetodosDirectos
USE Norma

IMPLICIT NONE

CONTAINS

subroutine SolucionesMetodosInd(x,n)
  real(8) x(n)
  integer n,i
  
  write(*,*)
  do i=1,n
    write(*,*) x(i)
  end do
end subroutine
  
  
subroutine EDD(matriz,n,m)
 real(8) matriz(n,m)
 real(8) pivote,aux(m)
 integer n,m,fila,i,j
 
do j=1,m
   fila=j
   pivote=matriz(j,j)
   do i=1,j-1
    if(matriz(i,j)>pivote) then
      pivote=matriz(i,j)
      fila=i
    end if
   end do
   do i=j+1,n
    if(matriz(i,j)>pivote) then
      pivote=matriz(i,j)
      fila=i
    end if
   end do
   aux=matriz(j,:m)
   matriz(j,:m)=matriz(fila,:m)
   matriz(fila,:n)=aux
 end do
 
end subroutine EDD
 

subroutine NroCondicion(matriz,n)
  real(8) matriz(n,n),matrizinversa(n,n),nro
  integer n
  
  call Inversa(matriz,n,matrizinversa)
  nro=(NormaMatM(matriz,n,n)*NormaMatM(matrizinversa,n,n))
  write(*,*)
  write(*,'(A35,F17.7)') 'Numero de condicion de la matriz: ', nro
end subroutine NroCondicion

subroutine Verifica(matriz,matrizinversa,n)
  real(8) matriz(n,n),matrizinversa(n,n)
  integer n
  
  if(NormaMatM(MATMUL(matriz,matrizinversa),n,n)==1) then
     write(*,*) 
     write(*,*) 'La matriz inversa es la correcta'
  else
     write(*,*)
     write(*,*) 'La matriz inversa no es la correcta'
  end if
end subroutine Verifica

subroutine Jacobi(matriz,termind,x,tol,maxiter,k,n)
  real(8) tol
  real(8) matriz(n,n),termind(n,k),x(n),xant(n),error
  integer k,n,i,j,maxiter,iter
  
  error=tol*2
  iter=0
  do while((iter<maxiter).AND.(tol<=error))
    xant=x
    do i=1,n
      x(i)=termind(i,1)
      do j=1,i-1
        x(i)=x(i)-matriz(i,j)*xant(j)
      end do
      do j=i+1,n
        x(i)=x(i)-matriz(i,j)*xant(j)
      end do
    x(i)=x(i)/matriz(i,i)
   end do
   iter=iter+1
   error=NormaM(xant-x,n)
 end do
 maxiter=iter
 write(*,*)
 write(*,*)'Soluciones Jacobi'
 write(*,*)
 call SolucionesMetodosInd(x,n)
 write(*,*)
 write(*,*)'Cantidad de iteraciones Jacobi'
 write(*,*) maxiter
end subroutine Jacobi
   
subroutine GaussSeidel(matriz,termind,x,tol,maxiter,k,n)
  real(8) tol
  real(8) matriz(n,n),termind(n,k),x(n),r,error,xant(n)
  integer k,n,i,j,maxiter,iter
  
  error=2*tol
  r=error
  iter=0
  do while((iter<maxiter).AND.(tol<=error).AND.(tol<=r))
    xant=x
    do i=1,n
      x(i)=termind(i,1)
      do j=1,i-1
        x(i)=x(i)-matriz(i,j)*x(j)
      end do
      do j=i+1,n
        x(i)=x(i)-matriz(i,j)*xant(j)
      end do
    x(i)=x(i)/matriz(i,i)
   end do
   iter=iter+1
   r=NormaM((MATMUL(matriz,x)-termind(:,1)),n)
   !error=NormaM(x-xant,n)/NormaM(x,n)
   error=NormaM(x-xant,n)
 end do
 maxiter=iter
 write(*,*)
 write(*,*) 'Soluciones Gauss-Seidel'
 write(*,*)
 call SolucionesMetodosInd(x,n)
 write(*,*)
 write(*,*)'Cantidad de iteraciones Gauss-Seidel'
 write(*,*) maxiter
end subroutine GaussSeidel


    


END MODULE
