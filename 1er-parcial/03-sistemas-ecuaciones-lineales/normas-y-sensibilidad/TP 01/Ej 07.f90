program norma
    implicit none
    integer i, vec(5), max
    max = -1
    do i = 1, 5
        if (max > vec(i)) then
            max = abs(vec(i))
        endif
    enddo

end program norma