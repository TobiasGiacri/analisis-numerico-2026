program ej18
  implicit none
INTEGER n,i,aux1,aux2,f

WRITE (*,*) 'ingrese_un_numero'
READ *, n
aux1=1
aux2=0
open (unit=1,file='ej18.dat',status='replace') 
  do i=1,n
  if (i>2) then
   f=aux1+aux2
   aux2=aux1
   aux1=f
   else if (i==2) then
   f=aux1
   else
   f=aux2
   end if
   write (1,'(I5,1X,I10,2F15.8)') i,f,sin(float(f)),tan(float(f))
  end do
close (1,status='keep') 
   CALL SYSTEM ("C:\gnuplot\bin\gnuplot.exe -persist script.p ")

end program ej18
