
program test
implicit none
real(8) valor,x,paso,limite
REAL(8), PARAMETER :: Pi=3.14159265358979323846264338327950288419716939937510

paso=0.2
limite=1.
x=0!valor inicial
do while (x<=limite)
   valor=(4*x)-(4*x**2)!Acá va la función
   write(*,'(F10.5)', ADVANCE='no') valor
   x=x+paso
end do

end program test
