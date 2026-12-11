!  ROMBERG.f90 
!
!  FUNCTIONS:
!   ROMBERG      - Entry point of console application.
!

!****************************************************************************
!
!  PROGRAM: ROMBERG
!
!  PURPOSE:  Entry point for the console application.
!
!****************************************************************************
  ! En el parcial tenes q mencionar el numero de trapecios 2^g
!  g=1 → nivel 0 (1 trapecio)
!  g=2 → nivel 1 (2 trapecios)
! ...
!  g=4 → nivel 3 (8 trapecios) 2^3
!  
! Probablemente te pidan un cantidad X de puntos, ejemplo 9,
! cantidad de trapecios(T) +1 = X
! por ende T = X - 1
! luego g = log2(T)
! resultando g = 3

    program ROMBERG

    implicit none

    ! Variables
    integer g,n,i,j
   real(8) ,allocatable :: T(:) ,T1(:)
    real(8) a,b,suma
    ! Body of ROMBERG

    a= 40      ! aca van los limites de integracion ================COMPLETAR VOS================
    b= 93      !================COMPLETAR VOS================

    
    print*, ' Ingrese hasta que grado del polinomio '
    print*, ' interpolante quiere llegar' ! usa 4 o 5 ================COMPLETAR VOS================
    read*, g
    allocate(T(0:g-1))
    if (g>1) then
    allocate(T1(0:g-2))
    end if
      T(0) = (b-a)*0.5 * (f(a) + f(b))
    do n=1,g-1
      suma=0
      do i = 1,((2**n)-1),2  
       suma = suma + f(a+((((b-a)/(2**n))*i)))
      
      end do
    T(n) = 0.5*(T(n-1)+(((b-a) *suma))/(2**(n-1)))

    end do
       print*, T
       read*

     do j=2,g
        do n=0,g-j

          T1(n) = (((4**(j-1))*T(n+1) )-T(n))/((4**(j-1) - 1))
        end do

        T(0:g-2) = T1
        print*, T
        read*
     end do

    print*, ' La integral vale ' , T(0)
    read* 

    contains


    function f(x)
    real(8) f,x
    f = (97000.d0 * x) / (5.d0 * x**2 + 570000.d0) !================COMPLETAR VOS================

    end function

    end program ROMBERG

