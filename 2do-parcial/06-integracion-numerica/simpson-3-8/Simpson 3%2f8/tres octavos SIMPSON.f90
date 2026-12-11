!  SIMPSONTRESOCTAVOS.f90 
!
!  FUNCTIONS:
!   SIMPSONTRESOCTAVOS      - Entry point of console application.
!

!****************************************************************************
!
!  PROGRAM: SIMPSONTRESOCTAVOS
!
!  PURPOSE:  Entry point for the console application.
!
!****************************************************************************

    program SIMPSONTRESOCTAVOS

    implicit none

    ! Variables


    
    integer i,n
     real(8)  areatotal,xi,xf,h 
     real(8), allocatable ::  ptos(:)
   ! Body of SIMPSONTRESOCTAVOS
    

   xi= 1    ! aca completa con el x inicial y el final
   xf= 3
  
    
   print*, ' ingrese la cantidad de puntos (n+1 con n multiplo de tres) '
   read*, n
   h= (xf-xi)/ (n -1)
   allocate( ptos(n))

 
    
   call puntos(h,ptos,n,xi)



   areatotal=0
   do i=1,n-2,3
   areatotal = areatotal + area(ptos(i) , ptos(i+1),ptos(i+2),ptos(i+3),h)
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

    function area(x1,x2,x3,x4,h)
    real(8) x1,x2,x3,area,h,x4
    area= (3./8.)* h* (f(x1) + 3* f(x2) + 3*f(x3) + f(x4))
    end function


    function f(x)
    real(8) f,x



    f= 2.0*x+sin(700.0*x)          !!!!!!ACA VA LA FUNCION

    end function

    end program SIMPSONTRESOCTAVOS

