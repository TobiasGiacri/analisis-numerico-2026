!           Modificaciones
! 1. Modificar Xinicial y Xfinal
! 2. Cantidad de puntis (impar)
! 3. Modificar f(x)

PROGRAM SIMPSONTRESOCTAVOS
IMPLICIT NONE   
integer i,n
real(8)  areatotal,xi,xf,h 
real(8), allocatable ::  ptos(:)
xi=-0.829831                                                              !x inicial
xf=0.829831                                                                  !x inicial
                                                                  !x final
    
n=25                                                                   !cantidad de puntos (n+1 con n multiplo de tres)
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

x=0.3000
do i=1,n
   M(i)= x
   Print*,'M(i) ' , M(i)
   x=x+ 0.0625
end do

end subroutine


function area(x1,x2,x3,x4,h)
real(8) x1,x2,x3,area,h,x4

area= (3./8.)* h* (f(x1) + 3* f(x2) + 3*f(x3) + f(x4))

end function


function f(x)
real(8) f,x

f = 149648.59284549320 - 1924049.2324594799 * x + 10774333.918737657 * (x**2) &
- 34430565.708365954 * (x**3) + 69523878.054842964 * (x**4) &
- 92801819.694493666 * (x**5) + 83060240.309512585 * (x**6) &
- 49307822.309272282 * (x**7) + 18615428.075094819 * (x**8) &
- 4043966.9488580888 * (x**9) + 384625.31723133678 * (x**10)
!0.264+0.00207*x+0.00001*(x**3)                                    !ACA VA LA FUNCION

end function


END PROGRAM
