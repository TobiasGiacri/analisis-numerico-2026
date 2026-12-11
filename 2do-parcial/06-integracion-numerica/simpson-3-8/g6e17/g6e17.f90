program ej17
    use metodosADF
    implicit none
    real(8), allocatable :: X(:), Y(:)
    integer :: n = 7

    allocate(X(n), Y(n))
    X(1) = -1.
    X(2) = -2./3.
    X(3) = -1./3.
    x(4) = 0.
    X(5) = 1./3.
    X(6) = 2./3.
    X(7) = 1.
    
    Y(1) = 0.2419707
    Y(2) = 0.319448
    Y(3) = 0.3773832
    Y(4) = 0.398942
    Y(5) = 0.3773832
    Y(6) = 0.319448
    Y(7) = 0.2419707
	print*,Simpson3(X,Y)
end program ej17
