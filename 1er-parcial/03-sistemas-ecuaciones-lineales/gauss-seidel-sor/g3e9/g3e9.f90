program g3e9
	use SEL
	implicit none
	real(8), dimension(1:6,1:6) :: Mat
	real(8), dimension(1:6,1) :: TermInd,X=0
	real(8), allocatable :: MatAmp(:,:)
	real(8) tol
	integer maxIter,rango,rangoAmp,i,j
	
	tol = 0.000005
	maxIter = 100
	
	Mat(1,1)=4.
	Mat(1,2)=-2.
	Mat(1,3)=0.
	Mat(1,4)=-1.
	Mat(1,5)=0.
	Mat(1,6)=0.
	
	Mat(2,1)=1.
	Mat(2,2)=4.
	Mat(2,3)=-1.
	Mat(2,4)=0.
	Mat(2,5)=1.
	Mat(2,6)=0.
	
	Mat(3,1)=0.
	Mat(3,2)=1.
	Mat(3,3)=4.
	Mat(3,4)=0.
	Mat(3,5)=0.
	Mat(3,6)=-1.
	
	Mat(4,1)=-1.
	Mat(4,2)=0.
	Mat(4,3)=0.
	Mat(4,4)=4.
	Mat(4,5)=-1.
	Mat(4,6)=0.
	
	Mat(5,1)=0.
	Mat(5,2)=-1.
	Mat(5,3)=0.
	Mat(5,4)=-1.
	Mat(5,5)=1.
	Mat(5,6)=-1.
	
	Mat(6,1)=0.
	Mat(6,2)=0.
	Mat(6,3)=-1.
	Mat(6,4)=0.
	Mat(6,5)=-1.
	Mat(6,6)=4.
	
	TermInd(1,1) = 0.
	TermInd(2,1) = 5.
	TermInd(3,1) = 0.
	TermInd(4,1) = 6.
	TermInd(5,1) = -2.
	TermInd(6,1) = 6.
	
	call CreaMatrizAmpliada(Mat,TermInd,MatAmp)
	call DiagonalDom(MatAmp)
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
    TermInd(5,1) = MatAmp(5,rangoAmp)
    TermInd(6,1) = MatAmp(6,rangoAmp)
	deallocate(MatAmp)
	call GaussSeidel(Mat,TermInd,X,tol,maxIter)
end program
