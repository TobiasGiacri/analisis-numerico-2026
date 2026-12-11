Program eeuulleerrmod
  integer, parameter :: cantec=4
  real(8),dimension (0:cantec) :: v
  real(8) h,xf
  xf=2.5
  v(0)=0.; v(1)=0.; v(2)=0.; v(3)=0.;v(4)=0.
  h=0.05
  open(unit=9,file='eulermodif.txt',status='replace')
  write(9,'(5f10.5)')v
  do while (v(0)<=xf)
    call eulermod(v,h)
    write(9,'(5f10.5)')v
  end do
  close(9)
  open(unit=2,file='proceulermodificado.p',status='replace')
  write(2,'(A)',advance='no')'plot [0:2.5][-0.05:0.05] "eulermodif.txt" using 1:2 with lines lt 3 lw 2, '
  write(2,'(A)',advance='no')'"eulermodif.txt" using 1:3 with lines lt 7 lw 2, "eulermodif.txt" using 1:4 with lines lt 5 lw 2, '
  write(2,'(A)')'"eulermodif.txt" using 1:5 with lines lt 6 lw 2'
  call system("gnuplot -persist 'proceulermodificado.p'")
contains
function f(v)
  real(8),dimension (0:cantec) :: v,f
  f(0)=1.
  f(1)=v(2)
  f(2)=(sin(3*v(0))+v(3)/0.001-v(1)/0.001)/10
  f(3)=v(4)
  f(4)=(v(1)/0.001-v(3)/0.001-v(4)*1000)/20
end function
subroutine eulermod(v,h)
  real(8),dimension (0:cantec) :: v,vp
  real(8) h
  vp=f(v)
  v=v+h*(vp+f(v+h*vp))/2.
end subroutine  
end program    
