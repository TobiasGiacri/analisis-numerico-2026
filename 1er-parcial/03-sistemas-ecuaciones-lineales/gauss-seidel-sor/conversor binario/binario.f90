program binary

    use iso_fortran_env
    implicit none
    integer(kind=int64) :: n
    character(len=64) :: bin_representation
    read(*, *) n
    write(bin_representation, fmt='(B0)') n
    write(*, *) len_trim(bin_representation), trim(bin_representation)

end program binary
