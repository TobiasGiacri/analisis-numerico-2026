program ej10a
    use metodosADF
    implicit none
    real(8), dimension(7) :: X, Y
    real(8), allocatable :: P(:)
	
	X = [-1.,-0.5,-0.199,0.,0.199,0.5,1.]
	Y = [0.,0.,5.,5.,5.,0.,0.]
    call Lagrange(X, Y, P)
    open(3, FILE = 'datosss.txt')
    call Escribe(P, X, 3, .False.)
    close(3)
end program ej10a
