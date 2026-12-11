module metodosADF
 ! Interpolacion y minimos cuadrados (cosas distintas)
 ! Interpolacion:
 !   Encontrar un polinomio que es igual a la funcion en los puntos
 !   Para n pares de valores voy a aproximar con un polinomio de grado n-1
 !   Armo un sistema con Fi = Pi
 !   Metodos:
 !       . Aplicacion directa del criterio
 !       . Newton descendente  \ Solo para nodos
 !       . Newton ascendente   / equiespaciados
 !       . Newton divididos  \   Nodos no
 !       . Lagrange          / equiespaciados
 !       . Spline cúbico
 !    El polinomio interpolante es unico ( P(x) = a₀ + a₁.x + a₂.x² + ... )
 !  Nw divididos:
 !    Escribimos el polinomio como producto de los monomios con coef genericos
 !       P(x) = A₀ + A₁(x-x₁) + A₂(x-x₁)(x-x₂) + ...
 !    Calculamos diferencias lineales de a 2 correspondiendose Ai con la derivada i-esima
 !      D₁f = (y₂-y₁)/(x₂-x₁)
 !  Lagrange: (especializa rapidamente)
 !    L(x) = sum(k=0 -> n)(prod(i=0 --> n(/=k)))((x-xi)/(xk-xi))*yk)
 !    p₀ = ((x-x₁).(x-x₂).(x-x₃))/((xk-x₁).(xk-x₂).(xk-x₃)) (para k=0 y n=3)
 ! Spline cúbico:
 !   .Siempre pasa por los puntos
 !   .No es una unica funcion sino que esta segmentada
 !   .Entre dos segmentos consecutivos se comparte la derivada y la derivada segunda (dos splines consecutivos son iguales)
 !       Sj = aj + bj(x-xj) + cj(x-xj)² + dj(x-xj)³
 !   .Condicion de frontera libre:
 !       S''(x₀) = S''(xn) = 0
 !   xj: x del primer punto del intervalo
 !   hj: distancia entre puntos (hj = x(j+1) - xj)
 !   aj = y del punto xj
 !   cj resolviendo una matriz
!   Romberg:
!       El orden de aproximacion va subiendo en potencias de 2 y el error local es +2
!       R₁₁
!       R₂₁     R₂₂
!       R₃₁     R₃₂     R₃₃
contains
! Auxiliares
    subroutine CargaXY(X, Y, file)
        implicit none
        real(8), intent(out), allocatable, dimension(:) :: X, Y
        integer, intent(in) :: file
        real(8), dimension(2) :: A
        integer :: i, n

        read(file, *) n
        allocate(X(n), Y(n))
        do i = 1, n
            read(file, *) A(:)
            X(i) = A(1)
            Y(i) = A(2)
        end do
    end subroutine CargaXY

    subroutine ProdPolinom(Pol, Mon)
        implicit none
        real(8), intent(inout) :: Pol(:)
        real(8), intent(in) :: Mon(:)
        integer :: p, i

        p = size(Pol)
        do i = p, 1, -1
            Pol(i) = Pol(i)*Mon(1) + Pol(i-1) * Mon(2)
        end do
    end subroutine ProdPolinom

    function Especializa(P, x)
        implicit none
        real(8) :: Especializa
        real(8) :: P(:), x, auxX, Aux
        integer :: i, n

        auxX = 1
        Aux = 0
        n = size(P)
        do i = 1, n
            Aux = Aux + P(i) * auxX
            auxX = auxX * x
        end do
        Especializa = Aux
    end function Especializa

    subroutine Escribe(P, X, file, ptos)
        implicit none
        real(8), intent(in), dimension(:) :: P, X
        integer, intent(in) :: file
        integer :: i, n, m
        logical, intent(in) :: ptos

        n = size(P)
        m = size(X)
        write (file, '(2(A,F15.6),A)') 'set xrange [',X(1),':',X(m),']'
        write (file, '(A)') 'set nokey'
        write (file, '(A)') 'plot \'
        if (ptos) then
            write(file, '(A)') "'puntos.txt' using 1:2 with points ls 6,\"
        end if
        write (file, '(A,F15.6)', ADVANCE='NO') '(',P(1)
        do i = 2, n
            write (file, '(A,F15.6,A,I2)', ADVANCE='NO') '+',P(i), '*x**', i-1
        end do
        write (file, '(A)') ') with lines'
        call system("gnuplot -persist datos.txt")
    end subroutine Escribe

    function ErrorInt(X, p)
        implicit none
        real(8) :: ErrorInt
        real(8) :: X(:), p, aux
        integer :: i, n, fact

        aux = 1
        fact = 1
        n = size(X, dim = 1)
        do i = 1, n
            aux = aux*(p-X(i))
            fact = fact * i
        end do
        ErrorInt = aux/fact
    end function ErrorInt
