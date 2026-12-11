Program rk4c
  integer, parameter:: cantec=1,n=3 !n= CANTIDAD DE SECCIONES
  real(8), parameter:: tol=0.005!,fa=-8.,fb=-10.,xa=0.,xb=5.,xr1=1.,xr2=4.,lcarga=3.,carga=-15.
  !xr1 y xr2 posición donde se encuentran los apoyos
  !lcarga longitud de la carga
  !YA ESTAN PUESTOS LOS SIGNOS EN BASE HACIA DONDE APUNTA LA FUERZA, TOMANDO UN "Y" POSITIVO HACIA ARRIBA
  real(8), dimension(0:cantec)::v
  real(8), dimension (1:n+2)::m 
  real(8), dimension (1:n+1)::c
  ! M:VECTOR DE MOMENTOS  C: VECTOR DE CORTANTES
  real(8) h,xf,erro,r1,r2
  integer op
  
  
  
  write(*,*)'Se tiene como dato a las reacciones?? Ingrese 1 en caso negativo o 2 en caso positivo'
  read(*,*)op
  select case(op)
      case(1) 
        call reacciones(r1,r2)
      case(2)
        write(*,*)'Ingrese los valores de las reacciones de apoyo'
        read(*,*) r1,r2
  end select 
  
  write(*,*)r1,r2
  call generavectores(m,c,r1,r2)
  write(*,'(4F8.3)')c
  write(*,'(5F8.3)')m
  
  xf=5
  v(0)=0.; v(1)=1.;
  h=0.1! tiene que haber al menos un h de prueba
  open(unit=9,file='rk4.txt',status='replace')
  write(9,'(2f10.5)')v
  erro=2.*tol 
  do while (v(0)<=xf)
    call rk4(v,h)
    write(9,'(2f10.5)')v
    call rktol(v,h,erro)
  end do
  close(9)
  open(unit=2,file='procerk4.p',status='replace')
    write(2,'(A)',advance='no')'plot [0:5][0:10] "rk4.txt" using 1:2 with lines lt 5 lw 4, '
  call system("C:\gnuplot\bin\gnuplot.exe -persist procerk4.p")
contains
function f(v)
  real(8), dimension(0:cantec):: v, f
  f(0)=1.
  f(1)=(-v(1)/1.+(v(0))**2.)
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
      h=h/2.!No es tan necesario hacer el else de este if(que sería hacer h=2.*h)  
    end if
  end do
end subroutine  
subroutine reacciones(r1,r2)
   real(8)  pivote,sumafuerza,r1,r2
   real(8), parameter:: fa=-8.,fb=-10.,xa=0.,xb=5.,xr1=1.,xr2=4.,lcarga=3.,carga=-15.
   write(*,*)'Ingrese donde se encuentra el pivote para calcular los momentos y asi las reacciones'
   read(*,*) pivote
   !TOMO SENTIDO ANTIHORARIO
   !SUMATORIA DE FUERZAS= R1+R2-carga-fb-fa
   sumafuerza=-(carga+fb+fa)
   !R1=33-R2
   r2=-1*(-fa*(abs(pivote-xa))-sumafuerza*(abs(pivote-xr1))+fb*(abs(pivote-xb)))/(abs(pivote-xr2)+abs(pivote-xr1))
   r1= sumafuerza-r2
   !PARA CALCULAR LAS REACCIONES HAY QUE USAR LA SUMATORIA DE FUERZAS Y LAS DE MOMENTOS
end subroutine
subroutine generavectores(m,c,r1,r2)
   real(8) xm1,xm2,r1,r2
   real(8), parameter:: fa=-8.,xr1=1.,xr2=4.,lcarga=3.,carga=-15.,ltotal=5.
   real(8), dimension (1:n+2)::m 
   real(8), dimension (1:n+1)::c
   !xm1 y xm2 son las distancias que hay que calcular en el medio (que no eran dato)
   c(1)=fa
   c(2)=r1+c(1)
   c(3)=c(2)+carga
   c(4)= r2 +c(3)
   !-----------------------------
   m(1)=0.
   m(2)= m(1)+(xr1*c(1))
   xm1=c(2)/(abs(carga)/lcarga)
   xm2=lcarga-xm1
   m(3)= m(2)+((xm1*c(2))/2.)
   m(4)= m(3)+((xm2*c(3))/2.)
   m(5)= m(4)+((ltotal-xr2)*c(4))
   !ESTOS CALCULOS SERÍAN LOS DEL VIDEO DE YOUTUBE PERO GENERALIZADOS
 end subroutine  
   
  


end program

