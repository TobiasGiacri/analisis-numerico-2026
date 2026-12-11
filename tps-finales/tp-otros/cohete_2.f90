Program TrabajoFinal

  real(8), parameter :: G=6.674, MT=59720., ML=734.9, RT=6371., DTL=384400., m=0.000000000000029, w=0.0000026
  integer, parameter:: cantec=4
  real(8), dimension(0:cantec)::v
  real(8) h,xluna,xc,yc,vinicial
  integer t
  t=0
  vinicial=11.186 !velocidad de escape
  v(0)=0.; v(1)=RT; v(2)=0.524; v(3)=m*vinicial; v(4)=m*v(1)*vinicial !angulo inicial 30 grados
  h=1000
  xluna=DTL
  
  open(unit=2,file='movimientoluna.txt',status='replace') 
  open(unit=9,file='movimientocohete.txt',status='replace')
  xc=v(1)*cos(v(2))
  yc=v(1)*sin(v(2)) 
  write(9,'(2f20.5)')xc,yc
  t=0
  do while (abs(xluna-xc)<0.001 .and. abs(mov(xluna)-yc)<0.001 .or. t<=200)
    write(2,*)xluna,mov(xluna)
    call rk4(v,h)
    xc=v(1)*cos(v(2))
    yc=v(1)*sin(v(2))
    write(9,'(2f20.5)')xc,yc
    xluna=xluna-h
    t=t+1
  end do  
  close(2)
  close(9)
  
  open(unit=2,file='procerk4.p',status='replace')
  write(2,'(A)',advance='no')'plot [-500000:500000][-500000:500000] "movimientoluna.txt"'
  write(2,'(A)',advance='no')' using 1:2 title "Luna" with lines lt 8 lw 2,'
  write(2,'(A)',advance='no')' "movimientocohete.txt" title "cohete" with lines lt 7 lw 2, '
  write(2,'(A)')'"inicial.txt" title "Posiciones iniciales" with circles lt 4 lw 2'
  
  call system("gnuplot -persist 'procerk4.p'")
  
contains

function mov(x)
  real(8) x,mov
  mov=sqrt(DTL**2-x**2)
end function

function f(v)
  real(8), dimension(0:cantec):: v, f
  f(0)=1.
  f(1)=v(3)/m
  f(2)=v(4)/(m*v(1)**2)
  f(3)=(v(4)**2)/(m*v(1)**3)-G*m*MT/(v(1)**2)
  f(3)=f(3)-G*m*ML*(v(1)-DTL*cos(v(2)-w*v(0)))/(sqrt((v(1)**2)+DTL**2-2*v(1)*DTL*cos(v(2)-w*v(0))))**3
  f(4)=(-G*m*ML*v(1)*DTL*sin(v(2)-w*v(0)))/(sqrt((v(1)**2)+DTL**2-2*v(1)*DTL*cos(v(2)-w*v(0))))**3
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
