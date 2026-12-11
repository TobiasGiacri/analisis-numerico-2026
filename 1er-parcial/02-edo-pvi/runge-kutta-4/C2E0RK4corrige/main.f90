Program rk4c
  integer, parameter:: cantec=4
  real(8), parameter:: tol=0.005
  real(8), dimension(0:cantec)::v
  real(8) h,xf,erro
  xf=10
  v(0)=0.; v(1)=2.; v(2)=0.; v(3)=1.; v(4)=0.
  h=0.1
  open(unit=9,file='rk4.txt',status='replace')
  write(9,'(5f10.5)')v
  erro=2.*tol 
  do while (v(0)<=xf)
    call rk4(v,h)
    write(9,'(5f10.5)')v
    call rktol(v,h,erro)
  end do
  close(9)
  open(unit=2,file='procerk4.p',status='replace')
    write(2,'(A)',advance='no')'plot [0:10][-4:4] "rk4.txt" using 1:2 with lines lt 3 lw 2, '
    write(2,'(A)',advance='no')'"rk4.txt" using 1:3 with lines lt 7 lw 2, "rk4.txt" using 1:4 with lines lt 5 lw 2, '
    write(2,'(A)')'"rk4.txt" using 1:5 with lines lt 6 lw 2'
  call system("gnuplot -persist 'procerk4.p'")
contains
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
subroutine rktol(v,h,erro)
  real(8), dimension(0:cantec)::v,v1,v2
  real(8) erro,h
  v1=v; v2=v
  do while (erro>tol)
    call rk4(v1,h)
    call rk4(v2,h/2.)
    call rk4(v2,h/2.)
    erro=maxval(abs(v1-v2))
    if (erro>tol) then
      h=h/2.  
    end if
  end do
end subroutine  
end program
