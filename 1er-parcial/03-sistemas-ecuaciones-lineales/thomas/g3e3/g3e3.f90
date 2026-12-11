program g3e3
	use SEL
	implicit none
	real(8), dimension(1:10,1:10) :: Mat = 0
	real(8), dimension(1:10,1) :: TermInd
	real(8), dimension(1:10) :: UD,DC,LD
	integer i,rango
	
	rango = size(Mat, dim = 1)
	
	do i=1,rango
		if (i == 1) then
			Mat(i,i+1) = 1
			Mat(i,i) = 4
		else if (i == rango) then
			Mat(i,i) = 4
			Mat(i,i-1) = 1
		else
			Mat(i,i+1) = 1
			Mat(i,i) = 4
			Mat(i,i-1) = 1
		end if
	end do
	
	TermInd(1,:) = 10
	TermInd(2,:) = 20
	TermInd(3,:) = 30
	TermInd(4,:) = 10
	TermInd(5,:) = 5
	TermInd(6,:) = 5
	TermInd(7,:) = 10
	TermInd(8,:) = 30
	TermInd(9,:) = 20
	TermInd(10,:) = 10
	
	do i=1,rango
		if (i == 1) then
			UD(i) = Mat(i,i+1)
			DC(i)	= Mat(i,i)
			LD(i) = 0
		else if (i == rango) then
			UD(i) = 0
			DC(i)	= Mat(i,i)
			LD(i) = Mat(i,i-1)
		else
			UD(i) = Mat(i,i+1)
			DC(i)	= Mat(i,i)
			LD(i) = Mat(i,i-1)
		end if
	end do
	
	call Thomas(UD,DC,LD,TermInd)
	
end program
