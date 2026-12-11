Program runge6
  integer, parameter:: cantec=4
  real(8), parameter:: tol=0.005
  real(8), dimension(0:cantec)::v,erro
  real(8) h,xf
  xf=10
  v(0)=0.; v(1)=2.; v(2)=0.; v(3)=1.; v(4)=0.
  h=0.1
  open(unit=9,file='rk6.txt',status='replace')
  write(9,'(5f10.5)')v
  do while (v(0)<=xf)
    call rk6(v,h,erro)
    call corrigeh(h,erro)
    write(9,'(5f10.5)')v
  end do
  close(9)
  open(unit=2,file='proceuler.p',status='replace')
  write(2,'(A)',advance='no')'plot [0:10][-4:4] "rk6.txt" using 1:2 with lines lt 3 lw 2, '
  write(2,'(A)',advance='no')'"rk6.txt" using 1:3 with lines lt 7 lw 2, "rk6.txt" using 1:4 with lines lt 5 lw 2, '
  write(2,'(A)')'"rk6.txt" using 1:5 with lines lt 6 lw 2'
  call system("gnuplot -persist 'proceuler.p'")
contains
function f(v)
  real(8), dimension(0:cantec):: v, f
  f(0)=1.
  f(1)=v(2)
  f(2)=(-1.*v(2)+1.*v(4)-5.*v(1)+5.*v(3))/1.
  f(3)=v(4)
  f(4)=(-1.*v(4)+1.*v(2)-5.*v(3)+5.*v(1)-5.*v(3))/0.05
end function
subroutine rk6(v,h,erro)
  real(8), dimension(0:cantec)::v,k1,k2,k3,k4,k5,k6,erro
  real(8) h
  k1=h*f(v)
  k2=h*f(v+k1/4.)
  k3=h*f(v+(3.*k1+9.*k2)/32.)
  k4=h*f(v+(1932.*k1-7200.*k2+7296.*k3)/2197.)
  k5=h*f(v+439.*k1/216.-8.*k2+3680.*k3/513.-845.*k4/4104.)
  k6=h*f(v-8.*k1/27.+2.*k2-3544.*k3/2565.+1859.*k4/4104.-11.*k5/40.)
  v=v+(25.*k1/216.+1408.*k3/2565.+2197.*k4/4104.-k5/5.)
  erro=k1/360.-128.*k3/4275.-2197.*k4/75240.+k5/50.+2.*k6/55.
end subroutine
subroutine corrigeh(h,erro)
  real(8), dimension(0:cantec)::erro
  real(8) h,a
  if (tol>=erro(cantec)) then
    a=0.2
  else
    a=0.22
  end if    
  h=h*(abs(tol/maxval(abs(erro))))**a
end subroutine  
end program    
