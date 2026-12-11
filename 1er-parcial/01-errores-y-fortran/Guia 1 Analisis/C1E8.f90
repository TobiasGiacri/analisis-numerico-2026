Program normamatriz

real mat(3,3),max,suma
integer i,j
max=0
do i=1,3
  suma=0
  do j=1,3
    read(*,*)mat(i,j)
    suma=suma+mat(i,j)
  end do
  if (suma>max) then  
    max=suma
  end if
end do
write(*,*)max
end program
