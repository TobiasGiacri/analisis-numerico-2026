program fibonacci
    implicit none
    
    integer n, fibo1, fibo2, aux, i
    n = 5
    fibo1 = 0
    fibo2 = 1
    do i = 0, n - 1, 1
        print *, fibo1
        aux = fibo2
        fibo2 = fibo1 + fibo2
        fibo1 = aux
    end do
    
end program fibonacci