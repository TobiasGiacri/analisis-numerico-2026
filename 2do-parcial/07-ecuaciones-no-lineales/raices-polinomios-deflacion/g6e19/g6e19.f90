program ej19
    use metodosADF
    implicit none
    real(8), allocatable :: X(:), Y(:)

    allocate(X(3), Y(3))
    X = [0.0, 0.5, 1.0]
    Y = [0.9162, 0.6931, 0.4055]
    print *, 'simp3: ',Simpson3(X, Y)
    print *, 'romb : ',Romberg(X, Y, dble(0))
    deallocate(X, Y)
    allocate(X(5), Y(5))
    X = [0.0, 0.25, 0.5, 0.75, 1.0]
    Y = [0.9162, 0.8109, 0.6931, 0.5596, 0.4055]
    print *, 'simp3: ',Simpson3(X, Y)
    print *, 'romb : ',Romberg(X, Y, dble(0))
    deallocate(X, Y)
end program ej19
