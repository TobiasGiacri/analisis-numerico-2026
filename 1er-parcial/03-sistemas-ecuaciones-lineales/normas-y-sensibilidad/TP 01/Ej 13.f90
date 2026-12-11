program normas
    implicit none
    contains
    function normaVec(vec, n)
        implicit none
        integer n
        real(8) vec(n), normaVec
        normaVec = MAXVAL(vec,n)
    endfunction normaVec

    function normaMat(mat, n)
        implicit none
        integer n, i
        real(8) mat(n, n), sumaMat, normaMat, max
        mat = ABS(mat)
        do i = 1, n
            sumaMat = SUM(mat(i, :), n)
            if (sumaMat > max) then
                max = sumaMat
            endif
        enddo
        normaMat = max
    endfunction normaMat
endprogram normas