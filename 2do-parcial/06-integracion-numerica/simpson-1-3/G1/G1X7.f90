program G1X7

implicit none

integer array(0:9)
integer i, maxi
array(0) = -20
array(1) = 1
array(2) = -22
array(3) = 7
array(4) = -32
array(5) = 14
array(6) = -120
array(7) = 2
array(8) = 9
array(9) = -10

maxi= array(0)
i = 1
do while ( i <= 9 )
  if (array(i) < 0) then
    if (((-1)*array(i)) > (-1)*maxi) then
       maxi = array(i)
    end if
  else
    if (array(i) > (-1)*maxi) then
      maxi = array(i)
    end if
   end if
  i = i + 1
end do
write ( *,'(A25,I5)') "La norma de un vector es ",maxi !preguntar
end program G1X7
