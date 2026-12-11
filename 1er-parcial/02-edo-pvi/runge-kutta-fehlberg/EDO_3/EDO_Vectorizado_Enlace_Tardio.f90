module EDOs
    implicit none
    
!-------------------------------------DEFINICIÓN DE FUNCIONES---------------------------------------------!
    abstract interface 
        function funcion(v)
            real(8), intent(in) :: v(0:)
            real(8) funcion
        end function funcion
    end interface

    abstract interface 
        function derivada(v)
            intent(in) :: v
            real(8) v(0:), derivada(0:size(v) - 1)
        end function derivada
    end interface

    abstract interface
        function metodo(v, h, fp)
            procedure(derivada) :: fp
            real(8), intent(in) :: v(0:), h
            real(8) metodo(0:size(v) - 1)
        end function metodo
    end interface

    abstract interface
        subroutine pasoConCambio(met, v, h, tol, fp)
            procedure(metodo) :: met
            procedure(derivada) :: fp
            intent(in) :: tol
            intent(inout) :: v, h
            real(8) :: v(0:), h, tol
        end subroutine pasoConCambio
    end interface

    interface iterar
        module procedure iterarVeces, iterarValorFinal, iterarVecesTolerancia, iterarValorFinalTolerancia
    end interface iterar

contains

!-------------------------------------DEFINICIÓN DE METODOS-----------------------------------------------!
    function eulerSimple(v, h, fp)
        intent (in) :: v, h
        procedure(derivada) :: fp
        real(8) v(0:), eulerSimple(0:size(v) - 1), h
  
        eulerSimple = v + h*fp(v)
    end function eulerSimple

    function eulerModificado(v, h, fp)
        intent (in) :: v, h
        procedure(derivada) :: fp
        real(8) h, v(0:)
        real(8), dimension(0:size(v) - 1) :: incr1, incr2, eulerModificado

        incr1 = h*fp(v)
        incr2 = h*fp(v + incr1)
        eulerModificado = v + (incr1 + incr2)/2.
    end function eulerModificado

    function eulerMejorado(v, h, fp)
        intent (in) :: v, h
        procedure(derivada) :: fp
        real(8) h, v(0:)
        real(8), dimension(0:size(v) - 1) :: incr, eulerMejorado

        incr = (h/2.)*fp(v)        
        eulerMejorado = v + h*fp(v + incr)
    end function eulerMejorado

    function rk(v, h, fp)
        intent (in) :: v, h
        procedure(derivada) :: fp
        real(8) h, v(0:)
        real(8), dimension(0:size(v) - 1):: k1, k2, k3, k4, rk

        k1 = h*fp(v)
        k2 = h*fp(v + k1/2.)
        k3 = h*fp(v + k2/2.)
        k4 = h*fp(v + k3)
        rk = v + (k1 + 2.*k2 + 2.*k3 + k4) / 6.
    end function rk

    function rkf(v, h, fp)
        intent (in) :: v, h
        procedure(derivada) :: fp
        real(8) v(0:), h
        real(8), dimension(0:size(v) - 1) :: k1, k2, k3, k4, k5, k6, rkf, e
        
        k1 = h*fp(v)
        k2 = h*fp(v + k1/4.0)
        k3 = h*fp(v + (3.0*k1 + 9.0*k2)/32.0)
        k4 = h*fp(v + (1932.0*k1 - 7200.0*k2 + 7296.0*k3)/2197.0)
        k5 = h*fp(v + 439.0*k1/216.0 - 8.0*k2 + 3680.0*k3/513.0 - 845.0*k4/4104.0)
        k6 = h*fp(v - 8.0*k1/27.0 + 2.0*k2 - 3544.0*k3/2565.0 + 1859.0*k4/4104.0 - 11.0*k5/40.0)
        rkf = v + (25.0*k1/216.0 + 1408.0*k3/2565.0 + 2197.0*k4/4104.0 - k5/5.0)
        e = k1/360.0 - 128.0*k3/4275.0 - 2197.0*k4/75240.0 + k5/50.0 + 2.0*k6/55.0
    end function rkf
    
