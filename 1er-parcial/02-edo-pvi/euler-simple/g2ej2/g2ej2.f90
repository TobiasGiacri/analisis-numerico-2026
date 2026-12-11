program Ej2
  implicit none
    real h
    integer,parameter:: cantEc=2
    real vi(cantEc)
    integer itermax
    
    h=0.001
    itermax=90
    write (*,*) 'ingrese condiciones iniciales para x y luego para y'
    read*, vi(1),vi(2)     !condiciones iniciales
    
    
    call EulerSimple(vi,h,itermax)
   
   contains
      
   function vd(V)
     real vd(cantEc)
     real V(cantEc)
     vd(1)=1.0
     vd(2)=-20*v(2)+7*exp(-0.5*v(1))
   end function
   
   function fexacta(x)
      real x,fexacta
      fexacta=5*exp(-20*x)+7*(exp(-0.5*x)-exp(-20*x))/19.5
   end function
   
   Subroutine EulerSimple (vi,h,itermax)
     real vi(cantEc),V(cantEc)
     real h,error
     integer itermax,iter
     
     open (unit=2,file='valorderivada.dat',status='replace')
     v=vi
     write(2,'(2F10.5)')vi
     write(*,'(2F10.5)')vi
       do iter=1,itermax
         v=v+h*vd(v)
         write (2,'(2F10.5)')v
         error=fexacta(v(1))-v(2)
         write (*,'(3F10.5)')v,error
       end do  
     close (2,status='keep')
     
     call system ("C:\gnuplot\bin\gnuplot.exe -persist script.p ")
   end subroutine EulerSimple
   
end program Ej2
