 set title "Solución de la Ecuación de Calor"
 set xlabel "X"
 set ylabel "Tiempo"
 set zlabel "Temperatura"
 set dgrid3d
 set pm3d map
 splot "Crank_Nicolson.dat"
