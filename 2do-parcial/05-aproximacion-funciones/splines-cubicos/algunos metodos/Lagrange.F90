PROGRAM lagrangeMet
  implicit none

  integer, parameter :: max_points = 10
  real(8) :: x_values(max_points), y_values(max_points)
  integer :: n, i
  real(8) :: x_interp, y_interp
  ! Subrutina principal
  write(*,*) "Ingrese el número de pares (x, y): "
  read(*,*) n

  if (n > max_points) then
    write(*,*) "Número de puntos excede el límite. Cambie max_points en el código."
    stop
  end if

  write(*,*) "Ingrese los valores de x e y para cada par:"
  do i = 1, n
    write(*,*) "Par ", i
    read(*,*) x_values(i), y_values(i)
  end do

  write(*,*) "Ingrese el valor de x para la interpolación: "
  read(*,*) x_interp

  ! Calcular la interpolación de Lagrange
  y_interp = 0.0d0
  do i = 1, n
    y_interp = y_interp + y_values(i) * lagrange_basis(i, x_interp, x_values, n)
  end do

  write(*,*) "El valor interpolado en x =", x_interp, " es y =", y_interp
contains
! Subroutine para calcular el polinomio de Lagrange
  real(8) function lagrange_basis(i, x, x_values, n)
    integer, intent(in) :: i, n
    real(8), intent(in) :: x
    real(8), dimension(n), intent(in) :: x_values

    real(8) :: result
    integer :: j

    result = 1.0d0

    do j = 1, n
      if (j /= i) then
        result = result * (x - x_values(j)) / (x_values(i) - x_values(j))
      end if
    end do

    lagrange_basis = result
  end function lagrange_basis
end program lagrangeMet
