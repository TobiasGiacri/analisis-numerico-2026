program ej18
    use metodosADF
    implicit none
    real(8), allocatable :: X(:), Y(:)
    real(8) :: h
    integer :: i, j, m = 1, n
    ! 2, 4 ,8 ,16, 32
    do j = 1, 5
        m = m * 2
        n = 1 + m * 2
        h = 1.0/(n-1)
        allocate(X(n), Y(n))
        X(1) = 1.0
        Y(1) = log(2.0)
        do i = 2, n
            X(i) = 1.0 + h*(i-1)
            Y(i) = log(1+X(i))/X(i)
        end do
        print *, m, Simpson3(X, Y)
        deallocate(X, Y)
    end do
end program ej18
