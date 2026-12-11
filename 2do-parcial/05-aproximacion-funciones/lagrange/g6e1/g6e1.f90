program ej1
    use metodosADF
    implicit none
    real(8), dimension(2) :: X, Y
    real(8), allocatable :: P(:)

    X = [0., 0.5]
    Y = [1., 0.87758]
    call Lagrange(X, Y, P)
    print *, Especializa(P, dble(0.25))
    print *, cos(0.25)
    print *, ErrorInt(X, dble(0.25))
    print *, cos(0.25) - Especializa(P, dble(0.25))
    open(2, FILE = 'datos.txt')
    call Escribe(P, X, 2, .False.)
    close(2)
end program ej1
