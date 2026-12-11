PROGRAM ej16
  implicit none
INTEGER n,a,b,i,aux

WRITE (*,*) 'ingrese_un_numero'
READ *, n

open (unit=2,file='16fibonacci.dat')
  a=1
  b=1
  do i=1,n
   aux=a
   a=a+b
   b=aux
   write (2,*) a
  end do
close (2) 
   CALL SYSTEM ("C:\gnuplot\bin\gnuplot.exe -persist script.p ")
   read(*,*)
end PROGRAM ej16
