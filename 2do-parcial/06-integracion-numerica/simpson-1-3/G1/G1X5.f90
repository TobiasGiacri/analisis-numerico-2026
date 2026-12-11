!hacer fibonacci
program G1X5
implicit none

integer :: n, i, ant, act, aux;
Open (unit = 2, file = 'E15Fibonacci.dat')
print *, "Ingrese n"
read  *, n
ant = 0
act = 1
do i=1 , n
   aux = act
   act = act + ant
   ant = aux
   print *, act
   write(2, '(I4)') act
end do
close(2)
call system ("gnuplot -persist prueba.p")

end program G1X5
   
