program hilbert
    implicit none
    integer n, i, j
    real(8), allocatable :: hil(:,:)
    n = 5
    allocate(hil(n, n))
    open(2, FILE='hilbert.dat')
    do i = 1, n
        do j = 1, n
            hil(i, j) = 1. / (i + j - 1.)
            write(2,'(F13.10)', ADVANCE='no') hil(i, j)
        enddo
        write(2,'(A)', ADVANCE='yes')' '
    enddo
end program hilbert