!-----------------------------------------CAMBIO DE PASO--------------------------------------------------!
    subroutine estrategia1(met, v, h, tol, fp)
        procedure(metodo) :: met
        procedure(derivada) :: fp
        intent(in) :: tol
        intent(inout) :: v, h
        real(8) v(0:), h, tol
        real(8) vsig(0:size(v) - 1), vsig2(0:size(v) - 1)

        vsig = met(v, h, fp)
        vsig2 = met(met(v, h/2., fp), h/2., fp)
        do while (maxval(abs(vsig - vsig2)) > tol)
            h = h/2.
            vsig = met(v, h, fp)
            vsig2 = met(met(v, h/2., fp), h/2., fp)
        end do
        v = vsig
    end subroutine estrategia1

    subroutine estrategia2(met, v, h, tol, fp)
        procedure(metodo) :: met
        procedure(derivada) :: fp
        intent(in) :: tol
        intent(inout) :: v, h
        real(8) v(0:), h, tol
        real(8), dimension(0:size(v) - 1) :: k1, k2, k3, k4, k5, k6, e
        real(8) alfa, error

        k1 = h*fp(v)
        k2 = h*fp(v + k1/4.0)
        k3 = h*fp(v + (3.0*k1 + 9.0*k2)/32.0)
        k4 = h*fp(v + (1932.0*k1 - 7200.0*k2 + 7296.0*k3)/2197.0)
        k5 = h*fp(v + 439.0*k1/216.0 - 8.0*k2 + 3680.0*k3/513.0 - 845.0*k4/4104.0)
        k6 = h*fp(v - 8.0*k1/27.0 + 2.0*k2 - 3544.0*k3/2565.0 + 1859.0*k4/4104.0 - 11.0*k5/40.0)
        e = k1/360.0 - 128.0*k3/4275.0 - 2197.0*k4/75240.0 + k5/50.0 + 2.0*k6/55.0
        error = maxval(abs(e))
        if (error > tol) then
            alfa = 0.22
        else
            alfa = 0.2
        end if
        h = h * ((tol/error)**alfa)
        v = met(v, h, fp)
    end subroutine estrategia2

!--------------------------------DEFINICIÓN DE ITERACIONES------------------------------------------------!
!--------------------------------Sin cambio de paso---------------------------------!
    subroutine iterarVeces(met, fp, vinicial, h, rep, archivo)
        intent(in) :: vinicial, h, rep, archivo
        procedure(metodo) :: met
        procedure(derivada) :: fp
        integer(4) rep, i
        real(8) h, vinicial(0:), v(0:size(vinicial) - 1)
        character (LEN=*) :: archivo

        open(2, file=archivo)
        v = vinicial
        write(2, *) v
        do i = 1, rep
            v = met(v, h, fp)
            write(2, *) v
        end do
        close(2)
    end subroutine iterarVeces
    
    subroutine iterarValorFinal(met, fp, vinicial, h, xf, archivo)
        intent(in) :: vinicial, h, xf, archivo
        procedure(metodo) :: met
        procedure(derivada) :: fp
        real(8) h, xf, vinicial(0:), v(0:size(vinicial) - 1)
        character (LEN=*) :: archivo

        open(2, file=archivo)
        v = vinicial
        write(2, *) v
        do while (v(0) <= xf)
            v = met(v, h, fp)
            write(2, *) v
        end do
        close(2)
    end subroutine iterarValorFinal

