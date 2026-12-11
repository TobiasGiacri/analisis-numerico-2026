Program rungrkutta
  real(8), parameter :: G=0.0000000000667, MT=56720000, ML=734900, RT=6371000, DTL=390771000
  integer, parameter:: cantec=9
  real(8), dimension(0:cantec)::v
  real(8) h,xf,xluna
  integer t
  xf=10
  v(0)=0.; v(1)=2.; v(2)=0.; v(3)=1.; v(4)=0.; v(5)=0.; v(6)=2.; v(7)=0.; v(8)=1.; v(9)=0.
  h=0.1
  x=0
  open(unit=2,file='movimientoluna.txt',status='repĺace')
  do t=0,30
    write(2,*)x,mov(x)
    x=x+h
  end do  
  close(2)
  open(unit=9,file='rk4.txt',status='replace')
  write(9,'(5f10.5)')v
  do while (v(0)<=xf)
    call rk4(v,h)
    write(9,'(5f10.5)')v
  end do
  close(9)
  open(unit=2,file='procerk4.p',status='replace')
  write(2,'(A)',advance='no')'plot "movimientoluna.txt" using 1:2 with lines lt 3 lw 2'
  call system("gnuplot -persist 'procerk4.p'")
contains
function mov(x)
  real(8) x,mov
  mov=sqrt(DTL**2-x**2)
end function
function f(v)
  real(8), dimension(0:cantec):: v, f
  f(0)=1.
  f(1)=v(2)
  f(2)=(-1.*v(2)+1.*v(4)-5.*v(1)+5.*v(3))/1.
  f(3)=v(4)
  f(4)=(-1.*v(4)+1.*v(2)-5.*v(3)+5.*v(1)-5.*v(3))/0.05
end function
subroutine rk4(v,h)
  real(8), dimension(0:cantec)::v,k1,k2,k3,k4
  real(8) h
  k1=h*f(v)
  k2=h*f(v+k1/2.)
  k3=h*f(v+k2/2.)
  k4=h*f(v+k3)
  v=v+(k1+2.*k2+2.*k3+k4)/6.
end subroutine 
end program
