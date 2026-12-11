module metodosSENL
contains
! Especificas de ejercicio
    function Fun(x)
        implicit none
        real(8) :: Fun, x
        real(8), parameter :: e = 2.71828182846
        
        Fun = e**x - 3 * x
    end function Fun

    function DFun(x)
        implicit none
        real(8) :: DFun, x
		real(8), parameter :: e = 2.71828182846
		
        DFun = e**x-3
    end function DFun

    function GFun(x)
        implicit none
        real(8) :: GFun
        real(8) :: x

        GFun = acos(-1.0 / cosh(x))
    end function
! Especificas de ejercicio
    subroutine GraficaF(a, b, h, file)
        implicit none
        real(8),intent(in) :: a, b, h
        integer, intent(in) :: file
        real(8) :: x

        x = a-h
        do while (x < b)
            x  = x + h
            write(file, *) x, Fun(x)
        end do
        call system("gnuplot -persist senl.p")
    end subroutine GraficaF

    function Biseccion(a, b, tol)
        implicit none
        real(8) :: Biseccion
        real(8) :: a, b, tol, m
        
        ! integer :: n, i
        ! Calcula la cantidad máxima de iteraciones
        ! n = ceiling((log(abs(b-a)/ tol))/log( 2.0 ))
        ! Inicializa el contador de iteraciones
        ! i=0

        ! Calcula el punto medio del sub-intervalo
        m = (a+b)/2.0
        do while (abs(Fun(m)) >= tol)
            ! Determina el sub-intervalo que contiene a la raíz
            if (Fun(a)*Fun(m) < 0 ) then
                b = m
            else
                a = m
            end if
            m = (a+b)/2.0
        end do
        Biseccion = m
    end function Biseccion

    function PuntoFijo(xi, maxIter, tol)
        implicit none
        real(8) :: PuntoFijo(2)
        real(8) :: xi, tol, x, error
        integer :: maxIter, i
        
        x = xi
        error = 2 * tol
        i = 0
        do while ((error >= tol) .AND. (i <= maxIter))
            x = GFun(x)
            error = abs(Fun(x))
            i = i + 1
        end do
        PuntoFijo = [x, dble(i)]
    end function PuntoFijo

    function MaxDeriv(a, b, h)
        implicit none
        real(8) :: MaxDeriv
        real(8) :: a, b, h, max, x

        max = 0
        x = a-h
        do while (x < b)
            x = x + h
            if (abs(DFun(x))>abs(max)) then
                max = DFun(x)
            end if
        end do
        MaxDeriv = max
    end function

    function PuntoFijoSistematico(xi, a, b, h, maxIter, tol)
        implicit none
        real(8) :: PuntoFijoSistematico(2)
        real(8) :: a, b, h, tol, xi, x, error, lambda
        integer :: maxIter, i
        
        x = xi
        error = 2 * tol
        i  = 0
        lambda = 1/MaxDeriv(a, b, h)
        do while ((error >= tol) .AND. (i <= maxIter))
            x = x - lambda*Fun(x)
            error = abs(Fun(x))
            i = i + 1
        end do
        PuntoFijoSistematico = [x, dble(i)]
    end function PuntoFijoSistematico

    function Newton(xi, maxIter, tol)
        implicit none
        real(8) :: Newton(2)
        real(8) :: xi, x, tol, error
        integer :: maxIter, i
        
        x = xi
        error = 2*tol
        i = 0
        do while ((error >= tol) .AND. (i <= maxIter))
            x = x - Fun(x)/DFun(x)
            error = abs(Fun(x))
            i = i + 1
        end do
        Newton = [x, dble(i)]
    end function Newton
end module metodosSENL