!--------------------------------Con cambio de paso---------------------------------!
    subroutine iterarVecesTolerancia(met, fp, vinicial, hinicial, pasoVariante, tol, rep, archivo)
        intent(in) :: vinicial, hinicial, rep, archivo, tol
        procedure(metodo) :: met
        procedure(derivada) :: fp
        procedure(pasoConCambio) :: pasoVariante
        integer(4) rep, i
        real(8) h, hinicial, tol, vinicial(0:), v(0:size(vinicial) - 1)
        character (LEN=*) :: archivo

        open(2, file=archivo)
        v = vinicial
        h = hinicial
        write(2, *) v, h
        do i = 1, rep
            call pasoVariante(met, v, h, tol, fp)
            write(2, *) v, h
        end do
        close(2)
    end subroutine iterarVecesTolerancia

    subroutine iterarValorFinalTolerancia(met, fp, vinicial, hinicial, pasoVariante, tol, xf, archivo)
        intent(in) :: vinicial, hinicial, xf, archivo, tol
        procedure(metodo) :: met
        procedure(derivada) :: fp
        procedure(pasoConCambio) :: pasoVariante
        real(8) h, hinicial, tol, xf, vinicial(0:), v(0:size(vinicial) - 1)
        character (LEN=*) :: archivo

        open(2, file=archivo)
        v = vinicial
        h = hinicial
        write(2, *) v, h
        do while (v(0) <= xf)
            call pasoVariante(met, v, h, tol, fp)
            write(2, *) v, h
        end do
        close(2)
    end subroutine iterarValorFinalTolerancia
    
end module EDOs

program principal
    use EDOs

    implicit none

    integer(4), parameter :: cant_ec = 1
    character(len=*), parameter :: archivo = "datos.dat"

    integer(4) repeticiones
    real(8) v(0:cant_ec), h, tol, xf

    !Ejercicio 1
    !repeticiones = 15
    !h = 1.
    !v(0) = -5.
    !v(1) = 25.
    !tol = 0.01
    !xf = 20.
    !call iterar(eulerSimple, fpej01, v, h, xf, archivo)
    !call plot(archivo)

    !Ejercicio 2
    !repeticiones = 15
    !h = 0.1
    !v(0) = 0.
    !v(1) = 5.
    !tol = 0.01
    !xf = 0.2
    !call iterar(eulerSimple, fpej02, v, h, xf, archivo)
    !call plot (archivo)
    !repeticiones = 15
    !h = 0.01
    !v(0) = 0.
    !v(1) = 5.
    !tol = 0.01
    !xf = 0.9
    !call iterar(eulerSimple, fpej02, v, h, xf, archivo)
    !call plot (archivo)
    !h = 0.01
    !v(0) = 0.
    !v(1) = 5.
    !tol = 0.01
    !xf = 0.9
    !call iterar(eulerSimple, fpej02, v, h, xf, archivo)
    !call plot (archivo)

    !Ejercicio 3
    !h = 0.01
    !v(0) = 0.
    !v(1) = 1.
    !tol = 0.01
    !xf = 0.5
    !call iterar(eulerSimple, fpej03a, v, h, xf, archivo)
    !call plot(archivo)
    !h = 0.01
    !v(0) = 0.
    !v(1) = 1.
    !tol = 0.01
    !xf = 1.
    !call iterar(eulerSimple, fpej03b, v, h, xf, archivo)
    !call plot(archivo)

    !Ejercicio 4
    !h = 0.5
    !v(0) = 1.
    !v(1) = -2.
    !tol = 0.01
    !xf = 3.
    !call iterar(eulerModificado, fpej04a, v, h, xf, archivo)
    !call plot(archivo)
    !h = 0.25
    !v(0) = 0.
    !v(1) = 1.
    !tol = 0.01
    !xf = 1.
    !call iterar(eulerModificado, fpej04b, v, h, xf, archivo)
    !call plot(archivo)

    !Ejercicio 5
    h = 0.5
    v(0) = 0.
    v(1) = 1.
    tol = 0.01
    xf = 2.
    call iterar(eulerModificado, fpej05, v, h, xf, archivo)
    call plot(archivo, "Euler h=0.5")    
    h = 0.1
    v(0) = 0.
    v(1) = 1.
    tol = 0.01
    xf = 2.
    call iterar(eulerModificado, fpej05, v, h, xf, archivo)
    call plot(archivo, "Euler h=0.1")    
    h = 0.5
    v(0) = 0.
    v(1) = 1.
    tol = 0.01
    xf = 2.
    call iterar(rk, fpej05, v, h, xf, archivo)
    call plot(archivo, "Runge-Kutta h=0.5")    
    h = 0.1
    v(0) = 0.
    v(1) = 1.
    tol = 0.01
    xf = 2.
    call iterar(rk, fpej05, v, h, xf, archivo)
    call plot(archivo, "Runge-Kutta h=0.1")    

    !call iterar(eulerMejorado, fp, v, h, estrategia1, tol, xf, archivo)
    !call plot(archivo)
    !call iterar(rk, fp, v, h, estrategia1, tol, xf, archivo)
    !call plot(archivo)
    !call iterar(rkf, fp, v, h, estrategia2, tol, xf, archivo)
    !call plot(archivo)
    
