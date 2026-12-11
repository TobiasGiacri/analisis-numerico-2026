program ej
  use funcion
  implicit none
    INTEGER n
    REAL(8) xi,xf,f,h,x

WRITE (*,*) 'ingrese la cant de valores n del intervalo'
READ *, n
WRITE (*,*) 'Ingrese los valores inicial y final de x'
READ *, xi,xf

!f(x)=A*x+B

h=(xf-xi)/(n-1)
open (unit=2,file='ejprueba.dat',status='replace') 
  x=xi
  do while (x<=xf)
   f=fun(x)
   write (2,'(2F10.5)') f,x
   x=x+h
  end do
close (2,status='keep') 

   CALL SYSTEM ("C:\gnuplot\bin\gnuplot.exe -persist script.p ")

end program ej
