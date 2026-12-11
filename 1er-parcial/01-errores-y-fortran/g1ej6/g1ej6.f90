program factorial
implicit none
integer n,i,acum

write(*,*)'ingrese un valor para calcular su factorial'
read*,n
acum=1
do i=1,n,1
 acum=acum*i
end do

write(*,*)'el factorial de ', n ,' es: ',acum
end program factorial
