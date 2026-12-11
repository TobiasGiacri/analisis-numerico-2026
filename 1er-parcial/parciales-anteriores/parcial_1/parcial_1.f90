program parcial_1
	use modparcial
	implicit none
	
	print*,'Ingrese Xi y Xf'
	read(*,*)xi,xf
	print*,'Ingrese la cantidad de valores de la funcion a calcular'
	read(*,*)n
	
	call calculafuncion(xi,xf,n) !llama a la funcion
	call system("gnuplot -persist script1P.p") !llama a gnuplot para graficar
end program
