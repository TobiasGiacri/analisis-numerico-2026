program EJ5

implicit none
    real(8) h
    integer,parameter:: cantEc=2
    real(8) vi(cantEc)
    integer itermax
    
    h=0.1
    itermax=10
    write (*,*) 'ingrese condiciones iniciales para x y luego para y'
    read*, vi(1),vi(2)     !condiciones iniciales   
    call Rungekutta(vi,h,itermax)
       
   contains
      
   function vd(v)
     real(8),DIMENSION(cantEc):: vd,v
     vd(1)=1.0    !SIEMPRE
     vd(2)=-1.0/(1+(v(2)*v(2)))
   end function
   
   
   Subroutine Rungekutta (vi,h,itermax)
     real(8),dimension (cantEc)::vi,v,k1,k2,k3,k4
     real(8) h
     integer itermax,iter
     
     open (unit=2,file='valorderivada.dat',status='replace')
     v=vi
     write(2,'(2F10.5)')vi
     write(*,'(I5,2F10.6)')0,vi
       do iter=1,itermax
         k1=h*vd(v)
         k2=h*vd(v+k1/2.0)
         k3=h*vd(v+k2/2.0)
         k4=h*vd(v+k3)
         v=v+(k1+2.0*k2+2.0*k3+k4)/6.0
         write (2,'(I5,2F10.6)')iter,v
         write (*,'(2F10.5)')v
       end do  
     close (2,status='keep')  
    call system ("C:\gnuplot\bin\gnuplot.exe -persist script.p ") 
   end subroutine 
   
end program EJ5
