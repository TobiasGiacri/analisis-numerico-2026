program NormaMatriz
  implicit none
  integer, parameter :: n = 4
  real(8), dimension(n, n) :: a
  real(8), dimension(n) :: b
  real(8) :: max_sum, row_sum
  integer :: i, j

  ! Definir la matriz a y el vector b
  a = reshape([03.00000, 06.00000, -7.00000, 04.00000, &
               00.00000, 05.00000, -1.00000, 00.00000, &
               03.00000, 08.00000, 04.00000, -6.00000, &
               07.00000, 08.00000, 04.00000, 03.00000], [n, n])
  
  b = [04.00000, -1.00000, -5.00000, 17.00000]

  ! Inicializar max_sum con un valor pequeño
  max_sum = -999.

  ! Calcular la norma M de la matriz a
  do i = 1, n
    row_sum = 0.0d0
    do j = 1, n
      row_sum = row_sum + abs(a(i, j))
    end do
    if (row_sum > max_sum) then
      max_sum = row_sum
    end if
  end do

  ! Imprimir la norma M
  write(*,*) "La norma M de la matriz es: ", max_sum

end program NormaMatriz
