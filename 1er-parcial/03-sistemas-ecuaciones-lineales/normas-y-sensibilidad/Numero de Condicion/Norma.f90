MODULE Norma



IMPLICIT NONE


CONTAINS

function NormaM(x,n)
   real(8) NormaM
   real(8) x(n)
   integer n,i
   
   do i=1,n
     x(i)=abs(x(i))
   end do
   NormaM= MAXVAL(x)
end function

function NormaE(x,n)
   real(8) NormaE
   real(8) x(n)
   integer n,i
   
   do i=1,n
     x(i)=(x(i))**2
   end do
   NormaE=sqrt(SUM(x))
end function

function NormaMatM(matriz,n,m)
   real(8) NormaMatM
   real(8) matriz(n,m),Sumas(n)
   integer n,m,i
   
   do i=1,n
     Sumas(i)=SUM(matriz(i,:))
   end do
   NormaMatM=MAXVAL(Sumas)
end function

function NormaMatL(matriz,n,m)
   real(8) NormaMatL
   real(8) matriz(n,m),Sumas(m)
   integer n,m,j
   
   do j=1,m
     Sumas(j)=SUM(matriz(:,j))
   end do
   NormaMatL=(MAXVAL(Sumas))
end function

function NormaMatFrobenius(matriz,n,m)
   real(8) NormaMatFrobenius
   real(8) matriz(n,m),suma
   integer n,m,i,j
   
   suma=0
   do i=1,n
     do j=1,m
       suma=suma+(abs(matriz(i,j)))**2
      end do
   end do
    NormaMatFrobenius=sqrt(suma)
end function
       
   

   
   

END MODULE

