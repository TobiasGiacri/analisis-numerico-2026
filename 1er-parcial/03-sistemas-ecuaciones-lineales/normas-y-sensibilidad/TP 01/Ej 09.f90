program valores
    implicit none
    real(8) x
    integer i
    i = 1
    x = 15.8
    open(2, FILE='valores.dat')
    write(2, '(I1, F8.3, 3F10.5)') i, x, sin(x), cos(x), tan(x)
end program valores