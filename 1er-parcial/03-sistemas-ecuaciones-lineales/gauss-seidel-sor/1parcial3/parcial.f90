program parcial
	use SEL
	implicit none
	real(8), dimension(1:4,1:4) :: Mat
	real(8), dimension(1:4,1) :: TermInd,X=0
	real(8), allocatable :: MatAmp(:,:)
	real(8) tol,w
	integer maxIter,rango,rangoAmp,i,j
	tol = 0.0001
	maxIter = 1000
	w = 1.0
	
	Mat(1,1) = 0.3
	Mat(1,2) = 0.8
	Mat(1,3) = 0.4
	Mat(1,4) = 0.
	
	Mat(2,1) = 0.5
	Mat(2,2) = 0.25
	Mat(2,3) = 0.
	Mat(2,4) = 0.
	
	Mat(3,1) = 0.
	Mat(3,2) = 0.
	Mat(3,3) = 1.0
	Mat(3,4) = -3.0
	
	Mat(4,1) = 0.
	Mat(4,2) = 0.2
	Mat(4,3) = 1.0
	Mat(4,4) = 0.6
	
	TermInd(1,1) = 0.77
	TermInd(2,1) = 0.32
	TermInd(3,1) = -2.00
	TermInd(4,1) = -0.60
	
	!Fin metodo directo
	call CreaMatrizAmpliada(Mat,TermInd,MatAmp)
	call EDDcol(MatAmp)
	rango = size(Mat, dim = 1)
	rangoAmp = size(MatAmp, dim = 2)
	do i=1,rango
		do j=1,rango
			Mat(i,j) = MatAmp(i,j)
		end do
	end do
	TermInd(1,1) = MatAmp(1,rangoAmp)
    TermInd(2,1) = MatAmp(2,rangoAmp)
    TermInd(3,1) = MatAmp(3,rangoAmp)
    TermInd(4,1) = MatAmp(4,rangoAmp)
	deallocate(MatAmp)
	call GaussSeidel(Mat,TermInd,X,tol,maxIter)
end program
