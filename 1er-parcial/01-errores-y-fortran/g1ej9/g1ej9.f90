program archivo
  implicit none
    integer n,i
    real(8) x
  
  open(UNIT=2,FILE='valores.dat',STATUS='REPLACE')  
     write (*,'(A25)',Advance='no')'ingrese numero de orden: '
     read*,n
     do i=1,n
       write (*,'(I3,A5)',advance='no')i,') x= '
       read*,x
       write (2,'(I3,F8.3,3F10.5)')i,x,sin(x),cos(x),tan(x)
     end do
        
  close (2,STATUS='KEEP')

end program archivo
