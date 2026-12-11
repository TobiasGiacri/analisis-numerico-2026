program EJ7

implicit none
    real(8) h
    integer,parameter:: cantEc=2
    real(8) vi(cantEc)
    integer itermax
    
    h=0.1
    itermax=10
    write (*,*) 'ingrese condiciones iniciales para x y luego para y'
    read*, vi(1),vi(2)     !condiciones iniciales   
    call RungekuttaF(vi,h,itermax)
       
   contains
      
   function vd(v)
     real(8),DIMENSION(cantEc):: vd,v
     vd(1)=1.0    !SIEMPRE
     vd(2)=-v(1)*v(2)+4*v(1)/v(2)
   end function
   
   
   Subroutine RungekuttaF (vi,h,itermax)
     real(8),dimension (cantEc)::vi,v,k1,k2,k3,k4,k5,k6,e
     real(8) h
     integer itermax,iter
     
     open (unit=2,file='valorderivada.dat',status='replace')
     v=vi
     write(2,'(2F10.5)')vi
     write(*,'(I5,2F10.6)')0,vi,0
       do iter=1,itermax
         k1=h*vd(v)
         k2=h*vd(v+k1/4.0)
         k3=h*vd(v+(3.0*k1+9.0*k2)/32.0)
         k4=h*vd(v+(1932.0*k1-7200.0*k2+7296.0*k3)/2197.0)
         k5=h*vd(v+439.0*k1/216.0-8.0*k2+3680.0*k3/513.0-845.0*k4/4104.0)
         k6=h*vd(v-8.0*k1/27.0+2.0*k2-3544.0*k3/2565.0+1859.0*k4/4104.0-11.0*k5/40.0)
         v=v+(25.0*k1/216.0+1408.0*k3/2565.0+2197.0*k4/4104.0-k5/5.0)
         e=k1/360.0-128.0*k3/4275.0-2197.0*k4/75240.0+k5/50.0+2.0*k6/55.0
         write (2,'(I5,3F10.6)')iter,v,e(2)
         write (*,'(2F10.5)')v
       end do  
     close (2,status='keep')  

   end subroutine 
   
end program EJ7
