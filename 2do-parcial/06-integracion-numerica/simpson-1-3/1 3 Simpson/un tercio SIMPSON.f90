PROGRAM SIMPSONUNTERCIO
IMPLICIT NONE
INTEGER i,n
real(8)  areatotal,xi,xf,h 
real(8), allocatable ::  ptos(:)
   
xi=0.                                                                   !x inicial
xf=0.0000030                                                            !x final
    
print*, 'Cantidad de puntos (debe ser impar): '
read*, n
h= (xf-xi)/ (n -1)
allocate( ptos(n))

call puntos(h,ptos,n,xi)

areatotal=0
do i=1,n-2,2
   areatotal = areatotal + area(ptos(i) , ptos(i+1),ptos(i+2),h)
end do

Print*,'Integral aproximada por 1/3 de Simpson: ' , areatotal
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

f=0.235+101062.588*x+4314990133.99*(x**2)-935161458941254.88*(x**3)+2.813E19*(x**4)              !! FUNCIÓN
end function


END PROGRAM