! Auxiliares
! Interpolacion
    subroutine Lagrange(X, Y, P)
        implicit none
        real(8), intent(in), dimension(:) :: X, Y
        real(8), intent(out), allocatable, dimension(:) :: P
        real(8), allocatable, dimension(:) :: PAux
        real(8) :: Mon(2), den
        integer :: n, i, j

        n = size(X)
        allocate(P(n), PAux(n))
        P = 0
        Mon(2) = 1
        do j = 1, n
            den = 1
            PAux = 0
            PAux(1) = 1
            do i = 1, j-1
                Mon(1) = - X(i)
                den = den * (X(j) - X(i))
                call ProdPolinom(PAux, Mon)
            end do
            do i = j+1, n
                Mon(1) = - X(i)
                den = den * (X(j) - X(i))
                call ProdPolinom(PAux, Mon)
            end do
            PAux = (PAux*Y(j))/den
            P = P + PAux
        end do
        deallocate(PAux)
    end subroutine Lagrange

    subroutine NwDivididos(X, Y, P)
        implicit none
        real(8), intent(in), dimension(:) :: X, Y
        real(8), intent(out), allocatable, dimension(:) :: P
        real(8), allocatable, dimension(:) :: VecD, Aux
        real(8) :: Mon(2)
        integer :: n, i, j

        n = size(X)
        allocate(P(n), VecD(n), Aux(n))
        VecD = Y
        do j = 1, n-1
            Aux = VecD
            do i = j, n-1
                VecD(i+1) = (Aux(i+1) - Aux(i))/(X(i+1) - X(i-j+1))
            end do
        end do ! Tengo el polinomio ascendente de derivadas en VecD
        Aux = 0
        Aux(1) = 1
        Mon(2) = 1
        P = 0
        P(1) = VecD(1)
        do i = 2, n
            Mon(1) = -X(i-1)
            call ProdPolinom(Aux, Mon)
            P = P + VecD(i)*Aux
        end do
        deallocate(VecD, Aux)
    end subroutine NwDivididos

    subroutine NwAscDesc(X, Y, P)
        implicit none
        real(8), intent(in), dimension(:) :: X, Y
        real(8), intent(out), allocatable, dimension(:) :: P
        real(8), allocatable, dimension(:) :: VecDA, VecDD, Aux
        real(8) :: Mon(2)
        integer :: n, i, j, fact

        n = size(X)
        allocate(P(n), VecDA(n), VecDD(n), Aux(n))
        VecDA = Y
        VecDD(1) = Y(n)
        do j = 1, n-1
            Aux = VecDA
            do i = j, n-1
                VecDA(i+1) = (Aux(i+1) - Aux(i))
            end do
            VecDD(j+1) = VecDA(n)
        end do
        ! Tengo el polinomio ascendente de derivadas en VecDA
        ! Tengo el polinomio descendente de derivadas en VecDD
        Aux = 0
        Aux(1) = 1
        P = 0
        P(1) = VecDA(1)
        Mon(1) = -X(1)
        Mon(2) = 1
        Mon = Mon/abs(X(2) - X(1))
        fact = 1
        do i = 2, n
            call ProdPolinom(Aux, Mon)
            P = P + VecDA(i) * Aux / fact
            Mon(1) = Mon(1) - 1
            fact = fact * i
        end do
        deallocate(VecDA, VecDD, Aux)
    end subroutine NwAscDesc
! Interpolacion

end module metodosADF
