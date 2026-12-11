program name
    implicit none
    integer n, i, j
    real(8), allocatable :: mat(:,:)
    read(*,*) n
    allocate(mat(n,n))
    open(2, FILE='datos.dat')
    call hilbert(n, mat)
    do i = 1, n
        do j = 1, n
            write(2,'(F13.10)', ADVANCE='no') mat(i, j)
        enddo
        write(2,'(A)', ADVANCE='yes')' '
    enddo
    
    contains
    subroutine hilbert(n, hil)
    implicit none
    integer,intent(in) :: n
    integer i, j
    real(8),intent(out) :: hil(n,n)
    do i = 1, n
        do j = 1, n
            hil(i, j) = 1. / (i + j - 1.)
        enddo
    enddo
    end subroutine hilbert
end program name