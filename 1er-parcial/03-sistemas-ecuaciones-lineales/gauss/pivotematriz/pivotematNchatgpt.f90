program PivotingMatrix
  implicit none
  integer, parameter :: max_size = 10
  integer :: n
  real(8), dimension(max_size, max_size + 1) :: Augmented_A, pivoted_A
  integer :: i, j, k
  real(8) :: temp
  integer :: pivot_row, max_row
  logical :: swapped
  character(100) :: move_info
  !character(20) :: filename
  integer :: io_status

  ! Leer la dimensión de la matriz (n) desde el archivo "datos.txt"
  open(unit=10, file='datos.txt', status='old', iostat=io_status)
  if (io_status /= 0) then
    write(*,*) "Error al abrir el archivo 'datos.txt'."
    stop
  end if
  read(10, *) n
  close(unit=10)

  ! Verificar que la dimensión sea válida
  if (n <= 0 .or. n > max_size) then
    write(*,*) "La dimensión ingresada no es válida."
    stop
  end if

  ! Leer la matriz ampliada Augmented_A desde el archivo "datos.txt"
  open(unit=11, file='datos.txt', status='old', iostat=io_status)
  if (io_status /= 0) then
    write(*,*) "Error al abrir el archivo 'datos.txt'."
    stop
  end if
  read(11, *)  ! Leer la línea en blanco después de la dimensión
  do i = 1, n
    read(11, *) (Augmented_A(i, j), j = 1, n + 1)
  end do
  close(unit=11)

  ! Inicializar la matriz pivoteada como la matriz ampliada
  pivoted_A = Augmented_A

  ! Realizar el pivoteo de filas para hacer la matriz diagonalmente dominante
  do i = 1, n
    pivot_row = i
    max_row = i
    swapped = .false.

    ! Encontrar la fila con el mayor valor absoluto en la columna actual
    do j = i, n
      if (abs(pivoted_A(j, i)) > abs(pivoted_A(max_row, i))) then
        max_row = j
      end if
    end do

    ! Intercambiar filas si es necesario
    if (max_row /= i) then
      do k = 1, n + 1
        temp = pivoted_A(i, k)
        pivoted_A(i, k) = pivoted_A(max_row, k)
        pivoted_A(max_row, k) = temp
      end do
      swapped = .true.
      write(move_info, "(A, I0, A, I0)") "Paso ", i, ": Se movió fila ", max_row, " por fila ", i
    end if

    ! Mostrar la información del paso
    if (swapped) then
      write(*,*) move_info
    end if
  end do

  ! Mostrar la matriz ampliada original y la pivoteada
  write(*,*) "Matriz Ampliada Original (Augmented_A):"
  do i = 1, n
    write(*,*) (Augmented_A(i, j), j = 1, n + 1)
  end do

  write(*,*) "Matriz Ampliada Pivoteada:"
  do i = 1, n
    write(*,*) (pivoted_A(i, j), j = 1, n + 1)
  end do

end program PivotingMatrix

