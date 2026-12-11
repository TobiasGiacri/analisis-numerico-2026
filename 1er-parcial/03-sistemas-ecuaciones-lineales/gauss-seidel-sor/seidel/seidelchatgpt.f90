program JacobiMethod
  implicit none
  integer, parameter :: n = 4
  real(8), dimension(n) :: X, X_new
  real(8), dimension(n) :: b
  real(8), dimension(n,n) :: A
  real(8) :: tol = 1.0d-7   ! Tolerancia para la convergencia
  integer :: max_iter = 100  ! Máximo de iteraciones permitidas
  integer :: iter
  real(8) :: diff_norm
  integer i

  ! Inicializar la matriz A y el vector b
  ! Puedes modificar esta sección para usar tus propios valores
  A = reshape([1.28, 2.9, -12.8, 2.5, &
               -8.26, 1.26, 5.3, 1.02, &
               0.96, -12.03, -3.6, 2.54, &
               3.6, 1.26, -1.62, 8.69], [n, n])
  
  b = [0.000, 0.25, 1.69, -5.6]

  ! Inicializar el vector X
  ! Puedes proporcionar un vector inicial diferente si lo deseas
  X = 0.0d0

  do iter = 1, max_iter
    ! Calcular una nueva aproximación
    X_new = X
    do i = 1, n
      X_new(i) = (b(i) - dot_product(A(i, 1:n), X_new(1:n)) + A(i, i) * X(i)) / A(i, i)
    end do

    ! Calcular la norma del vector diferencia
    diff_norm = maxval(abs(X_new - X))

    ! Actualizar X
    X = X_new

    ! Comprobar si se ha alcanzado la tolerancia
    if (diff_norm < tol) then
      exit
    end if
  end do

  ! Imprimir la solución
  print *, "Solución encontrada en la iteración ", iter
  print *, "X =", X

end program JacobiMethod
