program ej2
    use metodosADF
    implicit none
    real(8), dimension(3) :: X, Y
    real(8), allocatable :: P(:)

    X = [94,205,371]
    Y = [929,902,860]
    call Lagrange(X, Y, P)
    print *, Especializa(P, dble(251))
    open(2, FILE = 'datos.txt')
    call Escribe(P, X, 2,.False.)
    close(2)
end program ej2
