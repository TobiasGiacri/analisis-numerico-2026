PROGRAM romberg
  IMPLICIT NONE

  real(8), allocatable :: v(:)
  real(8) :: a, b, integral, h
  integer :: q, n

  q = 8
  a = 1.
  b = 9.

  n = 1 + q      ! n= numero de puntos discretizados
  h = (b - a) / q  ! h=longitud de cada subintervalo de discretizacion
  allocate(v(0:n))

  call discretizacion(a, n, h, v)
  integral = romber(n, h, v)
  write(*,*) 'el resultado de la integral por Romberg es=', integral 
CONTAINS
  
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
    integer :: n, i, j, nv, step
    real(8) :: h, romber, v(n), nt
    real(8), allocatable :: t(:)

    step = n - 1  ! STEP = numero de intervalos, n= numero de puntos
    nt = int(log(real(step)) / log(2.0)) !! nt= dimension inicial
    !write(*,*), 'muestro la dimension inicial==',nt
    allocate(t(0:nt))
    !write(*,*), size(t)
    do i = 0, nt
      t(i) = trapecios(int(2.**i) + 1, (step * h), v(::step))  
      !write(*,*), t(i)
      step = step / 2
    end do
    nv = nt - 1
    do j = 2, nt + 1
      do i = 0, nv
        t(i) = (4**(j - 1) * t(i + 1) - t(i)) / (4**(j - 1) - 1)
      end do
      nv = nv - 1
    end do
    romber = t(0)
  end function


function trapecios(n,h,v)
  real(8) v(n),trapecios,h
  integer n
  trapecios=h*(v(1)+2*sum(v(2:n-1))+v(n))/2.0 
end function

  function f(x)
    real(8) :: f, x

    f = (sin(x) / x) + cos(x) * log(x)  ! Función

  end function

END PROGRAM