contains

    function fej01(v)
        intent (in) :: v
        real(8) v(0:cant_ec), fej01

        fej01 = v(0)**2     ! Cambiar la funcion aca
    end function fej01

    function fpej01(v)      ! Cambiar funcion aca
        intent (in) :: v
        real(8) v(0:), fpej01(0:size(v) - 1)

        fpej01(0) = 1       ! Variable independiente
        fpej01(1) = 2.*v(0) 
    end function fpej01

    function fej02(v)
        intent (in) :: v
        real(8) v(0:cant_ec), fej02

        fej02 = 5 * exp(-20*v(0))+ 7 * (exp(-0.5*v(0))-exp(-20*v(0)))/19.5    ! Cambiar la funcion aca
    end function fej02

    function fpej02(v)      ! Cambiar funcion aca
        intent (in) :: v
        real(8) v(0:), fpej02(0:size(v) - 1)

        fpej02(0) = 1       ! Variable independiente
        fpej02(1) = -20 * v(1) + 7 * exp(-0.5 * v(0)) 
    end function fpej02

    function fpej03a(v)      ! Cambiar funcion aca
        intent (in) :: v
        real(8) v(0:), fpej03a(0:size(v) - 1)

        fpej03a(0) = 1       ! Variable independiente
        fpej03a(1) = exp(-v(0))-3 * v(1) 
    end function fpej03a

    function fpej03b(v)      ! Cambiar funcion aca
        intent (in) :: v
        real(8) v(0:), fpej03b(0:size(v) - 1)

        fpej03b(0) = 1       ! Variable independiente
        fpej03b(1) = v(0) + v(1) + v(0) * v(1) 
    end function fpej03b

    function fpej04a(v)      ! Cambiar funcion aca
        intent (in) :: v
        real(8) v(0:), fpej04a(0:size(v) - 1)

        fpej04a(0) = 1       ! Variable independiente
        fpej04a(1) = (v(1)**2 + v(1))/v(0)
    end function fpej04a

    function fpej04b(v)      ! Cambiar funcion aca
        intent (in) :: v
        real(8) v(0:), fpej04b(0:size(v) - 1)

        fpej04b(0) = 1       ! Variable independiente
        fpej04b(1) = -v(0)*v(1)+4*v(0)/v(1)
    end function fpej04b

    function fpej05(v)      ! Cambiar funcion aca
        intent (in) :: v
        real(8) v(0:), fpej05(0:size(v) - 1)

        fpej05(0) = 1       ! Variable independiente
        fpej05(1) = -1/(1+v(1)**2)
    end function fpej05

    subroutine plot(archivo, nombre)
        intent(in) :: archivo
        character (LEN=*) :: archivo, nombre

        open(unit=2, file="temporal.p", access='SEQUENTIAL', status='REPLACE')
        write(2, *) "set autoscale"
        write(2, *) "unset log"
        write(2, *) "unset label"
        write(2, *) "set xtic auto"
        write(2, *) "set ytic auto"
        write(2, *) "set title 'E2'"
        write(2, *) "set xlabel 'x'"
        write(2, *) "set ylabel 'f(x)'"
        write(2, *) "plot '", archivo, "' using 1:2 title '",nombre ,"' with linespoints"
        call system('gnuplot -persist temporal.p')
        close(2, STATUS='DELETE')
    end subroutine plot
end program principal