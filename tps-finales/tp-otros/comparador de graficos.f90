program comparador
implicit none
!-----------------------------------------------------------------------
!Programa para comparar los resultados obtenidos por mínimos cuadrados y
!por un método de resolucion de edo-pvi.

!Instrucciones:
!1) Correr el programa de edo con el método elegido.

!2) Copiar "datos.dat" en la carpeta del programa.

!3) Correr el programa de minimos cuadrados con el grado y los puntos datos elegidos

!4) Copiar "resultados.dat" en la carpeta del programa.

!5) Editar el script de gnuplot cambiando plot "datos.dat" using 2:x
!   por el x del reactivo o producto que se desea graficar.
!   x=3 para acido acético, 4 para etanol, 5 para etanoato
!   de etilo y 6 para agua.

!6) Correr este programa.
!-----------------------------------------------------------------------
!call system("gnuplot -persist 'script.p'")   
call system("gnuplot -persist 'script acido.p'")  
call system("gnuplot -persist 'script etanoato.p'")  
call system("gnuplot -persist 'script etanol.p'")  
call system("gnuplot -persist 'script agua.p'")  
!-----------------------------------------------------------------------
end program
