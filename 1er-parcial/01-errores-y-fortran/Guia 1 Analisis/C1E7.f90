Program normavec
real vec(4),max
integer i
vec=0
max=0
do i=1,4
  read(*,*)vec(i)
  if (max<vec(i)) then
    max=vec(i)
  end if  
end do  
write(*,*)max
end program
