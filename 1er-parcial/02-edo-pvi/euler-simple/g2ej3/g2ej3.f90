program Ej3
  implicit none
    real(8) h,n,i,x,y
    integer,parameter:: cantEc=2
    real(8) v(cantEc)
    integer itermax
    
    h=0.05
    itermax=10
    write (*,*) 'ingrese condiciones iniciales para x y luego para y'
    read*, v(1),v(2)     !condiciones iniciales
    
     open (unit=2,file='solanalitica.dat')
     n=0.5
     i=0.05
     x=0
     do while (i<n)
       
        y=(exp(2*x)+1)/(2*exp(3*x))
        write (2,'(2F30.9)') x,y
        x=i
        i=i+0.001
     end do     
     close (2,status='keep')
     
    
    call EulerSimple(v,h,itermax)
    call system ("C:\gnuplot\bin\gnuplot.exe -persist script.p ") 
    
   contains
      
   function vd(v)
     real(8),DIMENSION(cantEc):: vd,v
     vd(1)=1.0    !SIEMPRE
     vd(2)=exp(-v(1))-3*v(2)
   end function
   
   function fexacta(x)
      real(8) x,fexacta
      fexacta=(exp(2*x)+1)/(2*exp(3*x))
   end function
   
   Subroutine EulerSimple (v,h,itermax)
     real(8),dimension (cantEc)::v
     real(8) h,error
     integer itermax,iter
     
     open (unit=2,file='valorderivada.dat',status='replace')
     write(2,'(2F10.5)')v
     write(*,'(2F10.5)')v
       do iter=1,itermax
         v=v+h*vd(v)
         write (2,'(2F10.5)')v
         error=fexacta(v(1))-v(2)
         write (*,'(3F10.5)')v,error
       end do  
     close (2,status='keep')  
   
   end subroutine EulerSimple
   
end program Ej3
