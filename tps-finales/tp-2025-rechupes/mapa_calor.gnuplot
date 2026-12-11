 set terminal wxt size 800,600
 set title 'Mapa de calor de u_critica'
 set xlabel 'X (m)'
 set ylabel 'Y (m)'
 set pm3d map
 set colorbox
 set xrange [0:  0.10000000149011612      ]
 set yrange [0:  0.10000000149011612      ]
 splot 'mapa_calor.dat' using 1:2:3 with pm3d notitle
