Program eeuulleerr
  real(8) x,y,h,xf,yp
  xf=3.
  x=1.; y=-2.
  h=0.5
  open(unit=9,file='puntoa.txt',status='replace')
  write(9,'(2f10.5)')x,y
  do while (x<=xf)
    yp=y+h*f(x,y)
    y=y+h*(f(x,y)+f(x+h,yp))/2.
    x=x+h
    write(9,'(2f10.5)')x,y
  end do
  close(9)
  xf=1.
  x=0.; y=1.
  h=0.25
  open(unit=9,file='puntob.txt',status='replace')
  write(9,'(2f10.5)')x,y
  do while (x<=xf)
    yp=y+h*ff(x,y)
    y=y+h*(ff(x,y)+ff(x+h,yp))/2.
    x=x+h
    write(9,'(2f10.5)')x,y
  end do
  close(9)
  open(unit=2,file='eulermod4.p',status='replace')
  write(2,'(A)')'plot [0:3][-2:2] "puntoa.txt" using 1:2 with lines lt 3 lw 3, "puntob.txt" using 1:2 with lines lt 7 lw 3'
  call system("gnuplot -persist 'eulermod4.p'")
contains
function f(x,y)
  real(8) x,y,f
  f=(y*y+y)/x
end function
function ff(x,y)
  real(8) x,y,ff
  ff=-x*y+4*x/y
end function
end program    
