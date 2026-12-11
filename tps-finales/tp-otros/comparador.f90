!Programa para graficar la comparacion entre la cantidad
!de iteraciones o entre los h de los distintos metodos
program iterpaso
implicit none
call system("gnuplot -persist 'scriptiter.p'")
call system("gnuplot -persist 'scripth.p'")
end program
