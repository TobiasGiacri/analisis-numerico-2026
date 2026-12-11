program g3e5
	use SEL
	implicit none
	
	real(8), dimension(1:3,1:3) :: Mat
	real(8), dimension(1:3,1) :: TermInd,TermInd2
	real(8), dimension(1:3) :: x,xp
	real(8) aux
	Mat(1,1) = 6.0
	Mat(1,2) = 6.0
	Mat(1,3) = 3.00001
	Mat(2,1) = 10.0
	Mat(2,2) = 8.0
	Mat(2,3) = 4.00003
	Mat(3,1) = 6.0
	Mat(3,2) = 4.0
	Mat(3,3) = 2.00002
	
	TermInd(1,1) = 30.00002
	TermInd(2,1) = 42.00006
	TermInd(3,1) = 22.00004
	
	TermInd2(1,1) = 30.
	TermInd2(2,1) = 42.
	TermInd2(3,1) = 22.
	
	x(1) = 1.0
	x(2) = 3.0
	x(3) = 2.0


	xp(1) = 1.0
	xp(2) = 4.0
	xp(3) = 0.0	
	aux = CotaErrorRel(Mat,Mat,TermInd,TermInd2)
	
	write(*,'(A,F20.5)')'La cota de error relativo es:',aux
	
	aux = NormaMV(x-xp)/NormaMV(x)
	
	write(*,'(A,F20.5)')'El error relativo es:',aux
end program
