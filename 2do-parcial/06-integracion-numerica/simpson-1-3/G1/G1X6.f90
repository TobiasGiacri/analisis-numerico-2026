!calcular el factorial de un nro natural n
program G1X6
implicit none

integer :: i,n;

print *, "ingrese n"
read  *, n
factorial = 1
num = n
do i = 1, n
  factorial = factorial * num
  num = num - 1
end do
print *, facto
end program G1X6
