MODULE MetodosDirectos
IMPLICIT NONE

CONTAINS

subroutine ingresarmatriz(A,n,m)
    real(8) A(n,m)
    integer n,i,m
    do i=1,n
        read(2,*) A(i,:m)
    end do
end subroutine ingresarmatriz

subroutine muestramatriz(A,n,m)
    real(8) A(n,m)
    integer n,i,j,m
    write(*,*)
    do i=1,n
      do j=1,m
       write(*,'(F13.5)',ADVANCE='NO') A(i,j)
      end do
       write(*,*)
     end do
   end subroutine muestramatriz

subroutine muestramatrizinversa(A,n)
    real(8) A(n,n)
    integer n,i,j,k
    k=2*n
    write(*,*)
    write(*,*)'Matriz inversa'
    write(*,*)
    do i=1,n
      do j=1,n
        write(*,'(F15.9)',ADVANCE='NO') A(i,j)
      end do
        write(*,*)
    end do
end subroutine muestramatrizinversa
  
 subroutine SolucionGauss(matamp,n,k)
   real(8) matamp(n,n+k),x(n),aux
   integer n,k,i,j
 
   x(n)=matamp(n,n+1)/matamp(n,n)
   aux=0
   do i=n-1,1,-1
     do j=i+1,n,1
        aux=aux+(matamp(i,j)*x(j))
     end do
     x(i)=(matamp(i,n+1)-aux)/matamp(i,i)
     aux=0
   end do
   
   write(*,*) 'Soluciones Gauss'
   do i=1,n
     write(*,'(F17.7,A1)',ADVANCE='NO') x(i),' '
   end do
end subroutine SolucionGauss

subroutine MatrizAmpliada(matriz,termind,matamp,n,k)
   real(8) matriz(n,n),termind(n,k)
   real(8) matamp(n,n+k)
   integer n,j,i,k
   
   do i=1,n
     do j=1,n
           matamp(i,j)=matriz(i,j)
     end do
     do j=1,k
           matamp(i,n+j)=termind(i,j)
     end do
   end do
end subroutine MatrizAmpliada


subroutine Pivoteo(matamp,n,m,j)
  real(8) matamp(n,m),pivote,aux(m)
  integer n,m,j,fila,i
  
  fila=j
  pivote=matamp(j,j)
  do i=j+1,n
    if(matamp(i,j)>pivote) then
      pivote=matamp(i,j)
      fila=i
    end if
   end do
   aux=matamp(j,:m)
   matamp(j,:m)=matamp(fila,:m)
   matamp(fila,:n)=aux
end subroutine Pivoteo

subroutine CreaMatrizIdentidad(matrizidentidad,n)
  real(8) matrizidentidad(n,n)
  integer n,i
  
  do i=1,n
   matrizidentidad(i,:n)=0.0
   matrizidentidad(i,i)=1.0
  end do

end subroutine CreaMatrizIdentidad

function CreaMatrizInversa(matamp,n)
  real(8) matamp(n,n+n),CreaMatrizInversa(n,n)
  integer n,k,i,j,l
  
  k=2*n
  l=0
  do i=1,n
     do j=n+1,k
        l=l+1
        CreaMatrizInversa(i,l)=matamp(i,j)
     end do
        l=0
  end do

end function

subroutine Inversa(matriz,n,matrizinversa)
  real(8) matriz(n,n),matrizidentidad(n,n),matamp(n,n+n),matrizinversa(n,n)
  integer n
  
  call CreaMatrizIdentidad(matrizidentidad,n)
  write(*,*)
  write(*,*)
  call GaussJordan(matriz,matrizidentidad,matamp,n,n)
  matrizinversa=CreaMatrizInversa(matamp,n)
  call muestramatrizinversa(matrizinversa,n)
  
 

end subroutine Inversa
         
     

  

subroutine Gauss(matriz,termind,n,k)
   real(8) matriz(n,n),termind(n,k)
   real(8) matamp(n,n+k)
   integer n,k,i,fila
   call MatrizAmpliada(matriz,termind,matamp,n,k)
   do i=1,n
     call Pivoteo(matamp,n,n+k,i)
     matamp(i,i:)=matamp(i,i:)/matamp(i,i)
     do fila=i+1,n
        matamp(fila,i+1:)=matamp(fila,i+1:)-matamp(i,i+1:)*matamp(fila,i)
        matamp(fila,i)=0.0
     end do
   end do
   write(*,*)
   write(*,*)'Matriz ampliada'
   call muestramatriz(matamp,n,n+k)
   call SolucionGauss(matamp,n,k)

end subroutine Gauss

subroutine SolucionesGaussJordan(matamp,n,k)
   real(8) matamp(n,n+k)
   integer n,k,i,j
   write(*,*) 'Soluciones GaussJordan'
   do i=1,n
    do j=n+1,n+k
     write(*,'(F17.7,A1)',ADVANCE='NO') matamp(i,j),' '
    end do
   end do
end subroutine SolucionesGaussJordan
   

subroutine GaussJordan(matriz,termind,matamp,n,k)
   real(8) matriz(n,n),termind(n,k)
   real(8) matamp(n,n+k)
   integer n,k,i,fila
   call MatrizAmpliada(matriz,termind,matamp,n,k)
   do i=1,n
     call Pivoteo(matamp,n,n+k,i)
     matamp(i,i:)=matamp(i,i:)/matamp(i,i)
    do fila=1,i-1
      matamp(fila,i+1:)=matamp(fila,i+1:)-matamp(i,i+1:)*matamp(fila,i)
      matamp(fila,i)=0.0
    end do
    do fila=i+1,n
      matamp(fila,i+1:)=matamp(fila,i+1:)-matamp(i,i+1:)*matamp(fila,i)
      matamp(fila,i)=0.0
    end do
   end do
   write(*,*)
   write(*,*) 'Matriz ampliada'
   call muestramatriz(matamp,n,n+k)
   write(*,*)
   write(*,*)
   
end subroutine GaussJordan
 

subroutine MetodoThomas(matriz,n,termind,k)
  real(8) matriz(n,n)
  integer n,i,j,k
  real(8) diagsup(n),diaginf(n),diag(n),termind(n,k)
 
  do i=1,n
    do j=1,n
       if(i.EQ.j)then
         diag(i)=matriz(i,j)
       end if
       if(((i+1).EQ.j).AND.(i<n)) then
         diagsup(i)=matriz(i,j)
       else
         diagsup(n)=0.0
       end if
       if(((i-1).EQ.j).AND.(i>1)) then
         diaginf(i)=matriz(i,j)
       else
         diaginf(1)=0.0
       end if
    end do
  end do
  
  do i=1,n-1
    diagsup(i)=diagsup(i)/diag(i)
    termind(i,:)=termind(i,:)/diag(i)
    diag(i)=1.0
    
    diag(i+1)=diag(i+1)-diaginf(i+1)*diagsup(i)
    termind(i+1,:)=termind(i+1,:)-diaginf(i+1)*termind(i,:)
    diaginf(i+1)=0.0
 end do
 
 termind(n,:)=termind(n,:)/diag(n)
 do i=n-1,1,-1
    termind(i,:)=termind(i,:)-diagsup(i)*termind(i+1,:)/diag(i)
 end do
 
 write(*,*)
 do i=1,n
   write(*,*) termind(i,1)
 end do
 
    
 
end subroutine MetodoThomas
   
END MODULE

