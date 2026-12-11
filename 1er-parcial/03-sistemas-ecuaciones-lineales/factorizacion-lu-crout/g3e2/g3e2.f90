program g3e2
	use SEL
	implicit none
	real(8), dimension(1:4,1:4) :: Mat = 0
	real(8), dimension(1:4,1) :: TermInd,Sol
	integer i,rango
	
	Mat(1,1) = 2
    TermInd(1,1) = 3
    Mat(2,1) = 1
    Mat(2,2) = 1.5
    TermInd(2,1) = 4.5
    Mat(3,2) = -3
    Mat(3,3) = 0.5
    TermInd(3,1) = -6.6
    Mat(4,1) = 2
    Mat(4,2) = -2
    Mat(4,3) = 1
    Mat(4,4) = 1
    TermInd(4,1) = 0.8
    
	Sol = SolCrout(Mat,TermInd)
	
	rango = size(Sol, dim = 1)
	do i=1, rango
		Write(*,'(A,I5,A,F10.6)')'i=',i,'  xi:',Sol(i,:)
	enddo
end program
