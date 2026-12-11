module metodos

    implicit none

    real(8), parameter:: x0 = 0.
    real(8), parameter:: h = 0.2
    real(8), parameter:: tol = 0.0001
    real(8), parameter:: xf = 5.
    integer, parameter:: cant_ec = 6

    contains 

    function v_prima(v) !vectorizada
        real(8), dimension(0:cant_ec):: v_prima, v
        real(8) k1, k2, k3, m1, m2, c
        k1 = 68.
        k2 = 90.
        k3 = 57.
        m1 = 96.
        m2 = 52.
        c = 42
        ! modificar cuando sea necesario
        v_prima(0) = 1.0
        v_prima(1) = v(2)
        v_prima(2) = v(3)
        v_prima(3) = (k1 * v(1) - k2 * (v(4) - v(1)) + c * (v(2) - v(5))) / m1
        v_prima(4) = v(4)
        v_prima(5) = v(4)
        v_prima(6) = (k3 * v(4) + k2 * (v(4) - v(1)) + c * (v(2) - v(5))) / m2
    end function

    function cond_iniciales()
        real(8), dimension(0:cant_ec):: cond_iniciales
        cond_iniciales(0) = 0.0
        cond_iniciales(1) = 1.0
        cond_iniciales(2) = 2.0
        cond_iniciales(3) = 0.0
        cond_iniciales(4) = exp(cond_iniciales(0)) + 2*cond_iniciales(1) + cond_iniciales(2) + 2*cond_iniciales(3)
    end function

    !function v_prima1(x,y)
    !    real(8) v_prima1, x, y
    !end function

    !function funcion(x) !analitica
    !    real(8) funcion, x
    !end function

    subroutine EulerSimple()
        real(8), dimension(0:cant_ec):: v
        open(unit=2, file='EulerSimple.dat')
        v = cond_iniciales()
        !write(*,'(4f10.5)') v
        write(2,'(15f10.5)') v

        do while (v(0) <= xf)
            v = v + h*v_prima(v)
            !write(*,'(4f10.5)') v
            write(2,'(15f10.5)') v
        end do
        close(2)
        call system('gnuplot -persist EulerSimple.p')
    end subroutine

    subroutine EulerSimpleH() ! con h variable
        real(8), dimension(0:cant_ec):: v, v_aux, vprima
        real(8) salto, aux, salto_aux
        aux = tol ! para que entre el primer while
        open(unit=2, file='EulerSimple.dat')
        v(0) = 0.0
        v(1) = 0.0
        v(2) = 0.0
        v(3) = 0.0
        !write(*,'(4f10.5)') v
        write(2,'(15f10.5)') v

        do while (v(0) <= xf)
            salto = 0.1 ! debe ser el doble del salto...
            do while (aux >= tol)
                salto = salto/2.
                salto_aux = salto/2.
                vprima = v_prima(v)
                v_aux = v + salto_aux*vprima
                v_aux = v_aux + salto_aux*v_prima(v_aux)
                v = v + salto*vprima
                aux = abs(v(1) - v_aux(1)) !depende de la var que haya que tener en cuenta
            end do
            aux = tol
            !write(*,'(4f10.5)') v
            write(2,'(15f10.5)') v
        end do
        close(2)
        call system('gnuplot -persist EulerSimple.p')
    end subroutine

    subroutine EulerModificado()
        real(8), dimension(0:cant_ec):: v, vp
        open(unit=2, file='EulerModificado.dat')
        v = cond_iniciales()
        !write(*,'(4f10.5)') v
        write(2,'(15f10.5)') v

        do while (v(0) <= xf)
            vp = v_prima(v)
            v = v + h*(vp + v_prima(v + h*vp))/2.0
            !write(*,'(4f10.5)') v
            write(2,'(15f10.5)') v
        end do
        close(2)
        call system('gnuplot -persist EulerModificado.p')
    end subroutine

    subroutine EulerModificadoH()
        real(8), dimension(0:cant_ec):: v, vp, v_aux
        real(8) salto, aux, salto_aux
        open(unit=2, file='EulerModificado.dat')
        v = cond_iniciales()
        !write(*,'(4f10.5)') v
        write(2,'(15f10.5)') v

        do while (v(0) <= xf)
            salto = 0.1 ! debe ser el doble del salto...
            do while (aux >= tol)
                salto = salto/2.
                salto_aux = salto/2.
                vp = v_prima(v)
                v_aux = v + salto_aux*(vp + v_prima(v + salto_aux*vp))/2.0
                v_aux = v_aux + salto_aux*(v_prima(v_aux) + v_prima(v_aux + salto_aux*v_prima(v_aux)))/2.0
                v = v + salto*(vp + v_prima(v + salto*vp))/2.0
                aux = abs(v(1) - v_aux(1)) !depende de la var que haya que tener en cuenta
            end do
            aux = tol
            !vp = v_prima(v)
            !v = v + h*(vp + v_prima(v + h*vp))/2.0
            !write(*,'(4f10.5)') v
            write(2,'(15f10.5)') v
        end do
        close(2)
        call system('gnuplot -persist EulerModificado.p')
    end subroutine

    Function RK4(v, salto)
        Real(8), dimension(0:cant_ec):: RK4, v, k1, k2, k3, k4
        real(8) salto
        k1 = salto*v_prima(v)
        k2 = salto*v_prima(v+k1/2.0)
        k3 = salto*v_prima(v+k2/2.0)
        k4 = salto*v_prima(v+k3)
        RK4 = v + (k1 + 2.0*k2 + 2.0*k3 +k4)/6.0
    End Function

    subroutine RungeKutta4()
        Real(8) e, emax
        real(8), dimension(0:cant_ec):: v
        Open(Unit=1, File='RungeKutta4.dat', Access='sequential', Action='write', Status='replace')
        !Open(Unit=2, File='Graficador/RK4/errores.dat', Access='sequential', Action='write', Status='replace')
        
        ! Write(2, '(2F30.10)') x0, 0.0
        !reemplazar siempre los valores de v
        v = cond_iniciales()
        Write(1, '(15F30.10)') v
        emax=0.0
        Do While (v(0)<=xf)
            v=RK4(v, h)
            ! x=x+h
            ! e=abs(funcion(x)-v(1))
            Write(1, '(15F30.10)') v
            ! Write(2, '(2F30.10)') x, e
            If (e>emax) then
                emax=e
            End If
        End Do
        Close(1)
        !Close(2)
        ! Open(Unit=1, File='Graficador/RK4/solucion.dat', Access='sequential', Action='write', Status='replace')
        ! Call Solucion(1)
        ! Close(1)
        Call System("gnuplot -persist RungeKutta4.p")
        !Call System("gnuplot -persist 'Graficador/RK4/errores.p'")
        !Write(*, '(A14, F20.10)') "Error maximo: ", emax
        !Read(*, *)
    end subroutine

    subroutine RungeKutta4H()
        Real(8) e, emax
        real(8), dimension(0:cant_ec):: v, v_aux
        real(8) salto, aux, salto_aux
        Open(Unit=1, File='RungeKutta4.dat', Access='sequential', Action='write', Status='replace')
        !Open(Unit=2, File='Graficador/RK4/errores.dat', Access='sequential', Action='write', Status='replace')
        
        ! Write(2, '(2F30.10)') x0, 0.0
        !reemplazar siempre los valores de v
        v = cond_iniciales()
        Write(1, '(15F30.10)') v
        emax=0.0
        Do While (v(0)<=xf)
            salto = 0.1 ! debe ser el doble del salto...
            do while (aux >= tol)
                salto = salto/2.
                salto_aux = salto/2.
                v_aux = RK4(v, salto_aux)
                v_aux = RK4(v_aux, salto_aux)
                v = RK4(v, salto)
                aux = abs(v(1) - v_aux(1)) !depende de la var que haya que tener en cuenta
            end do
            aux = tol
            ! v=RK4(v)
            ! x=x+h
            ! e=abs(funcion(x)-v(1))
            Write(1, '(15F30.10)') v
            ! Write(2, '(2F30.10)') x, e
            If (e>emax) then
                emax=e
            End If
        End Do
        Close(1)
        !Close(2)
        ! Open(Unit=1, File='Graficador/RK4/solucion.dat', Access='sequential', Action='write', Status='replace')
        ! Call Solucion(1)
        ! Close(1)
        Call System("gnuplot -persist RungeKutta4.p")
        !Call System("gnuplot -persist 'Graficador/RK4/errores.p'")
        !Write(*, '(A14, F20.10)') "Error maximo: ", emax
        !Read(*, *)
    end subroutine

    Function RKF(v, salto)
        Real(8), dimension(0:cant_ec):: RKF,v, k1, k2, k3, k4, k5, k6, e
        real(8) salto
        k1 = salto*v_prima(v)
        k2 = salto*v_prima(v + k1/4.0)
        k3 = salto*v_prima(v + (3.0*k1 + 9.0*k2)/32.0)
        k4 = salto*v_prima(v + (1932.0*k1 - 7200.0*k2 + 7296.0*k3)/2197.0)
        k5 = salto*v_prima(v + 439.0*k1/216.0 - 8.0*k2 + 3680.0*k3/513.0 - 845.0*k4/4104.0)
        k6 = salto*v_prima(v - 8.0*k1/27.0 + 2.0*k2 - 3544.0*k3/2565.0 + 1859.0*k4/4104.0 - 11.0*k5/40.0)
        RKF = v + (25.0*k1/216.0 + 1408.0*k3/2565.0 + 2197.0*k4/4104.0 - k5/5.0)
        e = k1/360.0 - 128.0*k3/4275.0 - 2197.0*k4/75240.0 + k5/50.0 + 2.0*k6/55.0
    End Function
    
    Subroutine RungeKuttaFehlberg
        Real(8), dimension(0:cant_ec):: v
        real(8) e, emax
        Open(Unit=1, File='RungeKuttaFehlberg.dat', Access='sequential', Action='write', Status='replace')
        !Open(Unit=2, File='Graficador/RKF/errores.dat', Access='sequential', Action='write', Status='replace')
        
        ! Write(2, '(2F30.10)') x0, 0.0
        !reemplazar los valores iniciales de v
        v = cond_iniciales()
        Write(1, '(15F30.10)') v
        emax=0.0
        Do While (v(0)<=xf)
            v=RKF(v, h)
            ! x=x+h
            ! e=abs(funcion(x)-y)
            Write(1, '(15F30.10)') v
            ! Write(2, '(2F30.10)') x, e
            If (e>emax) then
                emax=e
            End If
        End Do
        Close(1)
        !Close(2)
        ! Open(Unit=1, File='Graficador/RKF/solucion.dat', Access='sequential', Action='write', Status='replace')
        ! Call Solucion(1)
        ! Close(1)
        Call System("gnuplot -persist 'RungeKuttaFehlberg.p'")
        !Call System("gnuplot -persist 'Graficador/RKF/errores.p'")
        !Write(*, '(A14, F20.10)') "Error maximo: ", emax
        !Read(*, *)
     End Subroutine
    
    Subroutine RungeKuttaFehlbergH
        Real(8), dimension(0:cant_ec):: v, v_aux
        real(8) e, emax, salto, aux, salto_aux
        Open(Unit=1, File='RungeKuttaFehlberg.dat', Access='sequential', Action='write', Status='replace')
        !Open(Unit=2, File='Graficador/RKF/errores.dat', Access='sequential', Action='write', Status='replace')
        
        ! Write(2, '(2F30.10)') x0, 0.0
        !reemplazar los valores iniciales de v
        v = cond_iniciales()
        Write(1, '(15F30.10)') v
        emax=0.0
        Do While (v(0)<=xf)
            salto = 0.1 ! debe ser el doble del salto...
            do while (aux >= tol)
                salto = salto/2.
                salto_aux = salto/2.
                v_aux = RKF(v, salto_aux)
                v_aux = RKF(v_aux, salto_aux)
                v = RKF(v, salto)
                aux = abs(v(1) - v_aux(1)) !depende de la var que haya que tener en cuenta
            end do
            aux = tol
            ! v=RKF(v, h)
            ! x=x+h
            ! e=abs(funcion(x)-y)
            Write(1, '(15F30.10)') v
            ! Write(2, '(2F30.10)') x, e
            If (e>emax) then
                emax=e
            End If
        End Do
        Close(1)
        !Close(2)
        ! Open(Unit=1, File='Graficador/RKF/solucion.dat', Access='sequential', Action='write', Status='replace')
        ! Call Solucion(1)
        ! Close(1)
        Call System("gnuplot -persist 'RungeKuttaFehlberg.p'")
        !Call System("gnuplot -persist 'Graficador/RKF/errores.p'")
        !Write(*, '(A14, F20.10)') "Error maximo: ", emax
        !Read(*, *)
     End Subroutine

