program main
    use ENL
    implicit none

    call ej3()
    
    !call plot("cos(x)*cosh(x)+1", "[4:5]")
!    a = -0.3
!    b = -0.1
!    tol = 1e-5
!    res = biseccion(a, b, func, tol)
!    write(*, *) "El resultado de biseccion es: ", res
!    
!    x0 = -0.99
!    tol = 1e-5
!    res = puntoFijo(x0, func, g, tol, 200)
!    write(*, *) "El resultado de punto fijo es: ", res
!
!    a = -0.3
!    b = -0.1
!    x0 = -0.99
!    tol = 1e-5
!    !El lambda a elegir depende del intervalo a buscar raiz.
!    res = puntoFijoSistematico(x0, func, a, b, dfunc, tol, 200)
!    write(*, *) "El resultado de punto fijo sistematico es: ", res
!
!    x0 = -0.3
!    tol = 1e-5
!    res = newton(x0, func, dfunc, tol, 200)
!    write(*, *) "El resultado de newton es: ", res
!
!    !call plot("((x+1)/(x-1))-sin(3*x)", "f(x)", "[-5:5]")
!    !call plot("asin((x+1.)/(x-1.))/3.", "g(x)", "[-5:5]")
!    call plot("-2./(x-1)**2-3.*cos(3*x)", "Df(x)", "[-0.3:-0.1]")
!

    contains

    subroutine ej3()
        real(8) tol, res, x0, a ,b
        
        call plot("(x+1)/(x-1)-sin(3*x)", "f(x)", "[0:2]")
        x0 = -0.99
        tol = 1e-5
        res = puntoFijo(x0, func3, g3, tol, 200)
        write(*, *) "El resultado de punto fijo es: ", res

        a = -0.3
        b = -0.1
        x0 = -0.99
        tol = 1e-5
        res = puntoFijoSistematico(x0, func3, a, b, dfunc3, tol, 200)
        write(*, *) "El resultado de punto fijo sistematico es: ", res
        end subroutine ej3

    function func3(x)
        real(8), intent(in) :: x
        real(8) func3

        func3 = ((x+1)/(x-1)) - sin(3*x)
    end function func3

    function dfunc3(x)
        real(8), intent(in) :: x
        real(8) dfunc3

        dfunc3 = -2./(x-1)**2 - 3. *cos(3*x)
    end function dfunc3

    function g3(x)
        real(8), intent(in) :: x
        real(8) g3

        g3 = asin((x+1.)/(x-1.))/3.
    end function g3

    subroutine ej2c()
        real(8) tol, res, x0
        
        call plot("(x**4)+(x**3)-(4*x**2)-3*x+3", "f(x)", "[0:2]")
        x0 = 1.
        tol = 0.5e-5
        res = newton(x0, func2C, dfunc2C, tol, 100000)
        write(*, *) "El resultado de newton es: ", res
    end subroutine ej2c

    function func2c(x)
        real(8), intent(in) :: x
        real(8) func2c

        func2c = (x**4)+(x**3)-(4*x**2)-3*x+3
    end function func2c

    function dfunc2c(x)
        real(8), intent(in) :: x
        real(8) dfunc2c

        dfunc2c = (4*x**3)+(3*x**2)-(8*x)-3
    end function dfunc2c

    subroutine ej2b()
        real(8) tol, res, x0
        
        call plot("atan(x)-1", "f(x)")
        x0 = 0.5
        tol = 0.5e-5
        res = newton(x0, func2b, dfunc2b, tol, 100000)
        write(*, *) "El resultado de newton es: ", res
    end subroutine ej2b

    function func2b(x)
        real(8), intent(in) :: x
        real(8) func2b

        func2b = atan(x) -1
    end function func2b

    function dfunc2b(x)
        real(8), intent(in) :: x
        real(8) dfunc2b

        dfunc2b = 1/(1+x**2)
    end function dfunc2b

    subroutine ej2a()
        real(8) tol, res, x0
        
        call plot("x*exp(x)-1", "f(x)", "[0.5:3]")
        x0 = 0.5
        tol = 0.5e-5
        res = newton(x0, func2a, dfunc2a, tol, 100000)
        write(*, *) "El resultado de newton es: ", res
    end subroutine ej2a

    function func2a(x)
        real(8), intent(in) :: x
        real(8) func2a

        func2a = x*exp(x)-1
    end function func2a

    function dfunc2a(x)
        real(8), intent(in) :: x
        real(8) dfunc2a

        dfunc2a = exp(x) + x**2 *exp(x)
    end function dfunc2a

    subroutine ej1b()
        real(8) a, b, tol, res
        
        tol = 1e-3
        call plot("exp(x)-3*x", "f(x)", "[0.5:1.7]")
        a = 0.8
        b = 1.
        res = biseccion(a, b, func1b, tol)
        write(*, *) "El resultado de biseccion es: ", res

        a = 1.2
        b = 1.4
        res = biseccion(a, b, func1b, tol)
        write(*, *) "El resultado de biseccion es: ", res
    end subroutine ej1b

    function func1b(x)
        real(8), intent(in) :: x
        real(8) func1b

        func1b = exp(x)-3*x
    end function func1b

    subroutine ej1a()
        real(8) a, b, tol, res
        
        tol = 1e-8
        call plot("0.5*exp(x/3)-sin(x)", "f(x)", "[0:3]")
        a = 0.
        b = 1.
        res = biseccion(a, b, func1a, tol)
        write(*, *) "El resultado de biseccion es: ", res

        a = 1.5
        b = 2.
        res = biseccion(a, b, func1a, tol)
        write(*, *) "El resultado de biseccion es: ", res
    end subroutine ej1a

    function func1a(x)
        real(8), intent(in) :: x
        real(8) func1a

        func1a = 0.5*exp(x/3)-sin(x)
    end function func1a

    function dfunc(x)
        real(8), intent(in) :: x
        real(8) dfunc

        dfunc = -2./(x-1)**2 - 3. *cos(3*x)
    end function dfunc

    function g(x)
        real(8), intent(in) :: x
        real(8) g

        g = asin((x+1.)/(x-1.))/3.
    end function g

end program main