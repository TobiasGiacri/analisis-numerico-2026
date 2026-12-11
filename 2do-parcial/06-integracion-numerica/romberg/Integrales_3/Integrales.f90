PROGRAM integrales
  IMPLICIT NONE

  real(8) :: a, b, integral_romberg, integral_trapecio, integral_simpson, integral_exacta
  integer :: q

  q = 8
  a = 1.0
  b = 9.0

  ! Calcular integral usando el método de Romberg
  call calcular_romberg(a, b, q, integral_romberg)
  write(*,*) 'El resultado de la integral por Romberg es =', integral_romberg

  ! Calcular integral usando el método del Trapecio Compuesto
  call calcular_trapecio(a, b, q, integral_trapecio)
  write(*,*) 'El resultado de la integral por Trapecio Compuesto es =', integral_trapecio

  ! Calcular integral usando el método de Simpson 1/3
  call calcular_simpson(a, b, q, integral_simpson)
  write(*,*) 'El resultado de la integral por Simpson 1/3 es =', integral_simpson
  
  !Calculo de integral exacta
  integral_exacta = integral_definida(a,b)
  write(*,*) 'El resultado de la integral exacta =', integral_exacta

CONTAINS

  subroutine calcular_romberg(a, b, q, integral)
    real(8), intent(in) :: a, b
    integer, intent(in) :: q
    real(8), intent(out) :: integral
    real(8), allocatable :: v(:)
    real(8) :: h
    integer :: n

    n = 1 + q      ! n= número de puntos discretizados
    h = (b - a) / q  ! h=longitud de cada subintervalo de discretización
    allocate(v(0:n))

    call discretizacion(a, n, h, v)
    integral = romber(n, h, v)
  end subroutine

  subroutine calcular_trapecio(a, b, q, integral)
    real(8), intent(in) :: a, b
    integer, intent(in) :: q
    real(8), intent(out) :: integral
    real(8) :: h, x
    integer :: n, i
    real(8), ALLOCATABLE :: V(:)

    n = q + 1  ! n= número de puntos, q= número de trapecios
    h = (b - a) / (n - 1)  ! Paso
    allocate(V(n))

    x = a
    do i = 1, n
      V(i) = f(x)
      x = x + h
    end do

    integral = trapecios(n, h, V)
    deallocate(V)
  end subroutine

  subroutine calcular_simpson(a, b, q, integral)
    real(8), intent(in) :: a, b
    integer, intent(in) :: q
    real(8), intent(out) :: integral
    real(8) :: h, xi, xf
    integer :: n, i
    real(8), allocatable :: ptos(:)

    xi = a
    xf = b
    n = q + 1  ! número de puntos
    h = (xf - xi) / (n - 1)
    allocate(ptos(n))

    call puntos(h, ptos, n, xi)

    integral = 0
    do i = 1, n - 2, 2
      integral = integral + area(ptos(i), ptos(i + 1), ptos(i + 2), h)
    end do

    deallocate(ptos)
  end subroutine

  subroutine discretizacion(a, n, h, v)
    real(8) v(n)
    real(8) a, x, h
    integer n, i

    x = a
    do i = 1, n
      v(i) = f(x)
      x = x + h
    end do
  end subroutine

  function romber(n, h, v)
    integer :: n, i, j, nv, step, nt
    real(8) :: h, romber, v(n)
    real(8), allocatable :: t(:)

    step = n - 1  ! STEP = número de intervalos, n= número de puntos
    nt = int(log(real(step)) / log(2.0))  ! nt= dimensión inicial
    allocate(t(0:nt))
    do i = 0, nt
      t(i) = trapecios(int(2.0**i) + 1, (step * h), v(::step))
      step = step / 2
    end do
    nv = nt - 1
    do j = 2, nt + 1
      do i = 0, nv
        t(i) = (4.0**(j - 1) * t(i + 1) - t(i)) / (4.0**(j - 1) - 1)
      end do
      nv = nv - 1
    end do
    romber = t(0)
  end function

  function trapecios(n, h, v)
    integer :: n
    real(8) :: h, trapecios
    real(8) :: v(n)

    trapecios = h * (v(1) + 2 * sum(v(2:n-1)) + v(n)) / 2.0 
  end function

  subroutine puntos(h, M, n, xi)
    integer :: n, i
    real(8) :: h, M(n), x, xi

    x = xi
    do i = 1, n
      M(i) = x
      x = x + h
    end do
  end subroutine

  function area(x1, x2, x3, h)
    real(8) :: x1, x2, x3, area, h

    area = (1.0 / 3.0) * h * (f(x1) + 4.0 * f(x2) + f(x3))
  end function

  function f(x)
    real(8) :: f, x
    
    f = (cos(x)/x)-sin(x)*log(x)  ! Función
  end function
  
  function p(x)
   real(8) :: p, x
   
   p = log(x)*cos(x)                     ! Primitiva
  end function
  
  function integral_definida(a,b)
    real(8) :: a,b, integral_definida
    
    integral_definida = p(b)-p(a)
  end function
    

END PROGRAM integrales
