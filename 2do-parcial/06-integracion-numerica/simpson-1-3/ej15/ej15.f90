program ej15
implicit none
	real(8),dimension(1:9)::y
	y=[0.,2.122,3.0244,3.2568,3.1399,2.857,2.514,2.1369,1.8358]
	write(*,*)"trapecios h=0.4",trapecios(y,0.4,9)
	write(*,*)"trapecios h=0.1",trapecios(y,0.1,9)
contains
function trapecios(y,h,n)
	real(8),intent(in),dimension(:)::y
	integer,intent(in)::n
	real::h
	real(8)::trapecios
	trapecios=h/2.*(y(1)+2*sum(y(2:n-1))+y(n))
end function

end program