end module

program test

    use metodos

    implicit none

    integer op
    
    op = 1
    do while (op /= 0)
        call system ('clear')
        Write(*, '(A15)') "1- Euler Simple"
        Write(*, '(A19)') "2- Euler Modificado"
        Write(*, '(A24)') "3- Runge-Kutta 4° orden"
        Write(*, '(A23)') "4- Runge-Kutta-Fehlberg"
        Write(*, '(A30)') "5- Euler Simple con h variable"
        Write(*, '(A34)') "6- Euler Modificado con h variable"
        Write(*, '(A38)') "7- Runge-Kutta 4° orden con h variable"
        Write(*, '(A38)') "8- Runge-Kutta-Fehlberg con h variable"
        Write(*, '(A21)') "0- Salir del programa"
        Write(*, '(A21)', Advance='no') "Opcion seleccionada: "
        Read(*, *) op
        call system('clear')
        Select Case (op)
            Case(1)
                Call EulerSimple
            Case(2)
                Call EulerModificado
            Case(3)
                Call RungeKutta4
            Case(4)
                Call RungeKuttaFehlberg
            Case(5)
                Call EulerSimpleH
            Case(6)
                Call EulerModificadoH
            Case(7)
                Call RungeKutta4H
            Case(8)
                Call RungeKuttaFehlbergH
            Case(0)
                Write(*, '(A16)') "Fin del programa"
            Case Default
                Write(*, '(A15)') "Opcion invalida"
                Read(*, *)
        End Select
    end do

end program