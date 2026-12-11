Program eeuulleerr
  real(8) x,y,h,xf
  xf=0.2
  x=0.; y=5.
  h=0.1
  open(unit=9,file='puntoa.txt',status='replace')
  write(9,'(2f10.5)')x,y
  do while (x<=xf)
    y=y+h*f(x,y)
    x=x+h
    write(9,'(2f10.5)')x,y
  end do
  close(9)
  xf=0.09
  x=0.; y=5.
  h=0.01
  open(unit=9,file='puntob.txt',status='replace')
  write(9,'(2f10.5)')x,y
  do while (x<=xf)
    y=y+h*f(x,y)
    x=x+h
    write(9,'(2f10.5)')x,y
  end do
  close(9)
  xf=0.09
  x=0.; y=5.
  h=0.001
  open(unit=9,file='puntoc.txt',status='replace')
  write(9,'(2f10.5)')x,y
  do while (x<=xf)
    y=y+h*f(x,y)
    x=x+h
    write(9,'(2f10.5)')x,y
  end do
  close(9)
  xf=0.09
  x=0.; y=5.
  h=0.001
  open(unit=9,file='exacta.txt',status='replace')
  write(9,'(2f10.5)')x,y
  do while (x<=xf)
    y=5*exp((-20)*x)+7*(exp((-0.5)*x)-exp((-20)*x))/(19.5)
    x=x+h
    write(9,'(2f10.5)')x,y
  end do
  close(9)
  open(unit=2,file='scripunto.p',status='replace')
  write(2,'(A)',advance='no')'plot [0:0.2][-5:6] "puntoa.txt" using 1:2 with lines, "puntob.txt" using 1:2 with lines lt 2, '
  write(2,'(A)',advance='no')'"puntoc.txt" using 1:2 with lines lt 7, "exacta.txt" using 1:2 with lines'
  call system("gnuplot -persist 'scripunto.p'")
contains
function f(x,y)
  real(8) x,y,f
  f=-20*y+7*exp((-0.5)*x)
end function
end program    
