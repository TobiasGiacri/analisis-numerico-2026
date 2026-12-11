program ej1
    use metodosSENL
    implicit none
    real(8) :: a, b, h = 1e-3, tol
    
 !Inciso a ------------------------
     !a = 0
     !b = 3
     !open(2, file = "datos.txt")
     !call GraficaF(a,b,h,2)
     !tol = 1e-4
    ! a = 0.5
     !b = 1
    ! print *, Biseccion(a, b, tol)
    ! a = 1.5
    ! b = 2
     !call GraficaF(a,b,h,2)
    ! print *, Biseccion(a, b, tol)
      !function Fun(x)
          !implicit none
          !real(8) :: Fun, x
         ! real(8), parameter :: e = 2.71828182846
        
          !Fun = 0.5*e**(x/3.0) - sin(x)
     ! end function Fun
! ---------------------------------
! Inciso b ------------------------
    a = 0
    b = 2
    open(2, file = "datos.txt")
    call GraficaF(a,b,h,2)
    close(2)
     !tengo una raiz en [0.5,1] y otra en [1.25,1.75]
    tol = 1e-4
    a = 0.5
    b = 1
	print *, Biseccion(a, b, tol)
    a = 1.25
    b = 1.75
    print *, Biseccion(a, b, tol)
    ! function Fun(x)
    !     implicit none
    !     real(8) :: Fun, x
    !     real(8), parameter :: e = 2.71828182846
        
    !     Fun = e**x - 3 * x
    ! end function Fun
! ---------------------------------
end program ej1
