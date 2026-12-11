program ej4
    use metodosADF
    implicit none
    real(8), dimension(4) :: X, Y
    real(8), allocatable :: P(:)
    integer :: i

    do i = 1, 4
        X(i) = 1 + (i-1)/3.0
        Y(i) = log(X(i))
    end do
    call Lagrange(X, Y, P)
    print *, ErrorInt(P, dble(1.1)) ! aca que hago con f''''
    print *, ErrorInt(P, dble(1.9))
    open(2, FILE = 'datos.txt')
    call Escribe(P, X, 2, .False.)
    close(2)
end program ej4
