Program eeuulleerr
  integer, parameter :: cantec=4
  real(8),dimension (0:cantec) :: v
  real(8) h,xf
  xf=2.5
  v(0)=0.; v(1)=0.; v(2)=0.; v(3)=0.;v(4)=0.
  h=0.05
  open(unit=9,file='rk4.txt',status='replace')
  write(9,'(5f20.5)')v
  do while (v(0)<=xf)
    call euler(v,h)
    write(9,'(5f20.5)')v
  end do
  close(9)
  open(unit=2,file='procerk4.p',status='replace')
  write(2,'(A)',advance='no')'plot [0:2.5][-1:1] "rk4.txt" using 1:2 with lines lt 3 lw 2, '
  write(2,'(A)',advance='no')'"rk4.txt" using 1:3 with lines lt 7 lw 2, "rk4.txt" using 1:4 with lines lt 5 lw 2, '
  write(2,'(A)')'"rk4.txt" using 1:5 with lines lt 6 lw 2'
  call system("gnuplot -persist 'procerk4.p'")
contains
function f(v)
  real(8), dimension(0:cantec):: v, f
  f(0)=1.
  f(1)=v(2)
  f(2)=(sin(3*v(0))+v(3)/0.001-v(1)/0.001)/10
  f(3)=v(4)
  f(4)=(v(1)/0.001-v(3)/0.001-v(4)*1000)/20
end function
subroutine euler(v,h)
  real(8),dimension (0:cantec) :: v
  real(8) h
  v=v+h*f(v)
end subroutine  
end program    
