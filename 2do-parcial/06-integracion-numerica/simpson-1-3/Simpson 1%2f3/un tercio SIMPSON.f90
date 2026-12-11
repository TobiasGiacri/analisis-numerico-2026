!  SIMPSONUNTERCIO.f90 
!
!  FUNCTIONS:
!   SIMPSONUNTERCIO      - Entry point of console application.
!

!****************************************************************************
!
!  PROGRAM: SIMPSONUNTERCIO
!
!  PURPOSE:  Entry point for the console application.
!
!****************************************************************************

    program SIMPSONUNTERCIO

    implicit none

    ! Variables   
    
 integer i,n
     real(8)  areatotal,xi,xf,h 
     real(8), allocatable ::  ptos(:)
   ! Body of SIMPSONUNTERCIO
    

   xi= -1   ! aca completa con el x inicial y el final  ================COMPLETAR VOS================
   xf= 1                                                !================COMPLETAR VOS================
  
    
   print*, ' ingrese la cantidad de puntos (debe ser impar) ' !CANIDAD DE INTERVALOS +1 --- CANT INTERV tiene q ser par, puntos impar
   read*, n
   h= (xf-xi)/ (n -1)
   print*, ' el paso h es ', h
   allocate( ptos(n))


   call puntos(h,ptos,n,xi)



   areatotal=0
   do i=1,n-2,2
   areatotal = areatotal + area(ptos(i) , ptos(i+1),ptos(i+2),h)
   end do


   print*,' la integral vale ' , areatotal
   read*


    contains 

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


    f = (1.0d0 / sqrt(2.0d0 * 3.141592653589793d0)) * exp(-0.5d0 * x**2)    !!!!!!!!!!!!!!!!!!!!!ACA VA LA FUNCION


    end function

    end program SIMPSONUNTERCIO

