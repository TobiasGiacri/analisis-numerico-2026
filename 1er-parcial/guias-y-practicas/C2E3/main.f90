Program eeuulleerr
  real(8) x,y,h,xf
  xf=0.6
  x=0.; y=1.
  h=0.1
  open(unit=9,file='puntoa.txt',status='replace')
  write(9,'(2f10.5)')x,y
  do while (x<xf)
    y=y+h*f(x,y)  
    x=x+h
    write(9,'(2f10.5)')x,y
  end do
  close(9)
  xf=1
  x=0.; y=1.
  h=0.1
  open(unit=9,file='puntob.txt',status='replace')
  write(9,'(2f10.5)')x,y
  do while (x<=xf)
    y=y+h*ff(x,y)
    x=x+h
    write(9,'(2f10.5)')x,y
  end do
  close(9)
  open(unit=2,file='punto3.p',status='replace')
  write(2,'(A)')'plot [0:1][0:6] "puntoa.txt" using 1:2 with lines lt 3 lw 3, "puntob.txt" using 1:2 with lines lt 4 lw 3'
  call system("gnuplot -persist 'punto3.p'")
contains
function f(x,y)
  real(8) x,y,f
  f=exp(-x)-3*y
end function
function ff(x,y)
  real(8) x,y,ff
  ff=x+y+x*y
end function
end program    
