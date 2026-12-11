PROGRAM SIMPSONTRESOCTAVOS
IMPLICIT NONE   
integer i,n
real(8)  areatotal,xi,xf,h 
real(8), allocatable ::  ptos(:)

xi=0.                                                                   !x inicial
xf=0.0000030                                                            !x final
    
n=7                                                                     !cantidad de puntos (n+1 con n multiplo de tres)
h=(xf-xi)/(n -1)
allocate(ptos(n))
call puntos(h,ptos,n,xi)
areatotal=0

do i=1,n-2,3
   areatotal = areatotal + area(ptos(i) , ptos(i+1),ptos(i+2),ptos(i+3),h)
end do

print*,'La integral vale ',areatotal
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


function area(x1,x2,x3,x4,h)
real(8) x1,x2,x3,area,h,x4

area= (3./8.)* h* (f(x1) + 3* f(x2) + 3*f(x3) + f(x4))

end function


function f(x)
real(8) f,x

f=0.235+101062.588*x+4314990133.99*(x**2)-935161458941254.88*(x**3)+2.813E19*(x**4)                       !! FUNCIÓN

end function


END PROGRAM
