PROGRAM SIMPSONUNTERCIO
IMPLICIT NONE
INTEGER i,n
real(8)  areatotal,xi,xf,h 
real(8), allocatable ::  ptos(:)
   
xi=1.                                                                   !x inicial
xf=2.                                                                  !x final
    
print*, ' ingrese la cantidad de puntos (debe ser impar) '
read*, n
h= (xf-xi)/ (n -1)
allocate( ptos(n))

call puntos(h,ptos,n,xi)

areatotal=0
do i=1,n-2,2
   areatotal = areatotal + area(ptos(i) , ptos(i+1),ptos(i+2),h)
end do

Print*,'la integral vale ' , areatotal
read*



CONTAINS 

subroutine puntos(h,M,n,xi)
integer n
real(8) h,M(n),x,xi

x=xi
do i=1,n
   M(i)= x
   x=x+h
end do

end subroutine


function area(x1,x2,x3,h)
real(8) x1,x2,x3,area,h

area= (1./3.)* h* (f(x1) + 4* f(x2) + f(x3))

end function


function f(x)
real(8) f,x

f=(log(1+x)/x)
!f=0.296+0.00546*x+0.00034*(x**2)                                        !ACA VA LA FUNCION

end function


END PROGRAM
