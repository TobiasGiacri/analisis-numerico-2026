program g3e4
	use SEL
	implicit none
	real(8), dimension(1:4,1:4):: Mat,Residuo,Inv
	real(8), allocatable :: MatID(:,:)
	Mat(1,1) = 4.5556
	Mat(1,2) = 0.0345
	Mat(1,3) = 12.0009
	Mat(1,4) = -1.9987
	Mat(2,1) = 0.567
	Mat(2,2) = 1.3456
	Mat(2,3) = 1234.9
	Mat(2,4) = 34.5
	Mat(3,1) = 4.56
	Mat(3,2) = 0.1
	Mat(3,3) = 12.0
	Mat(3,4) = -2.0
	Mat(4,1) = 38.01
	Mat(4,2) = -3.67
	Mat(4,3) = 2.10
	Mat(4,4) = -3.0
	
	call CreaMatrizID(4,MatID)
	Inv = Inversa(Mat)
	Residuo = matmul(Mat,Inv) - MatID
	
	call imprimeMatriz(Residuo)
end program
