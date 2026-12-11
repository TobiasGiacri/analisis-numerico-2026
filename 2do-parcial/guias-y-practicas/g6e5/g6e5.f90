program g6e5
	use metodosADF
    implicit none
    real(8), dimension(5) :: X, Y
    real(8), allocatable :: P(:)
    
    X = [0.0,0.25,0.5,0.75,1.0]
    Y = [0.9162,0.8109,0.9631,0.5596,0.4055]
    
    call NwAscDesc(X,Y,P)
    open(2, FILE = 'datos.txt')
    call Escribe(P, X, 2,.False.)
    close(2)
end program
