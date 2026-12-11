program G1X8

implicit none

integer :: mat(8,2)
integer :: n, m, maxM, suma
maxM = 0
do n = 1, 2
  suma = 0
  do m = 1, 2
    if (mat(n,m)<0) then
      suma = suma + (-1)*mat(n,m)
    else
      suma = suma + mat(n,m)
    end if
  end do
  if (suma > maxM) then
    maxM = suma
  end if
end do
write (*,'(A25,I5)') "La norma de la matriz es ",maxM
end program G1X8
