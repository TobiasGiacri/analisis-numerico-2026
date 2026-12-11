program EJ4

implicit none
    real(8) h
    integer,parameter:: cantEc=2
    real(8) vi(cantEc)
    integer itermax
    
    h=0.25
    itermax=4
    write (*,*) 'ingrese condiciones iniciales para x y luego para y'
    read*, vi(1),vi(2)     !condiciones iniciales
   
    call EulerModificado(vi,h,itermax)
   
    
    
   contains
      
   function vd(v)
     real(8),DIMENSION(cantEc):: vd,v
     vd(1)=1.0    !SIEMPRE
     vd(2)=-v(1)*v(2)+(4*v(1)/v(2))
   end function
   
   
   Subroutine EulerModificado (vi,h,itermax)
     real(8),dimension (cantEc)::vi,v,vp
     real(8) h
     integer itermax,iter
     
     open (unit=2,file='valorderivada.dat',status='replace')
     v=vi
     write(2,'(2F10.5)')vi
     write(*,'(2F10.5)')vi
     vp=vd(v)
       do iter=1,itermax
         v=v+h*(vp+vd(v+h*vp))/2.0
         write (2,'(2F10.5)')v
         write (*,'(2F10.5)')v
       end do  
     close (2,status='keep')  
    call system ("C:\gnuplot\bin\gnuplot.exe -persist script.p ") 
   end subroutine EulerModificado
   
end program EJ4
