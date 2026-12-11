program norma
    implicit none
    integer i, j, mat(5,5), max, suma
    max = -1
    do i = 1, 5
        suma = 0
        do j = 1, 5
            suma = suma + abs(mat(i,j))
        enddo
        if (max > suma) then
            max = suma
        endif
    enddo

end program norma