Program calcularfuncion
implicit none
integer n
real(8) x,x1,x2,funcion,paso

open(1, file='resultados.dat',status='replace')

write(*,*) 'ingrese los valores inicial y final entre los que desea calcular'
read(*,*) x1,x2
write(*,*) 'ingrese la cantidad de valores que desea obtener'
read(*,*) n

paso=abs(x1-x2)/(n)
x=x1
do while (x<=x2)
 funcion= x**2
 write(1,*) x,funcion !voy a calcular la funcion y=x**2
 x=x+paso
end do
CALL SYSTEM ("gnuplot -persist 'script.p'") 
close(1)

end program
