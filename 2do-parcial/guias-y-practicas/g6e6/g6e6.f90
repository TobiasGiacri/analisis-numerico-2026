program g6e5
	use metodosADF
    implicit none
    real(8), dimension(5) :: X, Y
    real(8), allocatable :: P(:)
    
    X = [0.1,0.2,0.3,0.4,0.5]
    Y = [1.302,1.616,1.954,2.328,2.750]
    
    call NwAscDesc(X,Y,P)
    open(2, FILE = 'datos.txt')
    call Escribe(P, X, 2,.False.)
    close(2)
end program


