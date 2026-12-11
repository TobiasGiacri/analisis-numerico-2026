program romberg_integration
    implicit none
    integer, parameter :: dp = kind(1.0d0)
    integer, parameter :: max_order = 5
    integer :: i, j
    real(dp), parameter :: x_points(17) = (/ &
        0.000000_dp, 0.981748_dp, 1.963495_dp, 2.945243_dp, 3.926991_dp, 4.908739_dp, &
        5.890486_dp, 6.872234_dp, 7.853982_dp, 8.835730_dp, 9.817477_dp, 10.799225_dp, &
        11.780973_dp, 12.762721_dp, 13.744468_dp, 14.726216_dp, 15.707964_dp /)
    real(dp), parameter :: y_points(17) = (/ &
        1.000000_dp, 0.847105_dp, 0.470259_dp, 0.066353_dp, -0.180507_dp, -0.199380_dp, &
        -0.065131_dp, 0.080632_dp, 0.127752_dp, 0.062628_dp, -0.038671_dp, -0.091264_dp, &
        -0.059859_dp, 0.015726_dp, 0.067685_dp, 0.056041_dp, 0.000000_dp /)
    real(dp) :: R(max_order, max_order)
    real(dp) :: factor
    integer :: num_intervals
    real(dp) :: integral_values(max_order)

    ! Inicializar la tabla R a cero
    R = 0.0_dp

    ! Calcular la primera columna (método de los trapecios para 1, 2, 4, 8 y 16 intervalos)
    do i = 1, max_order
        num_intervals = 2**(i-1)
        integral_values(i) = trapezoidal_rule(x_points, y_points, num_intervals)
        R(i, 1) = integral_values(i)
    end do

    ! Calcular el resto de la tabla utilizando el método de Romberg
    do j = 2, max_order
        do i = 1, max_order - j + 1
            factor = 4.0_dp**(j-1)
            R(i, j) = (factor * R(i+1, j-1) - R(i, j-1)) / (factor - 1.0_dp)
        end do
    end do

    ! Imprimir la tabla de Romberg
    print *, "Tabla de Romberg:"
    do i = 1, max_order
        write(*, "(5(f12.5, 1x))") (R(i, j), j = 1, max_order-i+1)
    end do

    ! Valor final de la integral
    print *, "Valor final de la integral:", R(1, max_order)

contains

    function trapezoidal_rule(x, y, n_intervals) result(integral)
        implicit none
        integer, intent(in) :: n_intervals
        real(dp), dimension(:), intent(in) :: x, y
        real(dp) :: integral
        integer :: i, n, m
        real(dp) :: h, sum
        real(dp) :: xi, xf, yi, yf

        n = size(x)
        m = n_intervals
        h = (x(n) - x(1)) / m

        sum = 0.0_dp
        do i = 1, m
            xi = x(1) + (i-1) * h
            xf = x(1) + i * h
            yi = interpolate(x, y, xi)
            yf = interpolate(x, y, xf)
            sum = sum + (yi + yf) * h / 2.0_dp
        end do

        integral = sum
    end function trapezoidal_rule

    function interpolate(x, y, xi) result(yi)
        implicit none
        real(dp), dimension(:), intent(in) :: x, y
        real(dp), intent(in) :: xi
        real(dp) :: yi
        integer :: i, n

        n = size(x)
        do i = 1, n-1
            if (xi >= x(i) .and. xi <= x(i+1)) then
                yi = y(i) + (y(i+1) - y(i)) * (xi - x(i)) / (x(i+1) - x(i))
                return
            end if
        end do

        yi = 0.0_dp
    end function interpolate

end program romberg_integration
