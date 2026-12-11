program Ej1
  implicit none
    real h,xf
    integer,parameter:: cantEc=2
    real v(cantEc)
    
    h=0.1
    write (*,*)'ingrese xf'
    read*,xf
    write (*,*) 'ingrese condiciones iniciales para x y luego para y'
    read*, v(1),v(2)     !condiciones iniciales
    
    call EulerSimple(v,h,xf)
   
   contains
   !siendo yp=x*y**(1/3)
   
   function vd(v)
     real,dimension(cantEc)::v,vd
     vd(1)=1.0
     vd(2)=v(1)*v(2)**(1/3.)
   end function
   
   Subroutine EulerSimple (v,h,xf)
     real v(cantEc)
     real h,xf
     
     open (unit=2,file='valor derivada')
       do while (v(1)<=xf)
         v=v+h*vd(v)
         write (2,'(2F10.5)')v
       end do  
     close (2)
   end subroutine EulerSimple
   
end program Ej1
