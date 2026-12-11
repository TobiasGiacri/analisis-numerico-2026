program diag
    implicit none
    contains
    function estrictDiag(mat, n)
        implicit none
        integer n, i, j
        real(8) mat(n,n), suma
        logical res, estrictDiag

        res = .true.
        i = 1
        suma = 0
        do while((i < n) .and. (suma < abs(mat(i, i))))
            suma = 0
            j = 1
            do while(j < n)
                suma = suma + abs(mat(i, j))
                j = j + 1
            enddo
            suma = suma - abs(mat(i, i))
            i = i + 1
        enddo
        if (i < n) then
            res = .false.
        endif
        estrictDiag = res
    end function estrictDiag
end program diag