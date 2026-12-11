program ej3
    use metodosADF
    implicit none
    real(8), allocatable, dimension(:) :: X, Y
    real(8), allocatable :: P(:)

    allocate(X(3), Y(3))
    X = [0.25, 0.5, 0.75]
    Y = [0.8109, 0.6931, 0.5596]
    call Lagrange(X, Y, P)
    print *, ErrorInt(P, dble(0.6)) * (-0.26) ! aproximo f''' como ctte
    print *, Especializa(P, dble(0.6))
    open(2, FILE = 'datos.txt')
    call Escribe(P, X, 2, .False.)
    close(2)
    deallocate(X, Y, P)
    allocate(X(5), Y(5))
    X = [0., 0.25, 0.5, 0.75, 1.]
    Y = [0.9162, 0.8109, 0.6931, 0.5596, 0.4055]
    call Lagrange(X, Y, P)
    print *, Especializa(P, dble(0.6))
    open(2, FILE = 'datos.txt')
    call Escribe(P, X, 2, .False.)
    close(2)
end program ej3
