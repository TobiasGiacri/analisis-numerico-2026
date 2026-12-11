program factorial
    implicit none
    
    integer n, fibo, i
    n = 5
    fibo = 1
    do i = 1, n, 1
        fibo = i * fibo
    end do
    print *, fibo
    
end program factorial